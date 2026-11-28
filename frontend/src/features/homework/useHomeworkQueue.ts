import { isGradingSuggestionKind, type GradingJobItem, type GradingJobListResponse, type GradingJobWithItems, type HomeworkStudent, type HomeworkSubmission } from '@tool-lms/contracts';
import { useQuery, useQueryClient } from '@tanstack/react-query';
import { useEffect, useMemo, useRef } from 'react';
import { useToast } from '../../components/ui/Toast';
import { homeworkJobsQuery, homeworkQuery, homeworkScoreLogQuery } from './queries';
import { studentById } from './selectors';
import { useHomeworkStore } from './store';

export const QUEUE_POLL_INTERVAL_MS = 3_000;

export function isActiveJob(entry: GradingJobWithItems): boolean {
  return entry.job.status === 'queued' || entry.job.status === 'running';
}

/** Per-row AI clicks: a suggestion ('single') or grade-and-send ('single_submit'). */
export function isRowJob(entry: GradingJobWithItems): boolean {
  return entry.job.kind === 'single' || entry.job.kind === 'single_submit';
}

export function marksOnLms(entry: GradingJobWithItems): boolean {
  return !isGradingSuggestionKind(entry.job.kind);
}

export function isPendingItem(item: GradingJobItem): boolean {
  return item.status === 'queued' || item.status === 'processing';
}

export function isBusyGradingItem(entry: GradingJobWithItems, item: GradingJobItem): boolean {
  return item.status === 'processing' || (isActiveJob(entry) && item.status === 'queued');
}

/**
 * The server is the source of truth for the AI queue, so it survives reloads and navigation:
 * this polls the class's recent jobs, marks rows that are still in flight, and copies finished
 * suggestions into the drafts once for the teacher to review.
 */
export function useHomeworkQueue({ enabled, classId, submissions, students, homeworkReady, batchJobs }: {
  enabled: boolean;
  classId: string;
  submissions: HomeworkSubmission[];
  students: HomeworkStudent[];
  homeworkReady: boolean;
  batchJobs?: GradingJobWithItems[];
}) {
  const queryClient = useQueryClient();
  const toast = useToast();
  const query = useQuery({
    ...homeworkJobsQuery(classId),
    enabled: enabled && Boolean(classId),
    refetchInterval: (current: { state: { data?: GradingJobListResponse } }) => current.state.data?.data.jobs.some((entry) => isRowJob(entry) && isActiveJob(entry)) ? QUEUE_POLL_INTERVAL_MS : false,
  });
  const jobs = useMemo(() => {
    const classJobs = query.data?.data.jobs ?? [];
    if (!batchJobs) return classJobs;
    const byId = new Map(classJobs.filter((entry) => isRowJob(entry) || (!isActiveJob(entry) && isGradingSuggestionKind(entry.job.kind))).map((entry) => [entry.job.id, entry]));
    for (const entry of batchJobs) if (entry.job.classId === classId) byId.set(entry.job.id, entry);
    return [...byId.values()];
  }, [batchJobs, classId, query.data]);

  const busyIds = useMemo(() => {
    const ids = new Set<string>();
    for (const entry of jobs) for (const item of entry.items) {
      if (isBusyGradingItem(entry, item)) ids.add(item.submissionId);
    }
    return ids;
  }, [jobs]);

  const handledItems = useRef(new Set<string>());
  const primed = useRef(false);
  const lastMarkProgress = useRef('');
  useEffect(() => {
    handledItems.current = new Set();
    primed.current = false;
    lastMarkProgress.current = '';
  }, [classId]);

  const markProgress = useMemo(() => jobs.filter((entry) => isRowJob(entry) && marksOnLms(entry)).map((entry) => `${entry.job.id}:${entry.job.status}:${entry.job.completedItems}`).join('|'), [jobs]);
  useEffect(() => {
    if (!classId || !query.data) return;
    const previous = lastMarkProgress.current;
    lastMarkProgress.current = markProgress;
    if (!previous || previous === markProgress) return;
    void queryClient.invalidateQueries({ queryKey: homeworkScoreLogQuery(classId).queryKey, exact: true });
    const finished = jobs.some((entry) => isRowJob(entry) && marksOnLms(entry) && !isActiveJob(entry) && (previous.includes(`${entry.job.id}:queued`) || previous.includes(`${entry.job.id}:running`)));
    if (finished) void queryClient.invalidateQueries({ queryKey: homeworkQuery(classId).queryKey, exact: true });
  }, [classId, jobs, markProgress, query.data, queryClient]);

  useEffect(() => {
    if (!homeworkReady || !query.data) return;
    const restoring = !primed.current;
    primed.current = true;
    const byId = new Map(submissions.map((submission) => [submission.id, submission]));
    const latest = new Map<string, { item: GradingJobItem; rowJob: boolean }>();
    const failures: GradingJobItem[] = [];
    const sent: GradingJobItem[] = [];
    for (const entry of jobs) {
      const rowJob = isRowJob(entry);
      const suggestion = isGradingSuggestionKind(entry.job.kind);
      if (!suggestion && !rowJob) continue;
      for (const item of entry.items) {
        const revision = `${item.id}:${item.updatedAt}`;
        if (handledItems.current.has(revision) || isPendingItem(item)) continue;
        handledItems.current.add(revision);
        if (item.status === 'failed' && rowJob) failures.push(item);
        if (item.status !== 'completed' || item.score == null) continue;
        if (!suggestion) { sent.push(item); continue; }
        const current = latest.get(item.submissionId);
        if (!current || current.item.updatedAt < item.updatedAt) latest.set(item.submissionId, { item, rowJob });
      }
    }
    const store = useHomeworkStore.getState();
    let applied = 0;
    for (const { item, rowJob } of latest.values()) {
      const submission = byId.get(item.submissionId);
      if (!submission || submission.status !== 'SUBMITTED') continue;
      store.setScoreDraft(item.submissionId, String(item.score));
      store.setNoteDraft(item.submissionId, item.note || '');
      applied++;
      if (!restoring && rowJob) toast.show(`AI đề xuất ${item.score} điểm cho ${studentById(students, submission.studentUid)?.displayName || 'học sinh'}. Kiểm tra rồi bấm "Gửi".`, 'info');
    }
    if (restoring && applied) toast.show(`Đã khôi phục ${applied} đề xuất AI chưa gửi.`, 'info');
    if (sent.length && classId && !restoring) {
      void queryClient.invalidateQueries({ queryKey: homeworkQuery(classId).queryKey, exact: true });
      void queryClient.invalidateQueries({ queryKey: homeworkScoreLogQuery(classId).queryKey, exact: true });
    }
    if (!restoring) for (const item of sent) toast.show(`AI đã chấm và gửi ${item.score} điểm cho ${studentById(students, item.studentUid)?.displayName || 'học sinh'}.`, 'success');
    if (!restoring) for (const item of failures) toast.show(`AI lỗi (${studentById(students, item.studentUid)?.displayName || 'học sinh'}): ${item.error || 'không rõ nguyên nhân'}`, 'error');
  }, [classId, homeworkReady, jobs, query.data, queryClient, students, submissions, toast]);

  return { ...query, jobs, busyIds };
}
