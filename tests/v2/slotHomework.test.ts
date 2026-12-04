import { afterEach, describe, expect, it, vi } from "vitest";
import {
  HomeworkAssignmentResponseSchema,
  SaveSlotHomeworkResponseSchema,
  homeworkHtmlToText,
  homeworkTextToHtml,
  resolveHomeworkCourseCode,
} from "@tool-lms/contracts";
import { app } from "../../src/router";
import { extractPracticeSection } from "../../src/services/homeworkAssignmentService";
import type { Env, SessionRecord } from "../../src/types";

const session: SessionRecord = {
  id: "session-homework", email: "teacher@example.com", lmsToken: "token", tokenExpiry: 2_000_000_000, createdAt: "now", updatedAt: "now",
};

const detail = {
  id: "class-1", name: "HDT-C4K-SA66-HB", status: "RUNNING", startDate: "2026-04-04", endDate: "2099-01-01", courseProcessId: "process-1",
  course: { id: "course-1", name: "Coding - Scratch Creator", shortName: "C4K-SA" }, classSites: [{ _id: "site-1", name: "Online" }],
  slots: Array.from({ length: 7 }, (_, index) => ({
    _id: `slot-${index + 1}`, index, date: "2026-07-01", summary: "", homework: index === 6 ? "<p>Bài cũ &amp; mới</p>" : "", studentAttendance: [],
  })),
};

const bankRow = {
  course_code: "SA", session_number: 7, title: "My Blocks",
  problem_text: "BÀI TẬP VỀ NHÀ\nTRẮC NGHIỆM\nCÂU HỎI 1:\nA.\n3\nTHỰC HÀNH\nĐỀ BÀI 1:\nĐếm số lần nhấn phím\n\n\n\nHƯỚNG DẪN:\nBước 1: Khởi tạo biến\nĐáp án tham khảo:\nwhen flag clicked",
};

function env(queries: Array<{ sql: string; bindings: unknown[] }> = []): Env {
  return {
    ASSETS: { fetch: async () => new Response("asset") },
    DB: {
      prepare(sql: string) {
        let bindings: unknown[] = [];
        return {
          bind(...values: unknown[]) { bindings = values; return this; },
          async first() {
            queries.push({ sql, bindings });
            return bindings[0] === "SA" && bindings[1] === 7 ? bankRow : null;
          },
        };
      },
    },
    SESSION_CACHE: { get: async () => session, put: async () => undefined, delete: async () => undefined },
    TOKEN_CACHE: { get: async () => null, put: async () => undefined },
  } as unknown as Env;
}

function request(path: string, init: RequestInit = {}, currentEnv = env()) {
  const headers = new Headers(init.headers);
  headers.set("cookie", "lms_session=session-homework");
  if (init.method && init.method !== "GET") headers.set("origin", "http://local.test");
  if (init.body) headers.set("content-type", "application/json");
  return app.request(`http://local.test${path}`, { ...init, headers }, currentEnv);
}

afterEach(() => vi.restoreAllMocks());

describe("slot homework (Bài tập về nhà)", () => {
  it("saves homework with the same slot-only payload the LMS UI sends", async () => {
    const calls: any[] = [];
    vi.spyOn(globalThis, "fetch").mockImplementation(async (_input, init) => {
      const body = JSON.parse(String(init?.body));
      calls.push(body);
      return Response.json(body.operationName === "GetClassById" ? { data: { classesById: detail } } : { data: { classes: { updateSlotComment: { id: "class-1" } } } });
    });

    const response = await request("/api/v2/slots/slot-7/homework", {
      method: "PUT",
      body: JSON.stringify({ classId: "class-1", homework: "Đề bài 1: <Rocket>\n\nĐề bài 2" }),
    });

    expect(response.status).toBe(200);
    const html = "<p>Đề bài 1: &lt;Rocket&gt;</p><p><br></p><p>Đề bài 2</p>";
    expect(SaveSlotHomeworkResponseSchema.parse(await response.json()).data).toEqual({ slotId: "slot-7", homework: html, saved: true });
    expect(calls.map((call) => call.operationName)).toEqual(["GetClassById", "UpdateSlotComment"]);
    expect(calls[0].query).toContain("homework");
    expect(calls[1].variables.payload).toEqual({
      slotId: "slot-7", classSiteId: "site-1", sessionNumber: 7, homework: html,
      classId: "class-1", slotType: "Default", totalScore: null, rank: "", courseProcessId: "process-1",
    });
  });

  it("rejects blank homework before calling the LMS", async () => {
    const fetchSpy = vi.spyOn(globalThis, "fetch");
    const response = await request("/api/v2/slots/slot-7/homework", { method: "PUT", body: JSON.stringify({ classId: "class-1", homework: "   " }) });
    expect(response.status).toBe(422);
    expect(fetchSpy).not.toHaveBeenCalled();
  });

  it("returns the practice part of the bank exercise for a course and session", async () => {
    const queries: Array<{ sql: string; bindings: unknown[] }> = [];
    const found = await request("/api/v2/homework-assignments/SA/7", {}, env(queries));
    expect(HomeworkAssignmentResponseSchema.parse(await found.json()).data.assignment).toEqual({
      courseCode: "SA", sessionNumber: 7, title: "My Blocks",
      practiceText: "ĐỀ BÀI 1:\nĐếm số lần nhấn phím\n\nHƯỚNG DẪN:\nBước 1: Khởi tạo biến",
    });
    expect(queries[0].bindings).toEqual(["SA", 7]);

    const missing = await request("/api/v2/homework-assignments/SA/5");
    expect(HomeworkAssignmentResponseSchema.parse(await missing.json()).data.assignment).toBeNull();
    expect((await request("/api/v2/homework-assignments/CSA/1")).status).toBe(422);
    expect((await request("/api/v2/homework-assignments/SA/0")).status).toBe(422);
  });

  it("finds practice headings in every bank format and stops at teacher solutions", () => {
    expect(extractPracticeSection("Trắc nghiệm (8 câu)\nCâu 1\nTự luận (1 câu - 2.0 điểm)\nViết chương trình\nĐáp án tham khảo:\nclass A:")).toBe("Viết chương trình");
    expect(extractPracticeSection("THỰC HÀNH\nThiết kế giao diện\nBài làm mẫu:")).toBe("Thiết kế giao diện");
    expect(extractPracticeSection("YÊU CẦU\nLưu Đáp án đúng của câu hỏi\nTHỰC HÀNH\nLưu:\nĐáp án đúng")).toBe("Lưu:\nĐáp án đúng");
    expect(extractPracticeSection("TRẮC NGHIỆM\nCÂU HỎI 1:\nĐáp án đúng là: D")).toBeNull();
  });

  it("maps LMS class names to bank course codes", () => {
    expect(resolveHomeworkCourseCode("HDT-C4K-SA66-HB")).toBe("SA");
    expect(resolveHomeworkCourseCode("NCT-C4K-PTB39-HB")).toBe("PTB");
    expect(resolveHomeworkCourseCode("HDT-JSI41")).toBe("JSI");
    expect(resolveHomeworkCourseCode("HDT-C4K-GB130")).toBe("GB");
    expect(resolveHomeworkCourseCode("HDT-CSB38", "CSB")).toBeNull();
    expect(resolveHomeworkCourseCode("Lớp Python", "C4K-PTI")).toBe("PTI");
  });

  it("round-trips homework text through LMS paragraph HTML", () => {
    const text = "Đề bài 1: a < b & c\n\nHƯỚNG DẪN:\nBước 1";
    expect(homeworkHtmlToText(homeworkTextToHtml(text))).toBe(text);
    expect(homeworkHtmlToText("<p>denise buổi 7 </p>")).toBe("denise buổi 7");
    expect(homeworkHtmlToText("<p>Dòng 1<br>Dòng 2</p><p><br></p><p>Dòng 3</p>")).toBe("Dòng 1\nDòng 2\n\nDòng 3");
  });
});
