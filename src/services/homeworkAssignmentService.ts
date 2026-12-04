import type { HomeworkAssignment, HomeworkBankCourseCode } from "@tool-lms/contracts";
import type { Env } from "../types";

/** Section headings that start the practice part of a bank exercise ("THỰC HÀNH", "Tự luận (1 câu - 2.0 điểm)"). */
const PRACTICE_HEADING = /^(?:PHẦN\s+)?(?:BÀI TẬP\s+)?(?:THỰC HÀNH|TỰ LUẬN)\s*(?:[:(].*)?$/u;
/** Headings of teacher-only solutions that follow some exercises; the practice text stops there. */
const SOLUTION_HEADING = /^(?:ĐÁP ÁN(?: THAM KHẢO)?|LỜI GIẢI|BÀI GIẢI|BÀI LÀM MẪU)\s*:?$/u;

/**
 * Returns the practice part of a bank exercise: everything after its "THỰC HÀNH" or
 * "Tự luận" heading up to any solution heading, or null when the exercise is multiple choice only.
 */
export function extractPracticeSection(problemText: string): string | null {
  const lines = problemText.replace(/\r\n?/g, "\n").split("\n");
  const headingIndex = lines.findIndex((line) => PRACTICE_HEADING.test(line.trim().toLocaleUpperCase("vi")));
  if (headingIndex < 0) return null;
  const rest = lines.slice(headingIndex + 1);
  const solutionIndex = rest.findIndex((line) => SOLUTION_HEADING.test(line.trim().toLocaleUpperCase("vi")));
  const practice = (solutionIndex < 0 ? rest : rest.slice(0, solutionIndex)).map((line) => line.trimEnd()).join("\n").replace(/\n{3,}/g, "\n\n").trim();
  return practice || null;
}

interface HomeworkAssignmentRow {
  course_code: string;
  session_number: number;
  title: string;
  problem_text: string;
}

export async function findHomeworkAssignment(
  env: Pick<Env, "DB">,
  courseCode: HomeworkBankCourseCode,
  sessionNumber: number,
): Promise<HomeworkAssignment | null> {
  const row = await env.DB.prepare(
    "SELECT course_code, session_number, title, problem_text FROM homework_assignments WHERE course_code = ? AND session_number = ?",
  ).bind(courseCode, sessionNumber).first<HomeworkAssignmentRow>();
  if (!row) return null;
  return {
    courseCode,
    sessionNumber,
    title: row.title || "",
    practiceText: extractPracticeSection(row.problem_text || ""),
  };
}
