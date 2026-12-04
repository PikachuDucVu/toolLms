import { homeworkHtmlToText, resolveHomeworkCourseCode, type ClassDetail, type Slot } from "@tool-lms/contracts";
import { useQuery, useQueryClient } from "@tanstack/react-query";
import { BookOpen, DownloadCloud, Pencil } from "lucide-react";
import { useEffect, useState } from "react";
import { useToast } from "../../components/ui/Toast";
import { saveSlotHomework } from "./api";
import { classDetailQuery, homeworkAssignmentQuery } from "./queries";

export type SlotHomeworkState = ReturnType<typeof useSlotHomework>;

/** "Bài tập về nhà" of the selected session: LMS value, bank suggestion, draft and save. */
export function useSlotHomework(detail: ClassDetail | undefined, slot: Slot | undefined, sessionNumber: number | null) {
  const toast = useToast();
  const queryClient = useQueryClient();
  const courseCode = detail ? resolveHomeworkCourseCode(detail.name, detail.course?.shortName, detail.course?.name) : null;
  const bankQuery = useQuery(homeworkAssignmentQuery(slot ? courseCode : null, slot ? sessionNumber : null));
  const assignment = bankQuery.data?.data.assignment ?? null;
  const bankText = assignment?.practiceText ?? "";
  // Shown right after a save, until the session changes (mirrors the topic pill's optimistic summary).
  const [savedHtml, setSavedHtml] = useState<string | null>(null);
  const homeworkHtml = savedHtml ?? slot?.homework ?? "";
  const savedText = homeworkHtml ? homeworkHtmlToText(homeworkHtml) : "";

  const [open, setOpen] = useState(false);
  const [draft, setDraft] = useState("");
  const [touched, setTouched] = useState(false);
  const [saving, setSaving] = useState(false);

  useEffect(() => {
    setOpen(false);
    setDraft("");
    setTouched(false);
    setSavedHtml(null);
  }, [slot?.id]);

  // Auto-import: an empty session starts from the bank's practice part, also when it loads after opening.
  useEffect(() => {
    if (open && !touched && !savedText && bankText) setDraft(bankText);
  }, [open, touched, savedText, bankText]);

  const openEditor = () => {
    setDraft(savedText || bankText);
    setTouched(false);
    setOpen(true);
  };
  const editDraft = (value: string) => {
    setDraft(value);
    setTouched(true);
  };
  const importFromBank = () => {
    if (!bankText) return;
    setDraft(bankText);
    setTouched(true);
  };

  const save = async () => {
    if (!detail || !slot) return;
    const homework = draft.trim();
    if (!homework) {
      toast.show("Vui lòng nhập bài tập về nhà", "error");
      return;
    }
    setSaving(true);
    try {
      const result = await saveSlotHomework(slot.id, { classId: detail.id, homework });
      queryClient.setQueryData(classDetailQuery(detail.id).queryKey, (old: unknown) => {
        const envelope = old as { data?: { class?: ClassDetail } } | undefined;
        const classData = envelope?.data?.class;
        if (!envelope?.data || !classData?.slots) return old;
        return {
          ...envelope,
          data: {
            ...envelope.data,
            class: { ...classData, slots: classData.slots.map((item) => (item.id === slot.id ? { ...item, homework: result.data.homework } : item)) },
          },
        };
      });
      setSavedHtml(result.data.homework);
      toast.show("Đã lưu bài tập về nhà lên LMS!", "success");
      setOpen(false);
    } catch (cause) {
      if (!(cause instanceof DOMException && cause.name === "AbortError")) {
        toast.show(`Lỗi lưu bài tập về nhà: ${cause instanceof Error ? cause.message : String(cause)}`, "error");
      }
    } finally {
      setSaving(false);
    }
  };

  return {
    slot,
    sessionNumber,
    courseCode,
    assignment,
    bankText,
    bankLoading: bankQuery.isLoading && bankQuery.fetchStatus !== "idle",
    savedText,
    open,
    draft,
    dirty: draft.trim() !== savedText.trim(),
    saving,
    openEditor,
    closeEditor: () => setOpen(false),
    editDraft,
    importFromBank,
    save,
  };
}

export function SlotHomeworkPill({ state, disabled }: { state: SlotHomeworkState; disabled: boolean }) {
  const { slot, savedText, bankText, open } = state;
  const firstLine = savedText.split("\n").find((line) => line.trim()) || "";
  const placeholder = bankText ? "Chưa có, bấm để lấy từ ngân hàng" : "Chưa có bài tập về nhà";
  const canOpen = Boolean(slot) && !disabled && !open;
  return (
    <div
      className={`slot-topic-card slot-homework-card ${savedText ? "" : "is-empty"}`}
      onClick={canOpen ? state.openEditor : undefined}
      title={savedText || placeholder}
    >
      <div className="slot-topic-content">
        <BookOpen className="topic-icon" size={15} />
        <span className="topic-label">BTVN:</span>
        <span className="topic-text">{firstLine || placeholder}</span>
      </div>
      <button
        type="button"
        className="topic-edit-btn"
        onClick={(event) => {
          event.stopPropagation();
          if (canOpen) state.openEditor();
        }}
        disabled={!canOpen}
        aria-label="Chỉnh sửa bài tập về nhà"
        title="Chỉnh sửa bài tập về nhà"
      >
        <Pencil size={13} />
      </button>
    </div>
  );
}

export function SlotHomeworkPanel({ state }: { state: SlotHomeworkState }) {
  const { open, draft, saving, assignment, bankText, bankLoading, courseCode, sessionNumber, savedText } = state;
  if (!open) return null;
  const source = bankLoading
    ? "Đang tìm bài trong ngân hàng..."
    : assignment
      ? `Ngân hàng: ${assignment.courseCode} buổi ${assignment.sessionNumber}${assignment.title ? ` - ${assignment.title}` : ""}${bankText ? "" : " (không có phần thực hành)"}`
      : courseCode
        ? `Ngân hàng chưa có bài ${courseCode} buổi ${sessionNumber ?? "?"}`
        : "Không nhận ra khóa học của lớp trong ngân hàng bài tập";
  return (
    <div className="summary-edit-panel slot-homework-panel" id="slotHomeworkPanel">
      <label className="slot-homework-heading" htmlFor="slotHomework">
        <strong>Bài tập về nhà buổi {sessionNumber ?? "?"}</strong>
        <span>{source}</span>
      </label>
      <textarea
        className="form-input"
        id="slotHomework"
        placeholder="Nhập bài tập về nhà cho buổi học..."
        rows={8}
        value={draft}
        onChange={(event) => state.editDraft(event.target.value)}
        onKeyDown={(event) => {
          if ((event.ctrlKey || event.metaKey) && event.key === "Enter") {
            event.preventDefault();
            if (!saving && draft.trim()) void state.save();
          }
        }}
        autoFocus
      />
      <div className="summary-edit-footer">
        <span className="summary-hint">{savedText ? "Đang sửa bài đã lưu trên LMS" : "Chưa lưu lên LMS"} · Ctrl + Enter để lưu nhanh</span>
        <div className="summary-actions">
          {bankText && (
            <button type="button" className="btn btn-sm btn-outline" onClick={state.importFromBank} disabled={saving || draft === bankText}>
              <DownloadCloud size={14} /> Lấy từ ngân hàng
            </button>
          )}
          <button type="button" className="btn btn-sm btn-outline" onClick={state.closeEditor} disabled={saving}>
            Hủy
          </button>
          <button type="button" className="btn btn-sm btn-primary" onClick={() => void state.save()} disabled={saving || !draft.trim() || !state.dirty}>
            {saving ? "Đang lưu..." : "Lưu lên LMS"}
          </button>
        </div>
      </div>
    </div>
  );
}
