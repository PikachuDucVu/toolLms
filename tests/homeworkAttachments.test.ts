import { strToU8, zipSync } from "fflate";
import { afterEach, describe, expect, it, vi } from "vitest";
import { aiGradeHomework, docxToContent } from "../src/services/homeworkService";
import type { AppConfig, Env } from "../src/types";

const PNG = new Uint8Array([0x89, 0x50, 0x4e, 0x47, 1, 2, 3, 4]);

function docx(paragraphs: string[], media: Record<string, Uint8Array> = {}) {
  const body = paragraphs.map((text) => `<w:p><w:r><w:t>${text}</w:t></w:r></w:p>`).join("");
  return zipSync({
    "[Content_Types].xml": strToU8("<Types/>"),
    "word/document.xml": strToU8(`<?xml version="1.0"?><w:document><w:body>${body}</w:body></w:document>`),
    ...Object.fromEntries(Object.entries(media).map(([name, bytes]) => [`word/media/${name}`, bytes])),
  });
}

/** Serves each attachment key from `files` (a Response, or a status code for a failed download) and answers AI calls. */
function stubFetch(files: Record<string, Uint8Array | number>, aiContent = '{"score": 80, "note": "Ổn"}') {
  const fetchMock = vi.fn(async (input: RequestInfo | URL) => {
    const url = String(input);
    if (url.includes("get-presigned-url")) {
      const key = decodeURIComponent(new URL(url).searchParams.get("key") || "");
      return new Response(JSON.stringify({ success: true, url: `https://files.test/${key}` }));
    }
    if (url.startsWith("https://files.test/")) {
      const file = files[url.slice("https://files.test/".length)];
      if (file === undefined || typeof file === "number") return new Response("<Error/>", { status: typeof file === "number" ? file : 404 });
      return new Response(file);
    }
    return new Response(JSON.stringify({ choices: [{ message: { content: aiContent } }] }));
  });
  vi.stubGlobal("fetch", fetchMock);
  return fetchMock;
}

const aiCalls = (fetchMock: ReturnType<typeof stubFetch>) => fetchMock.mock.calls.filter(([, init]) => typeof init?.body === "string" && init.body.includes("messages"));
const grade = (attachments: string[]) => aiGradeHomework({} as Env, {} as AppConfig, { attachments, lessonName: "Bài 6", studentName: "An", modelId: "claude-sonnet-4-6", apiKey: "test-key", jobId: "job-1", itemId: "item-1" });

describe("homework attachments the AI cannot read", () => {
  afterEach(() => { vi.unstubAllGlobals(); vi.restoreAllMocks(); });

  it("fails with the reason and never asks the AI when no submitted file is readable", async () => {
    const log = vi.spyOn(console, "log").mockImplementation(() => {});
    const fetchMock = stubFetch({ "hw/bai6.sb3": 404 });
    const result = await grade(["hw/bai6.sb3"]);
    expect(result).toEqual({ success: false, error: "Không đọc được nội dung tệp nộp (bai6.sb3: tải tệp thất bại (HTTP 404)). Cần chấm tay." });
    expect(aiCalls(fetchMock)).toHaveLength(0);
    const logged = log.mock.calls.map(([line]) => JSON.parse(String(line)));
    expect(logged).toContainEqual({ category: "homework_attachment_unreadable", jobId: "job-1", itemId: "item-1", fileExt: ".sb3", reason: "tải tệp thất bại (HTTP 404)" });
    expect(JSON.stringify(logged)).not.toContain("bai6");
  });

  it("explains a Scratch file without blocks and an unsupported format instead of grading by file name", async () => {
    vi.spyOn(console, "log").mockImplementation(() => {});
    const fetchMock = stubFetch({ "hw/empty.sb3": zipSync({ "readme.txt": strToU8("hi") }) });
    const result = await grade(["hw/empty.sb3", "hw/thiet-ke.fig"]);
    expect(result.success).toBe(false);
    expect(!result.success && result.error).toBe("Không đọc được nội dung tệp nộp (empty.sb3: không tìm thấy khối lệnh Scratch trong tệp; thiet-ke.fig: định dạng .fig chưa hỗ trợ đọc). Cần chấm tay.");
    expect(aiCalls(fetchMock)).toHaveLength(0);
  });

  it("still grades when one file is readable and lists the unreadable one", async () => {
    vi.spyOn(console, "log").mockImplementation(() => {});
    const fetchMock = stubFetch({ "hw/main.py": strToU8("print('xin chao')"), "hw/broken.zip": strToU8("not a zip") });
    const result = await grade(["hw/main.py", "hw/broken.zip"]);
    expect(result).toEqual({ success: true, score: 80, note: "Ổn" });
    const prompt = String(aiCalls(fetchMock)[0]?.[1]?.body);
    expect(prompt).toContain("print('xin chao')");
    expect(prompt).toContain("CÁC TỆP KHÔNG ĐỌC ĐƯỢC NỘI DUNG");
    expect(prompt).toContain("broken.zip");
  });
});

describe("homework .docx attachments", () => {
  afterEach(() => { vi.unstubAllGlobals(); vi.restoreAllMocks(); });

  it("extracts paragraph text, decodes entities, and embeds pasted images", () => {
    const content = docxToContent(docx(["Bài 6: Hiệu ứng", "if a &lt; b &amp;&amp; c"], { "image1.png": PNG, "notes.emf": PNG }));
    expect(content.text).toBe("Bài 6: Hiệu ứng\nif a < b && c");
    expect(content.imageUrls).toEqual([`data:image/png;base64,${btoa(String.fromCharCode(...PNG))}`]);
  });

  it("sends a Word submission's text and screenshots to the AI", async () => {
    const fetchMock = stubFetch({ "hw/B_i_6.docx": docx(["Em làm hiệu ứng phá huỷ"], { "image1.png": PNG }) });
    const result = await grade(["hw/B_i_6.docx"]);
    expect(result).toEqual({ success: true, score: 80, note: "Ổn" });
    const messages = JSON.parse(String(aiCalls(fetchMock)[0]?.[1]?.body)).messages;
    const prompt = JSON.stringify(messages);
    expect(prompt).toContain("===== B_i_6.docx =====");
    expect(prompt).toContain("Em làm hiệu ứng phá huỷ");
    expect(prompt).toContain("data:image/png;base64,");
    expect(prompt).not.toContain("CÁC TỆP KHÔNG ĐỌC ĐƯỢC NỘI DUNG");
  });

  it("fails a Word file with neither text nor images", async () => {
    vi.spyOn(console, "log").mockImplementation(() => {});
    const fetchMock = stubFetch({ "hw/trong.docx": docx([]) });
    const result = await grade(["hw/trong.docx"]);
    expect(!result.success && result.error).toBe("Không đọc được nội dung tệp nộp (trong.docx: tệp Word không có chữ hay hình ảnh). Cần chấm tay.");
    expect(aiCalls(fetchMock)).toHaveLength(0);
  });
});
