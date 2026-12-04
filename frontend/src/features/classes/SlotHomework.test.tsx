import { cleanup, render, screen, waitFor } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import type { ClassDetail } from "@tool-lms/contracts";
import { AppProviders, appQueryClient } from "../../app/providers";
import { useCheckpointStore } from "../checkpoint/public/store";
import { useCommentStore } from "../comments/public/store";
import { useDemoStore } from "../demo/public/store";
import { SessionSelector } from "./SessionSelector";
import { classDetailQuery } from "./queries";

const BANK_TEXT = "ĐỀ BÀI 1:\nĐếm số lần nhấn phím\nHƯỚNG DẪN:\nBước 1: Khởi tạo biến";

function makeDetail(): ClassDetail {
  return {
    id: "class-1", name: "HDT-C4K-SA66-HB", status: "RUNNING", startDate: "2026-01-01", endDate: "2026-06-01", recentlyEnded: false,
    course: { id: "course-1", name: "Coding - Scratch Creator", shortName: "C4K-SA" }, sites: [{ id: "site-1", name: "Cơ sở 1" }], slotCount: 8,
    commentProgress: { state: "unknown", badgeText: "Chưa có dữ liệu", slotNumber: null, present: null, completed: null, missing: null },
    courseProcessId: "cp-1", courseProcess: null,
    slots: Array.from({ length: 8 }, (_, i) => ({
      id: `slot-${i + 1}`, index: i, date: "2026-03-01", summary: `<p>Chủ đề ${i + 1}</p>`,
      homework: i === 5 ? "<p>Bài cũ trên LMS</p><p>Dòng 2</p>" : "", studentAttendance: [],
    })),
  };
}

const envelope = (data: unknown) => ({ success: true, data, requestId: "slot-homework-test" });
const json = (data: unknown) => new Response(JSON.stringify(data), { headers: { "content-type": "application/json" } });

describe("SessionSelector homework (BTVN)", () => {
  let puts: Array<{ path: string; body: any }> = [];
  let bankGets: string[] = [];

  beforeEach(() => {
    cleanup();
    localStorage.clear();
    appQueryClient().clear();
    useCommentStore.getState().reset();
    useDemoStore.getState().reset();
    useCheckpointStore.getState().reset();
    puts = [];
    bankGets = [];
    const detail = makeDetail();
    appQueryClient().setQueryData(classDetailQuery(detail.id).queryKey, envelope({ class: detail }));
    vi.stubGlobal("fetch", vi.fn(async (input: RequestInfo | URL, init?: RequestInit) => {
      const path = typeof input === "string" ? input : input instanceof URL ? input.pathname : new URL(input.url).pathname;
      if (path.startsWith("/api/v2/homework-assignments/")) {
        bankGets.push(path);
        const session = Number(path.split("/").at(-1));
        return json(envelope({ assignment: { courseCode: "SA", sessionNumber: session, title: "My Blocks", practiceText: BANK_TEXT } }));
      }
      if (path.endsWith("/homework") && init?.method === "PUT") {
        const body = JSON.parse(String(init.body));
        puts.push({ path, body });
        return json(envelope({ slotId: path.split("/")[4], homework: `<p>${body.homework.split("\n").join("</p><p>")}</p>`, saved: true }));
      }
      throw new Error(`Unhandled request ${path}`);
    }));
  });

  afterEach(() => {
    cleanup();
    vi.unstubAllGlobals();
    appQueryClient().clear();
  });

  const renderAt = (value: string) => render(
    <AppProviders>
      <SessionSelector detail={makeDetail()} value={value} disabled={false} refreshing={false} onChange={vi.fn()} onRefresh={() => undefined} />
    </AppProviders>,
  );

  it("pre-fills an empty session with the bank practice part and saves it to the LMS", async () => {
    const user = userEvent.setup();
    renderAt("6");

    expect(await screen.findByText("Chưa có, bấm để lấy từ ngân hàng")).toBeVisible();
    expect(bankGets).toEqual(["/api/v2/homework-assignments/SA/7"]);

    await user.click(screen.getByRole("button", { name: "Chỉnh sửa bài tập về nhà" }));
    const textarea = screen.getByLabelText(/Bài tập về nhà buổi 7/);
    expect(textarea).toHaveValue(BANK_TEXT);
    expect(screen.getByText("Ngân hàng: SA buổi 7 - My Blocks")).toBeVisible();

    await user.click(screen.getByRole("button", { name: "Lưu lên LMS" }));
    await waitFor(() => expect(puts).toHaveLength(1));
    expect(puts[0]).toEqual({ path: "/api/v2/slots/slot-7/homework", body: { classId: "class-1", homework: BANK_TEXT } });
    expect(await screen.findByText("Đã lưu bài tập về nhà lên LMS!")).toBeVisible();
    await waitFor(() => expect(screen.queryByRole("textbox", { name: /Bài tập về nhà buổi 7/ })).not.toBeInTheDocument());
    expect(screen.getByText("ĐỀ BÀI 1:")).toBeVisible();
  });

  it("keeps homework already on the LMS and only imports from the bank on request", async () => {
    const user = userEvent.setup();
    renderAt("5");

    expect(screen.getByText("Bài cũ trên LMS")).toBeVisible();
    await user.click(screen.getByRole("button", { name: "Chỉnh sửa bài tập về nhà" }));
    const textarea = screen.getByLabelText(/Bài tập về nhà buổi 6/);
    expect(textarea).toHaveValue("Bài cũ trên LMS\nDòng 2");
    expect(screen.getByRole("button", { name: "Lưu lên LMS" })).toBeDisabled();

    await user.click(await screen.findByRole("button", { name: "Lấy từ ngân hàng" }));
    expect(textarea).toHaveValue(BANK_TEXT);
    expect(screen.getByRole("button", { name: "Lưu lên LMS" })).toBeEnabled();
  });
});
