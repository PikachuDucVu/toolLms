import type { HomeworkBankCourseCode } from '@tool-lms/contracts';
import { getClassDetail, getClasses, getHomeworkAssignment } from './api';

export const commentsClassesQuery = () => ({
  queryKey: ['comments', 'classes'] as const,
  queryFn: ({ signal }: { signal: AbortSignal }) => getClasses(signal),
});

export const classDetailQuery = (classId: string) => ({
  queryKey: ['comments', 'class', classId] as const,
  queryFn: ({ signal }: { signal: AbortSignal }) => getClassDetail(classId, signal),
  enabled: Boolean(classId),
});

/** Bank exercises only change with a migration, so one fetch per course and session is enough. */
export const homeworkAssignmentQuery = (courseCode: HomeworkBankCourseCode | null, sessionNumber: number | null) => ({
  queryKey: ['comments', 'homework-assignment', courseCode, sessionNumber] as const,
  queryFn: ({ signal }: { signal: AbortSignal }) => getHomeworkAssignment(courseCode!, sessionNumber!, signal),
  enabled: Boolean(courseCode && sessionNumber),
  staleTime: Infinity,
});
