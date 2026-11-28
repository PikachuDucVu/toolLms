import type { GradingJobWithItems } from '@tool-lms/contracts';
import { AlertTriangle, RotateCcw, Square, X } from 'lucide-react';
import { safeErrorMessage } from '../../app/providers';
import { formatTime } from './HomeworkSidebar';
import { batchTitle } from './selectors';
import { isActiveJob } from './useHomeworkQueue';

const statusLabels = { queued: 'Đang chờ xử lý', running: 'Đang xử lý', completed: 'Đã hoàn tất', cancelled: 'Đã yêu cầu hủy' };

export function GradingJobProgress({ entry, classLabel, action, enqueueing, actionError, onCancel, onRetry, onClose }: {
  entry: GradingJobWithItems;
  classLabel: string;
  action: 'cancel' | 'retry' | null;
  enqueueing: boolean;
  actionError: unknown;
  onCancel: () => void;
  onRetry: () => void;
  onClose: () => void;
}) {
  const { job, items } = entry;
  const active = isActiveJob(entry);
  const cancelled = items.filter((item) => item.status === 'cancelled').length;
  const done = job.completedItems + job.failedItems + cancelled;
  const percent = job.totalItems ? Math.min(100, Math.round(done / job.totalItems * 100)) : 0;
  const time = formatTime(job.createdAt);
  return <section className="job-progress" aria-label="Tiến độ AI chấm bài">
    <div className="job-progress-head">
      <div className="job-progress-title">
        <h3>{classLabel}</h3>
        <p>{batchTitle(job.kind)} <span className={`job-status job-status-${job.status}`}>{statusLabels[job.status]}</span></p>
        <p>{time && `${time} · `}{done}/{job.totalItems} bài · {job.completedItems} thành công · {job.failedItems} lỗi{cancelled ? ` · ${cancelled} đã hủy` : ''}</p>
      </div>
      <div className="job-actions">
        {active && <button type="button" className="btn btn-outline btn-sm" disabled={Boolean(action)} onClick={onCancel}><Square size={14} />{action === 'cancel' ? 'Đang hủy...' : 'Hủy job'}</button>}
        {job.failedItems > 0 && <button type="button" className="btn btn-primary btn-sm" disabled={Boolean(action) || enqueueing} onClick={onRetry}><RotateCcw size={15} />{action === 'retry' ? 'Đang thử lại...' : `Thử lại ${job.failedItems} bài lỗi`}</button>}
        {!active && <button type="button" className="icon-button" aria-label="Đóng tiến độ" disabled={Boolean(action)} onClick={onClose}><X size={16} /></button>}
      </div>
    </div>
    <div className="job-progress-bar"><div className="progress-track size-sm" role="progressbar" aria-valuemin={0} aria-valuemax={100} aria-valuenow={percent} aria-label={`Tiến độ ${percent}%`}><span style={{ width: `${percent}%` }} /></div><span className="job-progress-percent">{percent}%</span></div>
    {job.status === 'cancelled' && <p className="job-truth-note">Các bài đã hoàn tất vẫn được giữ. Bài đang xử lý có thể hoàn tất trước khi lệnh hủy được nhận.</p>}
    {Boolean(actionError) && <div className="job-error" role="alert"><AlertTriangle size={17} /><span>{safeErrorMessage(actionError)}</span></div>}
  </section>;
}
