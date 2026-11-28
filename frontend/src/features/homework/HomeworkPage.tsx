import { isGradingSuggestionKind, type BatchGradingQueueResponse, type GradingJobItem, type HomeworkLoadResponse, type HomeworkSubmission } from '@tool-lms/contracts';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../../app/providers';
import { useConfirm } from '../../components/ui/ConfirmDialog';
import { ErrorState } from '../../components/ui/ErrorState';
import { useToast } from '../../components/ui/Toast';
import { ApiError } from '../../lib/apiError';
import { createOperationController, isCurrentAuthEpoch, releaseOperationController } from '../../lib/operationContext';
import { captureHomeworkContext, createHomeworkOperationController, isCurrentHomeworkContext, releaseHomeworkOperationController, type HomeworkContextSnapshot } from './homeworkContext';
import { readHomeworkClassId, writeHomeworkClassId } from '../../lib/persistence';
import { runtimeRoutes } from '../../lib/runtimeRoutes';
import { batchMarkHomework, createGradingJob, getDownloadUrl, markHomework } from './api';
import { BatchActions } from './BatchActions';
import { BatchQueueDock } from './BatchQueueDock';
import { effectiveApiKey, HomeworkConfig, initialHomeworkAiOptions, type HomeworkAiOptions } from './HomeworkConfig';
import { HomeworkFilters } from './HomeworkFilters';
import { HomeworkSidebar } from './HomeworkSidebar';
import { homeworkBatchQueueQuery, homeworkClassesQuery, homeworkJobsQuery, homeworkQuery, homeworkScoreLogQuery } from './queries';
import { batchTitle, filterHomeworkSubmissions, homeworkStats, pendingSubmissions, selectedVisibleSubmissions, studentById, uploadSubmissions } from './selectors';
import { SubmissionTable } from './SubmissionTable';
import { useHomeworkStore, type FrozenGradingScope } from './store';
import { appendBatchGradingJob, useBatchGradingQueue } from './useBatchGradingQueue';
import { isActiveJob, isBusyGradingItem, marksOnLms, QUEUE_POLL_INTERVAL_MS, useHomeworkQueue } from './useHomeworkQueue';

export function HomeworkPage() {
  const auth = useAuth();
  const navigate = useNavigate();
  const toast = useToast();
  const confirm = useConfirm();
  const queryClient = useQueryClient();
  const [aiOptions, setAiOptions] = useState<HomeworkAiOptions>(initialHomeworkAiOptions);
  const [busyId, setBusyId] = useState<string | null>(null);
  const [queueingIds, setQueueingIds] = useState<ReadonlySet<string>>(() => new Set());
  const classId = useHomeworkStore((state) => state.classId);
  const lessonId = useHomeworkStore((state) => state.lessonId);
  const status = useHomeworkStore((state) => state.status);
  const drafts = useHomeworkStore((state) => state.drafts);
  const selectedIds = useHomeworkStore((state) => state.selectedIds);
  const batchScore = useHomeworkStore((state) => state.batchScore);
  const batchEnqueue = useHomeworkStore((state) => state.batchEnqueues.get(classId));

  useEffect(() => {
    if (!auth.loading && !auth.session && auth.error instanceof ApiError && auth.error.code === 'AUTH_REQUIRED') navigate(runtimeRoutes().loginForHomework, { replace: true });
  }, [auth.error, auth.loading, auth.session, navigate]);

  // Reopen the class this teacher last graded, so a reload lands on the same queue and history.
  const email = auth.session?.email || '';
  const restoredFor = useRef('');
  useEffect(() => {
    if (!email || restoredFor.current === email) return;
    restoredFor.current = email;
    const saved = readHomeworkClassId(email);
    if (saved && !useHomeworkStore.getState().classId) useHomeworkStore.getState().setClassId(saved);
  }, [email]);
  useEffect(() => {
    if (email && restoredFor.current === email) writeHomeworkClassId(email, useHomeworkStore.getState().classId);
  }, [classId, email]);

  const classes = useQuery({ ...homeworkClassesQuery(), enabled: Boolean(auth.session) });
  const homework = useQuery({ ...homeworkQuery(classId), enabled: Boolean(auth.session && classId) });
  const allSubmissions = useMemo(() => uploadSubmissions(homework.data?.data.submissions), [homework.data]);
  const pending = useMemo(() => pendingSubmissions(allSubmissions), [allSubmissions]);
  const selected = useMemo(() => selectedVisibleSubmissions(allSubmissions, selectedIds), [allSubmissions, selectedIds]);
  const filtered = useMemo(() => filterHomeworkSubmissions(allSubmissions, lessonId, status), [allSubmissions, lessonId, status]);
  const stats = useMemo(() => homeworkStats(allSubmissions), [allSubmissions]);
  const students = useMemo(() => homework.data?.data.students || [], [homework.data]);
  const lessons = useMemo(() => homework.data?.data.lessons || [], [homework.data]);
  const homeworkReady = homework.data?.data.classId === classId;

  useEffect(() => {
    const list = classes.data?.data.classes;
    if (list && classId && !list.some((item) => item.id === classId)) useHomeworkStore.getState().setClassId('');
  }, [classId, classes.data]);

  const batchQueue = useBatchGradingQueue(email);
  const queue = useHomeworkQueue({ enabled: Boolean(auth.session), classId, submissions: allSubmissions, students, homeworkReady, batchJobs: batchQueue.data?.data.jobs });
  const markJobRunning = queue.jobs.some((entry) => marksOnLms(entry) && isActiveJob(entry));
  const scoreLog = useQuery({ ...homeworkScoreLogQuery(classId), enabled: Boolean(auth.session && classId), refetchInterval: markJobRunning ? QUEUE_POLL_INTERVAL_MS : false });
  const busyIds = useMemo(() => {
    const ids = new Set([...queue.busyIds, ...queueingIds, ...(batchEnqueue ?? [])]);
    if (busyId) ids.add(busyId);
    return ids;
  }, [batchEnqueue, busyId, queue.busyIds, queueingIds]);

  useEffect(() => {
    if (homework.data?.data.classId === classId) useHomeworkStore.getState().hydrateDrafts(uploadSubmissions(homework.data.data.submissions));
  }, [classId, homework.data, homework.dataUpdatedAt]);

  useEffect(() => {
    setBusyId(null);
    setQueueingIds(new Set());
  }, [classId]);

  const refreshQueue = useCallback((jobClassId: string) => {
    void queryClient.invalidateQueries({ queryKey: homeworkJobsQuery(jobClassId).queryKey, exact: true });
    void queryClient.invalidateQueries({ queryKey: homeworkScoreLogQuery(jobClassId).queryKey, exact: true });
  }, [queryClient]);

  const markMutation = useMutation({ mutationFn: ({ requestClassId, submission, score, note, signal }: { requestClassId: string; submission: HomeworkSubmission; score: number; note: string; signal: AbortSignal }) => markHomework({ classId: requestClassId, id: submission.id, score, note }, signal), retry: false });
  const batchMutation = useMutation({ mutationFn: ({ requestClassId, submissions, signal }: { requestClassId: string; submissions: Array<{ id: string; score: number; note: string }>; signal: AbortSignal }) => batchMarkHomework({ classId: requestClassId, submissions }, signal), retry: false });
  const createJobMutation = useMutation({ mutationFn: ({ scope, apiKey, signal }: { scope: FrozenGradingScope; apiKey: string; signal: AbortSignal }) => createGradingJob({ ...scope, ...apiKeyField(apiKey) }, signal), retry: false });

  const refresh = async () => {
    await Promise.all([classes.refetch(), batchQueue.refetch()]);
    if (classId) await Promise.all([homework.refetch(), queue.refetch(), scoreLog.refetch()]);
  };

  const markSingle = async (submission: HomeworkSubmission) => {
    const draft = drafts[submission.id];
    const score = validScore(draft?.score);
    if (score == null) return toast.show('Điểm phải từ 0 đến 100', 'error');
    const note = draft?.note.trim() || '';
    const context = captureHomeworkContext(classId);
    if (!isCurrentHomeworkContext(context)) return;
    const controller = createHomeworkOperationController();
    setBusyId(submission.id);
    try {
      const response = await markMutation.mutateAsync({ requestClassId: context.classId, submission, score, note, signal: controller.signal });
      if (!isCurrentHomeworkContext(context)) return;
      const persisted = { id: submission.id, score: response.data.submission.score, note };
      updateHomeworkCache(queryClient, context.classId, (item) => item.id === submission.id ? { ...item, status: 'MARKED', score: persisted.score, note: persisted.note, markedAt: response.data.submission.markedAt, markedBy: response.data.submission.markedBy } : item);
      useHomeworkStore.getState().reconcilePersistedDrafts([persisted]);
      refreshQueue(context.classId);
      toast.show(`Đã chấm ${score} điểm!`);
    } catch (error) {
      if (isCurrentHomeworkContext(context) && !controller.signal.aborted) toast.show(error instanceof Error ? `Lỗi: ${error.message}` : 'Lỗi chấm điểm', 'error');
    } finally {
      releaseHomeworkOperationController(controller);
      if (isCurrentHomeworkContext(context)) setBusyId(null);
    }
  };

  const markSelected = async () => {
    const score = validScore(batchScore);
    if (score == null) return toast.show('Điểm phải từ 0 đến 100', 'error');
    if (!selected.length) return toast.show('Chưa chọn bài nào', 'error');
    const context = captureHomeworkContext(classId);
    if (!(await confirm({ title: 'Chấm bài đã chọn', description: `Chấm ${selected.length} bài đã chọn với ${score} điểm?`, confirmLabel: `Chấm ${selected.length} bài` }))) return;
    if (!isCurrentHomeworkContext(context)) return;
    await runBatchMark(selected.map((item) => ({ id: item.id, score, note: drafts[item.id]?.note || '' })), context, false);
  };

  const markAll = async () => {
    if (!pending.length) return toast.show('Không có bài chờ chấm', 'error');
    const context = captureHomeworkContext(classId);
    if (!(await confirm({ title: 'Chấm hàng loạt', description: `Bạn có chắc muốn chấm ${pending.length} bài với 100 điểm?`, confirmLabel: `Chấm ${pending.length} bài` }))) return;
    if (!isCurrentHomeworkContext(context)) return;
    await runBatchMark(pending.map((item) => ({ id: item.id, score: 100, note: '' })), context, true);
  };

  const runBatchMark = async (items: Array<{ id: string; score: number; note: string }>, context: HomeworkContextSnapshot, reload: boolean) => {
    if (!isCurrentHomeworkContext(context)) return;
    const controller = createHomeworkOperationController();
    try {
      const response = await batchMutation.mutateAsync({ requestClassId: context.classId, submissions: items, signal: controller.signal });
      if (!isCurrentHomeworkContext(context)) return;
      const requested = new Map(items.map((item) => [item.id, item]));
      const successes = new Map(response.data.results.filter((result) => result.success).map((result) => [result.id, result]));
      const persisted = Array.from(successes.values()).flatMap((result) => {
        const submitted = requested.get(result.id);
        return result.success && submitted ? [{ id: result.id, score: result.submission.score, note: submitted.note }] : [];
      });
      updateHomeworkCache(queryClient, context.classId, (item) => {
        const result = successes.get(item.id);
        const submitted = requested.get(item.id);
        return result?.success && submitted ? { ...item, status: 'MARKED', score: result.submission.score, note: submitted.note, markedAt: result.submission.markedAt, markedBy: result.submission.markedBy } : item;
      });
      useHomeworkStore.getState().reconcilePersistedDrafts(persisted);
      refreshQueue(context.classId);
      toast.show(`Đã chấm ${response.data.successCount}/${response.data.total} bài!`, response.data.failureCount ? 'info' : 'success');
      if (reload) await queryClient.refetchQueries({ queryKey: homeworkQuery(context.classId).queryKey, exact: true });
    } catch (error) {
      if (isCurrentHomeworkContext(context) && !controller.signal.aborted) toast.show(error instanceof Error ? `Lỗi: ${error.message}` : 'Lỗi chấm điểm', 'error');
    } finally { releaseHomeworkOperationController(controller); }
  };

  // A per-row AI click is queued on the server as a one-item job, so it keeps running and shows
  // up again after a reload. "AI" only fills the draft for review; "AI chấm & gửi" also marks it.
  const aiGradeSingle = async (submission: HomeworkSubmission, submit = false) => {
    const context = captureHomeworkContext(classId);
    if (!isCurrentHomeworkContext(context)) return;
    const scope: FrozenGradingScope = { classId: context.classId, kind: submit ? 'single_submit' : 'single', submissions: [submission], students, lessons, modelId: aiOptions.aiModel, customModelId: aiOptions.customModelId, thinkingLevel: aiOptions.thinkingLevel };
    const studentName = studentById(students, submission.studentUid)?.displayName || 'học sinh';
    const controller = createHomeworkOperationController();
    setQueueingIds((current) => new Set(current).add(submission.id));
    try {
      await createJobMutation.mutateAsync({ scope, apiKey: aiOptions.apiKey, signal: controller.signal });
      if (!isCurrentHomeworkContext(context)) return;
      toast.show(submit ? `Đã đưa bài của ${studentName} vào hàng đợi AI (chấm xong sẽ tự gửi).` : `Đã đưa bài của ${studentName} vào hàng đợi AI.`, 'info');
      await queryClient.invalidateQueries({ queryKey: homeworkJobsQuery(context.classId).queryKey, exact: true });
    } catch (error) {
      if (!isCurrentHomeworkContext(context) || controller.signal.aborted) return;
      if (enqueueFailureJobId(error)) void queryClient.invalidateQueries({ queryKey: homeworkJobsQuery(context.classId).queryKey, exact: true });
      toast.show(error instanceof ApiError && error.code === 'API_KEY_REQUIRED' ? 'Cần API key để dùng model đã chọn.' : error instanceof Error ? error.message : 'AI lỗi', 'error');
    } finally {
      releaseHomeworkOperationController(controller);
      if (isCurrentHomeworkContext(context)) setQueueingIds((current) => { const next = new Set(current); next.delete(submission.id); return next; });
    }
  };

  const startBatchAi = async (kind: 'all' | 'selected' | 'all_suggest') => {
    const scopeSubmissions = kind === 'selected' ? selected : pending;
    if (!scopeSubmissions.length || scopeSubmissions.some((item) => busyIds.has(item.id))) return;
    const context = captureHomeworkContext(classId);
    const scope: FrozenGradingScope = { classId: context.classId, kind, submissions: scopeSubmissions, students, lessons, modelId: aiOptions.aiModel, customModelId: aiOptions.customModelId, thinkingLevel: aiOptions.thinkingLevel };
    const apiKey = aiOptions.apiKey;
    const label = batchTitle(kind);
    const target = `${scopeSubmissions.length} bài ${kind === 'selected' ? 'đã chọn' : 'chờ chấm trong lớp'}`;
    const description = isGradingSuggestionKind(kind)
      ? `AI sẽ điền điểm và nhận xét cho ${target} để bạn duyệt trước khi gửi.`
      : `AI sẽ chấm ${target} và tự gửi điểm, nhận xét lên LMS.`;
    const accepted = await confirm({ title: label, description, confirmLabel: label });
    if (!accepted || !isCurrentHomeworkContext(context)) return;
    const ids = new Set(scopeSubmissions.map((item) => item.id));
    const store = useHomeworkStore.getState();
    const queueKey = homeworkBatchQueueQuery().queryKey;
    const latest = queryClient.getQueryData<BatchGradingQueueResponse>(queueKey)?.data.jobs ?? [];
    const overlapping = latest.some((entry) => entry.job.classId === context.classId && entry.items.some((item) => isBusyGradingItem(entry, item) && ids.has(item.submissionId)));
    if (overlapping || !store.reserveBatchEnqueue(context.classId, [...ids])) {
      toast.show('Có bài đang trong hàng đợi AI. Hãy thử lại khi bài xử lý xong.', 'info');
      return;
    }
    store.clearSelection();
    const controller = createOperationController();
    const current = () => isCurrentAuthEpoch(context.authEpoch) && !controller.signal.aborted;
    try {
      const response = await createJobMutation.mutateAsync({ scope, apiKey, signal: controller.signal });
      if (!current()) return;
      const { job } = response.data;
      await queryClient.cancelQueries({ queryKey: queueKey, exact: true });
      if (!current()) return;
      store.rememberBatchScope(job.id, scope);
      const items: GradingJobItem[] = scopeSubmissions.map((item) => ({
        id: `${job.id}:${item.id}`, submissionId: item.id, studentUid: item.studentUid, lessonId: item.lessonId,
        status: 'queued', score: null, note: null, error: null, result: null, createdAt: job.createdAt, updatedAt: job.updatedAt,
      }));
      appendBatchGradingJob(queryClient, { job, items }, response.requestId);
      toast.show(`Đã thêm ${scopeSubmissions.length} bài vào hàng đợi AI.`, 'info');
      await queryClient.invalidateQueries({ queryKey: queueKey, exact: true });
    } catch (error) {
      if (!current()) return;
      const recoverableJobId = enqueueFailureJobId(error);
      if (recoverableJobId) {
        store.rememberBatchScope(recoverableJobId, scope);
        toast.show(error instanceof Error ? error.message : 'Có thể thử lại các bài lỗi trong hàng đợi AI.', 'error');
        await queryClient.invalidateQueries({ queryKey: queueKey, exact: true });
      } else {
        toast.show(error instanceof Error ? error.message : 'Không tạo được job AI', 'error');
      }
    } finally {
      releaseOperationController(controller);
      if (current()) store.releaseBatchEnqueue(context.classId);
    }
  };

  const download = async (submission: HomeworkSubmission, key: string) => {
    const context = captureHomeworkContext(classId);
    if (!isCurrentHomeworkContext(context)) return;
    const controller = createHomeworkOperationController();
    try {
      const response = await getDownloadUrl(context.classId, submission.id, key, controller.signal);
      if (isCurrentHomeworkContext(context)) window.open(response.data.url, '_blank', 'noopener,noreferrer');
    } catch (error) {
      if (isCurrentHomeworkContext(context) && !controller.signal.aborted) toast.show(error instanceof Error ? `Lỗi: ${error.message}` : 'Không thể lấy đường dẫn tải', 'error');
    } finally { releaseHomeworkOperationController(controller); }
  };

  const batchActions = <BatchActions
    disabled={!homeworkReady || !allSubmissions.length || batchMutation.isPending}
    pendingCount={stats.pending}
    jobActive={Boolean(batchEnqueue) || !batchQueue.data || batchQueue.isError}
    pendingBusy={pending.some((item) => busyIds.has(item.id))}
    selectedBusy={selected.some((item) => busyIds.has(item.id))}
    onMarkSelected={() => void markSelected()}
    onMarkAll={() => void markAll()}
    onAiSelected={() => void startBatchAi('selected')}
    onAiAll={() => void startBatchAi('all_suggest')}
    onAiAllSubmit={() => void startBatchAi('all')}
  />;

  return <main className="homework-page" aria-label="Chấm bài tập">
    <HomeworkConfig value={aiOptions} onChange={setAiOptions} />
    {classes.error && auth.session ? <ErrorState error={classes.error} onRetry={() => void classes.refetch()} /> : <div className="homework-main">
      <HomeworkFilters classes={classes.data?.data.classes || []} lessons={lessons} refreshing={classes.isFetching || homework.isFetching} onRefresh={() => void refresh()} />
      <SubmissionTable classSelected={Boolean(classId)} submissions={filtered} students={students} lessons={lessons} loading={Boolean(classId && homework.isPending)} error={homework.error} busyIds={busyIds} onRetry={() => void homework.refetch()} onMark={(submission) => void markSingle(submission)} onAiGrade={(submission) => void aiGradeSingle(submission)} onAiGradeSubmit={(submission) => void aiGradeSingle(submission, true)} onDownload={(submission, key) => void download(submission, key)} summary={stats.total > 0 && <div className="homework-stats" role="group" aria-label="Thống kê bài nộp"><Stat label="Tổng bài nộp" value={stats.total} /><Stat label="Chờ chấm" value={stats.pending} tone="warning" /><Stat label="Đã chấm" value={stats.marked} tone="success" /></div>} actions={batchActions} />
    </div>}
    <HomeworkSidebar classSelected={Boolean(classId)} jobs={queue.jobs} jobsLoading={Boolean(classId) && queue.isPending} students={students} lessons={lessons} scoreLog={scoreLog.data?.data.entries || []} scoreLogLoading={Boolean(classId) && scoreLog.isPending} scoreLogError={scoreLog.error} scoreLogRefreshing={scoreLog.isFetching} onRefreshScoreLog={() => void scoreLog.refetch()} />
    {auth.session && <BatchQueueDock jobs={batchQueue.jobs} classes={classes.data?.data.classes ?? []} options={aiOptions} pollError={batchQueue.error} onRefresh={() => void batchQueue.refetch()} />}
  </main>;
}

function Stat({ label, value, tone = '' }: { label: string; value: number; tone?: string }) { return <div className={`homework-stat ${tone}`}><span className="homework-stat-label">{label}</span><strong className="homework-stat-value">{value}</strong></div>; }
function validScore(value: string | undefined): number | null { if (value == null || value.trim() === '') return null; const score = Number(value); return Number.isFinite(score) && score >= 0 && score <= 100 ? score : null; }
function apiKeyField(input: string): { apiKey?: string } { const apiKey = effectiveApiKey(input); return apiKey ? { apiKey } : {}; }
function enqueueFailureJobId(error: unknown): string | null { if (!(error instanceof ApiError) || error.code !== 'UPSTREAM_ERROR' || !error.details || typeof error.details !== 'object') return null; const value = (error.details as { jobId?: unknown }).jobId; return typeof value === 'string' && value ? value : null; }

function updateHomeworkCache(queryClient: ReturnType<typeof useQueryClient>, classId: string, update: (submission: HomeworkSubmission) => HomeworkSubmission) {
  queryClient.setQueryData<HomeworkLoadResponse>(homeworkQuery(classId).queryKey, (current) => current ? { ...current, data: { ...current.data, submissions: current.data.submissions.map(update) } } : current);
}
