import type { BatchGradingQueueResponse, GradingJobWithItems } from '@tool-lms/contracts';
import { useQuery, useQueryClient, type QueryClient } from '@tanstack/react-query';
import { useEffect, useRef } from 'react';
import { useToast } from '../../components/ui/Toast';
import { homeworkBatchQueueQuery, homeworkQuery, homeworkScoreLogQuery } from './queries';
import { useHomeworkStore } from './store';
import { isActiveJob, marksOnLms, QUEUE_POLL_INTERVAL_MS } from './useHomeworkQueue';

const emptyJobs: GradingJobWithItems[] = [];

export function useBatchGradingQueue(owner: string) {
  const client = useQueryClient();
  const toast = useToast();
  const query = useQuery({
    ...homeworkBatchQueueQuery(),
    enabled: Boolean(owner),
    refetchOnWindowFocus: true,
    refetchInterval: ({ state }) => state.data?.data.jobs.some(hasPendingWork) ? QUEUE_POLL_INTERVAL_MS : false,
  });
  const jobs = owner ? query.data?.data.jobs ?? emptyJobs : emptyJobs;
  const previousJobs = useRef(new Map<string, GradingJobWithItems>());
  useEffect(() => { previousJobs.current.clear(); }, [owner]);

  useEffect(() => {
    const previous = previousJobs.current;
    previousJobs.current = new Map(jobs.map((entry) => [entry.job.id, entry]));
    for (const entry of jobs) {
      const { job, items } = entry;
      const before = previous.get(job.id);
      if (!before) continue;
      const finished = isActiveJob(before) && !isActiveJob(entry);
      const store = useHomeworkStore.getState();
      if (marksOnLms(entry)) {
        const completedIds = new Set(before.items.filter((item) => item.status === 'completed').map((item) => item.id));
        const newlyMarked = items.flatMap((item) => item.status === 'completed' && item.score != null && !completedIds.has(item.id)
          ? [{ id: item.submissionId, score: item.score, note: item.note || '' }]
          : []);
        if (finished || newlyMarked.length) {
          if (store.classId === job.classId) store.reconcilePersistedDrafts(newlyMarked);
          void client.invalidateQueries({ queryKey: homeworkQuery(job.classId).queryKey, exact: true });
          void client.invalidateQueries({ queryKey: homeworkScoreLogQuery(job.classId).queryKey, exact: true });
        }
      }
      if (finished && job.status === 'completed' && job.completedItems && store.classId === job.classId) {
        toast.show(marksOnLms(entry) ? 'AI đã hoàn tất chấm bài.' : 'AI đã chấm xong. Hãy kiểm tra điểm và nhận xét trước khi gửi.');
      }
    }
  }, [client, jobs, toast]);

  return { ...query, jobs };
}

function hasPendingWork(entry: GradingJobWithItems): boolean {
  return isActiveJob(entry) || entry.items.some((item) => item.status === 'processing' || (entry.job.status === 'cancelled' && item.status === 'queued'));
}

export function appendBatchGradingJob(client: QueryClient, entry: GradingJobWithItems, requestId: string) {
  client.setQueryData<BatchGradingQueueResponse>(homeworkBatchQueueQuery().queryKey, (current) => {
    const jobs = current?.data.jobs ?? [];
    if (jobs.some((item) => item.job.id === entry.job.id)) return current;
    return { success: true, data: { jobs: [...jobs, entry] }, requestId };
  });
}
