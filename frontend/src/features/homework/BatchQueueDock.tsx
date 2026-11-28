import type { BatchGradingQueueResponse, ClassSummary, GradingJobWithItems } from '@tool-lms/contracts';
import { useQuery, useQueryClient } from '@tanstack/react-query';
import { ChevronDown, ChevronUp, Layers, RefreshCw } from 'lucide-react';
import { useState } from 'react';
import { safeErrorMessage } from '../../app/providers';
import { useToast } from '../../components/ui/Toast';
import { ApiError } from '../../lib/apiError';
import { createOperationController, currentAuthEpoch, isCurrentAuthEpoch, releaseOperationController } from '../../lib/operationContext';
import { cancelGradingJob, retryGradingJob } from './api';
import { GradingJobProgress } from './GradingJobProgress';
import { effectiveApiKey, type HomeworkAiOptions } from './HomeworkConfig';
import { itemRank, QueueItem, queueItemLabel } from './HomeworkSidebar';
import { homeworkBatchQueueQuery, homeworkQuery } from './queries';
import { useHomeworkStore } from './store';
import { isActiveJob, isBusyGradingItem } from './useHomeworkQueue';

export function BatchQueueDock({ jobs, classes, options, pollError, onRefresh }: {
  jobs: GradingJobWithItems[];
  classes: ClassSummary[];
  options: HomeworkAiOptions;
  pollError: unknown;
  onRefresh: () => void;
}) {
  const [collapsed, setCollapsed] = useState(false);
  const dismissed = useHomeworkStore((state) => state.dismissedBatchJobs);
  const shown = jobs.filter((entry) => isActiveJob(entry) || !dismissed.has(entry.job.id))
    .sort((left, right) => left.job.createdAt.localeCompare(right.job.createdAt) || left.job.id.localeCompare(right.job.id));
  if (!shown.length && !pollError) return null;
  const running = shown.filter(isActiveJob).length;
  return <section className={`batch-dock${collapsed ? ' is-collapsed' : ''}`} aria-label="Tiến độ AI chấm hàng loạt">
    <header className="batch-dock-header">
      <h2><Layers size={16} />AI chấm hàng loạt{running > 0 && <span className="homework-side-badge is-live">{running} đang chạy</span>}</h2>
      <button type="button" className="icon-button" aria-label={collapsed ? 'Mở rộng danh sách chấm hàng loạt' : 'Thu gọn danh sách chấm hàng loạt'} aria-expanded={!collapsed} onClick={() => setCollapsed((value) => !value)}>{collapsed ? <ChevronUp size={16} /> : <ChevronDown size={16} />}</button>
    </header>
    <div className="batch-dock-body">
      {Boolean(pollError) && <div className="batch-dock-card">
        <p role="alert">{safeErrorMessage(pollError)}</p>
        <button type="button" className="btn btn-outline btn-sm" onClick={onRefresh}><RefreshCw size={15} />Cập nhật hàng đợi</button>
      </div>}
      {shown.map((entry) => <BatchCard key={entry.job.id} entry={entry} classLabel={classes.find((item) => item.id === entry.job.classId)?.name || entry.job.classId} options={options} collapsed={collapsed} />)}
    </div>
  </section>;
}

function BatchCard({ entry, classLabel, options, collapsed }: { entry: GradingJobWithItems; classLabel: string; options: HomeworkAiOptions; collapsed: boolean }) {
  const { job, items } = entry;
  const queryClient = useQueryClient();
  const toast = useToast();
  const [action, setAction] = useState<'cancel' | 'retry' | null>(null);
  const [actionError, setActionError] = useState<unknown>(null);
  const enqueueing = useHomeworkStore((state) => state.batchEnqueues.has(job.classId));
  const labels = useQuery({ ...homeworkQuery(job.classId), enabled: !collapsed, staleTime: Infinity });
  const label = queueItemLabel(labels.data?.data.students ?? [], labels.data?.data.lessons ?? []);

  const runAction = async (next: 'cancel' | 'retry') => {
    const key = homeworkBatchQueueQuery().queryKey;
    const store = useHomeworkStore.getState();
    const ids = new Set(items.filter((item) => item.status === 'failed').map((item) => item.submissionId));
    if (next === 'retry') {
      const latest = queryClient.getQueryData<BatchGradingQueueResponse>(key)?.data.jobs ?? [];
      const overlapping = latest.some((entry) => entry.job.classId === job.classId && entry.items.some((item) => isBusyGradingItem(entry, item) && ids.has(item.submissionId)));
      if (!ids.size || overlapping || !store.reserveBatchEnqueue(job.classId, [...ids])) {
        setActionError(new Error('Bài cần thử lại đang được xử lý hoặc đã được cập nhật. Hãy kiểm tra hàng đợi.'));
        return;
      }
    }
    const epoch = currentAuthEpoch();
    const controller = createOperationController();
    const current = () => isCurrentAuthEpoch(epoch) && !controller.signal.aborted;
    const refresh = () => queryClient.invalidateQueries({ queryKey: key, exact: true });
    setAction(next);
    setActionError(null);
    try {
      if (next === 'cancel') {
        await cancelGradingJob(job.id, controller.signal);
        if (!current()) return;
        toast.show('Đã gửi yêu cầu hủy. Các bài đã hoàn tất vẫn được giữ.', 'info');
      } else {
        const scope = store.batchRetryScopes.get(job.id);
        const homework = scope ?? (await queryClient.fetchQuery(homeworkQuery(job.classId))).data;
        if (!current()) return;
        const submissions = homework.submissions.filter((item) => ids.has(item.id));
        if (!submissions.length) throw new Error('Không tìm thấy bài nộp cần thử lại.');
        const apiKey = effectiveApiKey(options.apiKey);
        const response = await retryGradingJob(job.id, {
          submissions,
          students: homework.students,
          lessons: homework.lessons,
          modelId: scope?.modelId ?? options.aiModel,
          customModelId: scope?.customModelId ?? options.customModelId,
          thinkingLevel: scope?.thinkingLevel ?? options.thinkingLevel,
          ...(apiKey ? { apiKey } : {}),
        }, controller.signal);
        if (!current()) return;
        toast.show(`Đã đưa lại ${response.data.queued} bài lỗi vào hàng đợi.`, 'info');
      }
      await refresh();
    } catch (error) {
      if (!current()) return;
      setActionError(error instanceof ApiError && error.code === 'API_KEY_REQUIRED' ? new Error('Cần API key để thử lại lượt chấm này.') : error);
      await refresh();
    } finally {
      if (current()) {
        if (next === 'retry') store.releaseBatchEnqueue(job.classId);
        setAction(null);
      }
      releaseOperationController(controller);
    }
  };

  return <article className="batch-dock-card" aria-label={classLabel}>
    <GradingJobProgress entry={entry} classLabel={classLabel} action={action} enqueueing={enqueueing} actionError={actionError} onCancel={() => void runAction('cancel')} onRetry={() => void runAction('retry')} onClose={() => useHomeworkStore.getState().dismissBatchJob(job.id)} />
    {!collapsed && <ul className="queue-items">{[...items].sort((left, right) => itemRank(left) - itemRank(right)).map((item) => <QueueItem key={item.id} item={item} {...label(item)} />)}</ul>}
  </article>;
}
