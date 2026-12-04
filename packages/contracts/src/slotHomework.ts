import { z } from 'zod';
import { EntityIdSchema, successEnvelope } from './common';

/** Course codes present in the homework assignment bank (D1 `homework_assignments.course_code`). */
export const HOMEWORK_BANK_COURSE_CODES = ['SA', 'SB', 'SI', 'GA', 'GB', 'GI', 'PTA', 'PTB', 'PTI', 'JSA', 'JSB', 'JSI'] as const;
export type HomeworkBankCourseCode = (typeof HOMEWORK_BANK_COURSE_CODES)[number];
export const HomeworkBankCourseCodeSchema = z.enum(HOMEWORK_BANK_COURSE_CODES);

/**
 * Finds the bank course code in LMS class names such as `HDT-C4K-SA66-HB`, `HDT-JSI41`
 * or `NCT-C4K-PTB39-HB`: a name segment made of the code followed by the class number.
 */
export function resolveHomeworkCourseCode(...names: Array<string | null | undefined>): HomeworkBankCourseCode | null {
  const codes = new Set<string>(HOMEWORK_BANK_COURSE_CODES);
  for (const name of names) {
    for (const token of String(name || '').toUpperCase().split(/[^A-Z0-9]+/)) {
      const code = token.replace(/\d+$/, '');
      if (codes.has(code)) return code as HomeworkBankCourseCode;
    }
  }
  return null;
}

function escapeHtml(value: string): string {
  return value.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
}

/** Plain text → the Quill HTML the LMS stores for `slot.homework` (one paragraph per line). */
export function homeworkTextToHtml(text: string): string {
  return text.replace(/\r\n?/g, '\n').trim().split('\n')
    .map((line) => (line.trim() ? `<p>${escapeHtml(line.trimEnd())}</p>` : '<p><br></p>'))
    .join('');
}

/** LMS `slot.homework` HTML → editable plain text, keeping paragraph breaks. */
export function homeworkHtmlToText(html: string): string {
  return html
    .replace(/<br\s*\/?>\s*<\/p>/gi, '</p>')
    .replace(/<br\s*\/?>/gi, '\n')
    .replace(/<\/(p|div|li|h[1-6])>/gi, '\n')
    .replace(/<[^>]*>/g, '')
    .replace(/&nbsp;/g, ' ')
    .replace(/&lt;/g, '<')
    .replace(/&gt;/g, '>')
    .replace(/&quot;/g, '"')
    .replace(/&#39;/g, "'")
    .replace(/&amp;/g, '&')
    .split('\n').map((line) => line.trimEnd()).join('\n')
    .replace(/\n{3,}/g, '\n\n')
    .trim();
}

export const HomeworkAssignmentSchema = z.object({
  courseCode: HomeworkBankCourseCodeSchema,
  sessionNumber: z.number().int().positive().max(500),
  title: z.string().max(1_000),
  /** The practice ("THỰC HÀNH" / "Tự luận") part of the exercise; null when it has none. */
  practiceText: z.string().max(50_000).nullable(),
});
export type HomeworkAssignment = z.infer<typeof HomeworkAssignmentSchema>;
export const HomeworkAssignmentResponseSchema = successEnvelope(z.object({ assignment: HomeworkAssignmentSchema.nullable() }));
export type HomeworkAssignmentResponse = z.infer<typeof HomeworkAssignmentResponseSchema>;

export const SaveSlotHomeworkRequestSchema = z.object({
  classId: EntityIdSchema,
  homework: z.string().max(50_000).refine((value) => value.trim().length > 0, { message: 'Homework must not be blank' }),
});
export type SaveSlotHomeworkRequest = z.infer<typeof SaveSlotHomeworkRequestSchema>;
export const SaveSlotHomeworkResponseSchema = successEnvelope(z.object({
  slotId: EntityIdSchema,
  /** The HTML that was sent to the LMS. */
  homework: z.string().max(200_000),
  saved: z.literal(true),
}));
export type SaveSlotHomeworkResponse = z.infer<typeof SaveSlotHomeworkResponseSchema>;
