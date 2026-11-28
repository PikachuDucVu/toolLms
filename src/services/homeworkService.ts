import { unzipSync } from "fflate";
import { FIND_SUBMISSIONS_QUERY, MARK_SUBMISSION_QUERY } from "../constants/lmsQueries";
import {
  HomeworkLessonSchema,
  HomeworkMarkedSubmissionSchema,
  HomeworkStudentSchema,
  HomeworkSubmissionSchema,
  type HomeworkLesson,
  type HomeworkMarkedSubmission,
  type HomeworkStudent,
  type HomeworkSubmission as NormalizedHomeworkSubmission,
} from "@tool-lms/contracts";
import type { AppConfig, Env, HomeworkSubmission, LmsGraphqlResponse, SessionRecord } from "../types";
import { getModelProvider, gradeHomeworkWithAi, resolveModelId } from "./aiClient";
import { LmsClient, type LmsCallResult } from "./lmsClient";
import { structuredLog } from "../observability/structuredLogger";
import { bytesToDataUrl } from "./remoteFileContent";
import { SCRATCH_PROJECT_EXTENSIONS, scratchArchiveToText } from "./scratchProject";

const PRESIGNED_URL_API = "https://resources.mindx.edu.vn/api/v1/get-presigned-url";
const IMAGE_EXTENSIONS = new Set([".png", ".jpg", ".jpeg", ".gif", ".webp", ".bmp"]);
const TEXT_EXTENSIONS = new Set([
  ".html", ".htm", ".css", ".js", ".mjs", ".cjs", ".ts", ".jsx", ".tsx",
  ".py", ".json", ".txt", ".md", ".xml", ".csv", ".yml", ".yaml", ".sql",
  ".java", ".c", ".cpp", ".cs", ".php", ".rb", ".go",
]);
// Word documents: the body text plus the screenshots pasted into it are sent to the AI.
const DOCX_EXTENSIONS = new Set([".docx"]);
const MAX_DOCX_BYTES = 30 * 1024 * 1024;
const MAX_DOCX_IMAGES = 4;
const MAX_DOCX_IMAGE_BYTES = 2 * 1024 * 1024;
const MAX_DOCX_IMAGE_TOTAL_BYTES = 6 * 1024 * 1024;
const DOCX_IMAGE_TYPES = new Map([[".png", "image/png"], [".jpg", "image/jpeg"], [".jpeg", "image/jpeg"], [".gif", "image/gif"], [".webp", "image/webp"]]);
// Archives we can crack open to read text/code inside (GameMaker export, plain zip)
const ARCHIVE_EXTENSIONS = new Set([".yyz", ".zip"]);
// Text-ish files worth extracting from inside an archive. Note: GameMaker .yy files are pure
// resource metadata (GUIDs, sprite layer coords) — huge and useless for grading, so we skip them
// and keep only real code (.gml) plus the project manifest (.yyp).
const ARCHIVE_TEXT_EXTENSIONS = new Set([...TEXT_EXTENSIONS, ".gml", ".yyp", ".shader", ".vsh", ".fsh"]);
// Rank inner files so code survives the budget before lower-value manifests.
const ARCHIVE_EXT_PRIORITY = new Map<string, number>([
  [".gml", 0],
  [".yyp", 2],
]);
const MAX_TEXT_FILE_CHARS = 40000;
// Guard against a huge project dumping thousands of tiny resource files into the prompt
const MAX_ARCHIVE_FILES = 40;
// Total chars an archive may contribute to the prompt. GameMaker code is tiny (~500 chars);
// keeping this small stops the self-hosted AI from timing out (Cloudflare 522) on bloated prompts.
const MAX_ARCHIVE_TOTAL_CHARS = 15000;
// Skip archives too large to unzip in a Worker without blowing memory/CPU
const MAX_ARCHIVE_BYTES = 15 * 1024 * 1024;
// .sb3 bundles every costume/sound; only project.json is decompressed, so allow bigger downloads
const MAX_SCRATCH_BYTES = 30 * 1024 * 1024;

export function validateFileKey(fileKey: string): void {
  if (!fileKey || fileKey.length > 2048) throw new Error("Missing file key");
  if (/^https?:\/\//i.test(fileKey) || fileKey.includes("..")) throw new Error("Invalid file key");
}

function extensionOf(fileKey: string): string {
  const filename = fileKey.split("/").at(-1) || fileKey;
  const dot = filename.lastIndexOf(".");
  return dot >= 0 ? filename.slice(dot).toLowerCase() : "";
}

export async function getDownloadUrl(fileKey: string): Promise<string> {
  validateFileKey(fileKey);
  const response = await fetch(`${PRESIGNED_URL_API}?key=${encodeURIComponent(fileKey)}`);
  if (!response.ok) throw new Error("Failed to get download URL");
  const data = await response.json<{ success?: boolean; url?: string }>();
  if (!data.success || !data.url) throw new Error("Failed to get download URL");
  return data.url;
}

export async function cacheAttachment(env: Env, fileKey: string, submissionId?: string): Promise<{ r2Key: string; size?: number; contentType?: string }> {
  const url = await getDownloadUrl(fileKey);
  const response = await fetch(url);
  if (!response.ok || !response.body) throw new Error("Download failed");
  const filename = fileKey.split("/").at(-1) || "attachment";
  const r2Key = `homework/${submissionId || "unknown"}/${crypto.randomUUID()}-${filename}`;
  await env.ATTACHMENTS.put(r2Key, response.body, {
    httpMetadata: { contentType: response.headers.get("Content-Type") || undefined },
  });
  const now = new Date().toISOString();
  const sizeHeader = response.headers.get("Content-Length");
  const size = sizeHeader ? Number(sizeHeader) : undefined;
  const contentType = response.headers.get("Content-Type") || undefined;
  await env.DB.prepare(
    "INSERT INTO attachment_cache (id, submission_id, file_key, r2_key, content_type, size_bytes, created_at) VALUES (?, ?, ?, ?, ?, ?, ?)",
  )
    .bind(crypto.randomUUID(), submissionId || "", fileKey, r2Key, contentType || "", size ?? null, now)
    .run();
  return { r2Key, size, contentType };
}

export async function getHomeworkSubmissions(
  client: LmsClient,
  session: SessionRecord,
  classId: string,
): Promise<LmsCallResult<{ findStudentSubmissionByClass: unknown }>> {
  return client.callApi(session, "FindStudentSubmissionByClass", FIND_SUBMISSIONS_QUERY, { payload: { classId } });
}

export async function markHomework(
  client: LmsClient,
  session: SessionRecord,
  input: { id: string; score: string | number; note?: string },
): Promise<LmsCallResult<{ studentHomework: { markStudentSubmission: unknown } }>> {
  const payload: Record<string, string> = { id: input.id, score: String(input.score) };
  if (input.note) payload.note = input.note;
  return client.callApi(session, "MarkStudentSubmission", MARK_SUBMISSION_QUERY, { payload });
}

export async function batchMarkHomework(
  client: LmsClient,
  session: SessionRecord,
  submissions: Array<{ id: string; score?: string | number; note?: string }>,
): Promise<{ session: SessionRecord; results: Array<{ id: string; success: boolean; result?: unknown; error?: string }> }> {
  let activeSession = session;
  const results: Array<{ id: string; success: boolean; result?: unknown; error?: string }> = [];
  for (const submission of submissions) {
    const result = await markHomework(client, activeSession, { id: submission.id, score: submission.score ?? 100, note: submission.note });
    activeSession = result.session;
    const marked = result.body.data?.studentHomework?.markStudentSubmission;
    if (marked) results.push({ id: submission.id, success: true, result: marked });
    else results.push({ id: submission.id, success: false, error: result.body.errors?.[0]?.message || result.body.error || "Unknown error" });
  }
  return { session: activeSession, results };
}

/** A submitted file that could not be turned into something the AI can read; the message says why. */
export class AttachmentReadError extends Error {}

async function downloadAttachment(fileKey: string): Promise<Response> {
  let url: string;
  try {
    url = await getDownloadUrl(fileKey);
  } catch {
    throw new AttachmentReadError("không lấy được link tải tệp");
  }
  let response: Response;
  try {
    response = await fetch(url);
  } catch {
    throw new AttachmentReadError("tải tệp thất bại (lỗi mạng)");
  }
  if (!response.ok) throw new AttachmentReadError(`tải tệp thất bại (HTTP ${response.status})`);
  return response;
}

async function downloadAttachmentBytes(fileKey: string, maxBytes: number): Promise<Uint8Array> {
  const response = await downloadAttachment(fileKey);
  const declared = Number(response.headers.get("Content-Length") || 0);
  if (declared > maxBytes) throw new AttachmentReadError(`tệp quá lớn (${formatMegabytes(declared)})`);
  const bytes = new Uint8Array(await response.arrayBuffer());
  if (bytes.byteLength > maxBytes) throw new AttachmentReadError(`tệp quá lớn (${formatMegabytes(bytes.byteLength)})`);
  if (!bytes.byteLength) throw new AttachmentReadError("tệp rỗng");
  return bytes;
}

function formatMegabytes(bytes: number): string {
  return `${(bytes / 1024 / 1024).toFixed(1)}MB`;
}

export async function getTextFileContent(fileKey: string): Promise<string> {
  const response = await downloadAttachment(fileKey);
  const text = await response.text();
  return text.length > MAX_TEXT_FILE_CHARS ? `${text.slice(0, MAX_TEXT_FILE_CHARS)}\n... (nội dung bị cắt bớt)` : text;
}

function innerExtensionOf(path: string): string {
  const filename = path.split("/").at(-1) || path;
  const dot = filename.lastIndexOf(".");
  return dot >= 0 ? filename.slice(dot).toLowerCase() : "";
}

// Download an archive (.yyz/.zip) and extract the text/code files inside as prompt-ready entries.
export async function extractArchiveTextFiles(fileKey: string): Promise<Array<{ name: string; content: string }>> {
  const bytes = await downloadAttachmentBytes(fileKey, MAX_ARCHIVE_BYTES);
  const entries = unzipSync(bytes, {
    filter: (file) => ARCHIVE_TEXT_EXTENSIONS.has(innerExtensionOf(file.name)) && !file.name.endsWith("/"),
  });
  const decoder = new TextDecoder();
  const priority = (path: string) => ARCHIVE_EXT_PRIORITY.get(innerExtensionOf(path)) ?? 1;
  const paths = Object.keys(entries)
    // Code (.gml) first, then generic text, then the .yyp manifest last
    .sort((a, b) => priority(a) - priority(b))
    .slice(0, MAX_ARCHIVE_FILES);

  const archiveName = fileKey.split("/").at(-1) || "archive";
  let budget = MAX_ARCHIVE_TOTAL_CHARS;
  const files: Array<{ name: string; content: string }> = [];
  for (const path of paths) {
    if (budget <= 0) break;
    let content = decoder.decode(entries[path]);
    if (content.length > budget) content = `${content.slice(0, budget)}\n... (nội dung bị cắt bớt)`;
    budget -= content.length;
    files.push({ name: `${archiveName}:${path}`, content });
  }
  return files;
}

// Download a Scratch project (.sb3/.sprite3) and render its blocks as readable pseudo-code.
export async function extractScratchProjectText(fileKey: string): Promise<string | null> {
  const bytes = await downloadAttachmentBytes(fileKey, MAX_SCRATCH_BYTES);
  return scratchArchiveToText(bytes);
}

// Download a Word document and return its body text plus the first few embedded images.
export async function extractDocxContent(fileKey: string): Promise<{ text: string; imageUrls: string[] }> {
  return docxToContent(await downloadAttachmentBytes(fileKey, MAX_DOCX_BYTES));
}

export function docxToContent(bytes: Uint8Array): { text: string; imageUrls: string[] } {
  const entries = unzipSync(bytes, {
    filter: (file) => file.name === "word/document.xml"
      || (file.name.startsWith("word/media/") && DOCX_IMAGE_TYPES.has(innerExtensionOf(file.name)) && file.originalSize <= MAX_DOCX_IMAGE_BYTES),
  });
  const document = entries["word/document.xml"];
  if (!document) throw new AttachmentReadError("không phải tệp Word hợp lệ");
  const text = docxXmlToText(new TextDecoder().decode(document));
  const imageUrls: string[] = [];
  let budget = MAX_DOCX_IMAGE_TOTAL_BYTES;
  const media = Object.keys(entries).filter((name) => name.startsWith("word/media/")).sort((a, b) => a.localeCompare(b, undefined, { numeric: true }));
  for (const name of media) {
    if (imageUrls.length >= MAX_DOCX_IMAGES) break;
    const image = entries[name];
    if (image.byteLength > budget) continue;
    budget -= image.byteLength;
    imageUrls.push(bytesToDataUrl(image, DOCX_IMAGE_TYPES.get(innerExtensionOf(name)) || "image/png"));
  }
  return { text: text.length > MAX_TEXT_FILE_CHARS ? `${text.slice(0, MAX_TEXT_FILE_CHARS)}\n... (nội dung bị cắt bớt)` : text, imageUrls };
}

function docxXmlToText(xml: string): string {
  return xml
    .replace(/<w:tab\/>/g, "\t")
    .replace(/<w:(?:br|cr)\/>/g, "\n")
    .replace(/<\/w:p>/g, "\n")
    .replace(/<[^>]+>/g, "")
    .replace(/&lt;/g, "<")
    .replace(/&gt;/g, ">")
    .replace(/&quot;/g, '"')
    .replace(/&apos;/g, "'")
    .replace(/&#(\d+);/g, (_, code: string) => String.fromCodePoint(Number(code)))
    .replace(/&amp;/g, "&")
    .replace(/[ \t]+\n/g, "\n")
    .replace(/\n{3,}/g, "\n\n")
    .trim();
}

function readFailureReason(error: unknown): string {
  if (error instanceof AttachmentReadError) return error.message;
  if (error instanceof SyntaxError) return "nội dung bên trong tệp bị hỏng";
  return "tệp hỏng hoặc không giải nén được";
}

export async function aiGradeHomework(
  env: Env,
  config: AppConfig,
  input: {
    attachments: string[];
    lessonName: string;
    studentName: string;
    modelId?: string;
    customModelId?: string;
    thinkingLevel?: string;
    apiKey?: string;
    /** Only used to tag logs when grading runs inside a queue job. */
    jobId?: string;
    itemId?: string;
  },
): Promise<{ success: true; score: number; note: string } | { success: false; error: string; raw?: string }> {
  if (!input.attachments.length) return { success: false, error: "Không có tệp đính kèm để chấm" };
  const imageUrls: string[] = [];
  const textFiles: Array<{ name: string; content: string }> = [];
  const unreadable: Array<{ name: string; reason: string }> = [];
  const failed = (name: string, ext: string, reason: string) => {
    unreadable.push({ name, reason });
    structuredLog("info", { category: "homework_attachment_unreadable", jobId: input.jobId, itemId: input.itemId, fileExt: ext || "(none)", reason });
  };
  for (const attachment of input.attachments) {
    const ext = extensionOf(attachment);
    const name = attachment.split("/").at(-1) || attachment;
    try {
      if (IMAGE_EXTENSIONS.has(ext)) {
        try {
          imageUrls.push(await getDownloadUrl(attachment));
        } catch {
          throw new AttachmentReadError("không lấy được link tải tệp");
        }
      } else if (TEXT_EXTENSIONS.has(ext)) {
        textFiles.push({ name, content: await getTextFileContent(attachment) });
      } else if (SCRATCH_PROJECT_EXTENSIONS.has(ext)) {
        const content = await extractScratchProjectText(attachment);
        if (!content) throw new AttachmentReadError("không tìm thấy khối lệnh Scratch trong tệp");
        textFiles.push({ name, content });
      } else if (DOCX_EXTENSIONS.has(ext)) {
        const docx = await extractDocxContent(attachment);
        if (!docx.text && !docx.imageUrls.length) throw new AttachmentReadError("tệp Word không có chữ hay hình ảnh");
        if (docx.text) textFiles.push({ name, content: docx.text });
        imageUrls.push(...docx.imageUrls);
      } else if (ARCHIVE_EXTENSIONS.has(ext)) {
        const extracted = await extractArchiveTextFiles(attachment);
        if (!extracted.length) throw new AttachmentReadError("không có tệp code nào trong tệp nén");
        textFiles.push(...extracted);
      } else {
        throw new AttachmentReadError(`định dạng ${ext || "không rõ"} chưa hỗ trợ đọc`);
      }
    } catch (error) {
      failed(name, ext, readFailureReason(error));
    }
  }
  // Grading from file names alone produced made-up scores (even 0) that were then sent to the
  // LMS, so a submission with nothing readable fails and is left for the teacher to grade by hand.
  if (!imageUrls.length && !textFiles.length) {
    const detail = unreadable.map((item) => `${item.name}: ${item.reason}`).join("; ");
    return { success: false, error: `Không đọc được nội dung tệp nộp (${detail}). Cần chấm tay.`.slice(0, 1_900) };
  }
  const otherFiles = unreadable.map((item) => item.name);
  return gradeHomeworkWithAi(env, config, { ...input, imageUrls, textFiles, otherFiles });
}

export function firstGraphqlError(body: LmsGraphqlResponse): string {
  return body.errors?.[0]?.message || body.error || "Unknown error";
}

export function submissionAttachments(submission: HomeworkSubmission): string[] {
  return Array.isArray(submission.content?.attachments) ? submission.content.attachments : [];
}

export interface NormalizedHomeworkData {
  students: HomeworkStudent[];
  lessons: HomeworkLesson[];
  submissions: NormalizedHomeworkSubmission[];
}

export function normalizeHomeworkData(value: unknown): NormalizedHomeworkData {
  const root = isRecord(value) ? value : {};
  const students = Array.isArray(root.students) ? root.students.slice(0, 2_000).filter(isRecord).flatMap(normalizeStudent) : [];
  const lessons = Array.isArray(root.lessons) ? root.lessons.slice(0, 1_000).filter(isRecord).flatMap(normalizeLesson) : [];
  const submissions = Array.isArray(root.submissions) ? root.submissions.slice(0, 10_000).filter(isRecord).flatMap(normalizeSubmission) : [];
  return { students, lessons, submissions };
}

export function normalizeMarkedSubmission(value: unknown): HomeworkMarkedSubmission | null {
  if (!isRecord(value)) return null;
  const id = asString(value.id);
  const score = finiteNumber(value.score);
  if (!id || score == null) return null;
  const parsed = HomeworkMarkedSubmissionSchema.safeParse({
    id,
    score: Math.min(100, Math.max(0, score)),
    status: asString(value.status) || "MARKED",
    markedAt: nullableString(value.markedAt),
    markedBy: displayScalar(value.markedBy),
  });
  return parsed.success ? parsed.data : null;
}

export function findHomeworkSubmission(data: NormalizedHomeworkData, submissionId: string): NormalizedHomeworkSubmission | null {
  return data.submissions.find((submission) => submission.id === submissionId) ?? null;
}

export function assertAttachmentBelongsToSubmission(
  data: NormalizedHomeworkData,
  submissionId: string,
  fileKey: string,
): NormalizedHomeworkSubmission | null {
  const submission = findHomeworkSubmission(data, submissionId);
  return submission?.content.attachments.includes(fileKey) ? submission : null;
}

export function resolveHomeworkAiKey(
  env: Env,
  config: AppConfig,
  input: { modelId?: string; customModelId?: string; apiKey?: string },
): { available: true; modelId: string; provider: string; ephemeralApiKey?: string } | { available: false; modelId: string; provider: string } {
  const modelId = resolveModelId(input.modelId, input.customModelId, String(config.ai_model || ""));
  const provider = getModelProvider(input.modelId || modelId);
  const ephemeralApiKey = input.apiKey?.trim() || undefined;
  const serverKey = provider === "antigravity"
    ? env.ANTIGRAVITY_API_KEY
    : String(config.openrouter_key || "") || env.OPENROUTER_API_KEY;
  return ephemeralApiKey || serverKey
    ? { available: true, modelId, provider, ...(ephemeralApiKey ? { ephemeralApiKey } : {}) }
    : { available: false, modelId, provider };
}

function normalizeStudent(value: Record<string, unknown>): HomeworkStudent[] {
  const id = asString(value.id);
  const studentUid = asString(value.studentUid);
  if (!id || !studentUid) return [];
  const parsed = HomeworkStudentSchema.safeParse({ id, studentUid, displayName: asString(value.displayName) });
  return parsed.success ? [parsed.data] : [];
}

function normalizeLesson(value: Record<string, unknown>): HomeworkLesson[] {
  const id = asString(value.id);
  if (!id) return [];
  const parsed = HomeworkLessonSchema.safeParse({
    id,
    name: asString(value.name),
    type: asString(value.type),
    isActive: value.isActive === true,
    displayOrder: Math.trunc(finiteNumber(value.displayOrder) ?? 0),
  });
  return parsed.success ? [parsed.data] : [];
}

function normalizeSubmission(value: Record<string, unknown>): NormalizedHomeworkSubmission[] {
  const id = asString(value.id);
  const classId = asString(value.classId);
  const lessonId = asString(value.lessonId);
  const studentUid = asString(value.studentUid);
  if (!id || !classId || !lessonId || !studentUid) return [];
  const content = isRecord(value.content) ? value.content : {};
  const attachments = Array.isArray(content.attachments)
    ? content.attachments.filter((item): item is string => typeof item === "string" && item.length > 0).slice(0, 50)
    : [];
  const score = finiteNumber(value.score);
  const rawStatus = asString(value.status);
  const status = rawStatus === "SUBMITTED" || rawStatus === "MARKED" ? rawStatus : "UNKNOWN";
  const parsed = HomeworkSubmissionSchema.safeParse({
    id,
    type: asString(value.type),
    note: asString(value.note).slice(0, 10_000),
    score: score == null ? null : Math.min(100, Math.max(0, score)),
    status,
    category: nullableString(value.category),
    classId,
    lessonId,
    learningCourseId: nullableString(value.learningCourseId),
    studentUid,
    markedAt: nullableString(value.markedAt),
    markedBy: displayScalar(value.markedBy),
    submittedAt: nullableString(value.submittedAt),
    submittedCount: Math.max(0, Math.trunc(finiteNumber(value.submittedCount) ?? 0)),
    content: { attachments },
  });
  return parsed.success ? [parsed.data] : [];
}

function isRecord(value: unknown): value is Record<string, unknown> {
  return Boolean(value) && typeof value === "object" && !Array.isArray(value);
}

function asString(value: unknown): string {
  return typeof value === "string" ? value : value == null ? "" : String(value);
}

function nullableString(value: unknown): string | null {
  const result = asString(value);
  return result || null;
}

function finiteNumber(value: unknown): number | null {
  if (value == null || value === "") return null;
  const result = Number(value);
  return Number.isFinite(result) ? result : null;
}

function displayScalar(value: unknown): string | null {
  if (value == null) return null;
  if (typeof value === "string" || typeof value === "number") return String(value);
  if (isRecord(value)) {
    const candidate = value.displayName || value.fullName || value.email || value.id;
    return candidate == null ? null : String(candidate);
  }
  return null;
}
