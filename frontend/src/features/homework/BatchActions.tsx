import { CheckCheck, Send, Sparkles, Zap } from 'lucide-react';
import { batchTitle } from './selectors';
import { useHomeworkStore } from './store';

export function BatchActions({ disabled, pendingCount, jobActive, pendingBusy, selectedBusy, onMarkSelected, onMarkAll, onAiSelected, onAiAll, onAiAllSubmit }: {
  disabled: boolean;
  pendingCount: number;
  jobActive: boolean;
  pendingBusy: boolean;
  selectedBusy: boolean;
  onMarkSelected: () => void;
  onMarkAll: () => void;
  onAiSelected: () => void;
  onAiAll: () => void;
  onAiAllSubmit: () => void;
}) {
  const selectedCount = useHomeworkStore((state) => state.selectedIds.size);
  const batchScore = useHomeworkStore((state) => state.batchScore);
  const setBatchScore = useHomeworkStore((state) => state.setBatchScore);
  return <div className="batch-actions">
    <div className="batch-actions-info">
      <strong>Thao tác hàng loạt</strong>
      <span>{selectedCount ? `Đã chọn ${selectedCount} bài` : `${pendingCount} bài chờ chấm`}</span>
    </div>
    <div className="batch-actions-group" role="group" aria-label="Chấm tay">
      <label className="batch-score-field"><span>Điểm</span><input aria-label="Điểm chấm hàng loạt" type="number" className="score-input" min="0" max="100" value={batchScore} disabled={disabled} onChange={(event) => setBatchScore(event.target.value)} /></label>
      <button type="button" className="btn btn-success btn-sm" disabled={disabled || selectedCount === 0 || selectedBusy} onClick={onMarkSelected}><CheckCheck size={15} />Chấm đã chọn ({selectedCount})</button>
      <button type="button" className="btn btn-outline btn-sm" disabled={disabled || pendingCount === 0 || pendingBusy} onClick={onMarkAll} title={`Chấm ${pendingCount} bài chờ với 100 điểm`}><Zap size={15} />Chấm tất cả 100</button>
    </div>
    <span className="batch-actions-divider" aria-hidden="true" />
    <div className="batch-actions-group" role="group" aria-label="Chấm bằng AI">
      <button type="button" className="btn btn-outline btn-outline-primary btn-sm" disabled={disabled || pendingCount === 0 || jobActive || pendingBusy} onClick={onAiAll}><Sparkles size={15} />{batchTitle('all_suggest')}</button>
      <button type="button" className="btn btn-primary btn-sm" disabled={disabled || pendingCount === 0 || jobActive || pendingBusy} onClick={onAiAllSubmit}><Send size={15} />{batchTitle('all')}</button>
      <button type="button" className="btn btn-outline btn-outline-primary btn-sm" disabled={disabled || selectedCount === 0 || jobActive || selectedBusy} onClick={onAiSelected}><Send size={15} />{batchTitle('selected')} ({selectedCount})</button>
    </div>
  </div>;
}
