"use client";

import { useEffect, useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { Eraser, Loader2, X } from "lucide-react";
import { getLoanEditData, saveLoanEdit } from "@/app/actions/loans";
import type { LoanDbStatus, LoanEditData, LoanPaymentEditRow } from "@/lib/lending/types";

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

const STATUS_OPTIONS: Array<{ value: LoanDbStatus; label: string }> = [
  { value: "active", label: "Active" },
  { value: "for_renewal", label: "For Renewal" },
  { value: "overdue", label: "Overdue" },
  { value: "completed", label: "Completed" },
  { value: "cancelled", label: "Cancelled" },
];

function toIsoDate(date: Date) {
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, "0");
  const day = String(date.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
}

function parseIsoDate(value: string) {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(value)) return null;
  const date = new Date(`${value}T00:00:00`);
  return Number.isNaN(date.getTime()) ? null : date;
}

function addDaysIso(value: string, days: number) {
  const date = parseIsoDate(value);
  if (!date) return "";
  date.setDate(date.getDate() + days);
  return toIsoDate(date);
}

/** Snap to that week's Friday (same week Mon–Sun; Friday = collection day). */
function snapToFriday(value: string) {
  const date = parseIsoDate(value);
  if (!date) return "";
  const day = date.getDay(); // 0 Sun … 5 Fri
  const delta = day <= 5 ? 5 - day : 5 + (7 - day);
  date.setDate(date.getDate() + delta);
  return toIsoDate(date);
}

/**
 * Fill blank paid-on dates with weekly Fridays.
 * Anchor = first dated week, else release date snapped to Friday as week 1.
 * Existing dates are kept.
 */
function suggestFridayDates(
  rows: LoanPaymentEditRow[],
  releaseDate: string,
): LoanPaymentEditRow[] {
  const anchor = rows.find((row) => row.paidOn);
  const anchorWeek = anchor?.weekNo ?? 1;
  const anchorDate = anchor?.paidOn
    ? snapToFriday(anchor.paidOn) || anchor.paidOn
    : releaseDate
      ? snapToFriday(releaseDate) || releaseDate
      : "";

  if (!anchorDate) return rows;

  return rows.map((row) => {
    if (row.paidOn) return row;
    const suggested = addDaysIso(anchorDate, (row.weekNo - anchorWeek) * 7);
    return suggested ? { ...row, paidOn: suggested } : row;
  });
}

type Props = {
  loanId: string;
  onClose: () => void;
};

export function LoanEditModal({ loanId, onClose }: Props) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [data, setData] = useState<LoanEditData | null>(null);
  const [releaseDate, setReleaseDate] = useState("");
  const [status, setStatus] = useState<LoanDbStatus>("active");
  const [payments, setPayments] = useState<LoanPaymentEditRow[]>([]);
  const [lockedWeeks, setLockedWeeks] = useState<Set<number>>(new Set());

  useEffect(() => {
    let cancelled = false;

    async function load() {
      setLoading(true);
      setError(null);
      const result = await getLoanEditData(loanId);
      if (cancelled) return;

      if ("error" in result) {
        setError(result.error);
        setData(null);
        setLoading(false);
        return;
      }

      const suggested = suggestFridayDates(result.data.payments, result.data.releaseDate);
      setData(result.data);
      setReleaseDate(result.data.releaseDate);
      setStatus(result.data.status);
      setPayments(suggested);
      setLockedWeeks(new Set());
      setLoading(false);
    }

    void load();
    return () => {
      cancelled = true;
    };
  }, [loanId]);

  useEffect(() => {
    const previous = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape" && !pending) onClose();
    };
    window.addEventListener("keydown", onKeyDown);
    return () => {
      document.body.style.overflow = previous;
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [onClose, pending]);

  function updatePayment(weekNo: number, patch: Partial<LoanPaymentEditRow>) {
    if (lockedWeeks.has(weekNo) && ("paidOn" in patch || "amount" in patch)) {
      return;
    }
    setPayments((rows) => {
      const next = rows.map((row) => (row.weekNo === weekNo ? { ...row, ...patch } : row));
      // If the anchor week date changes, refresh blank later weeks as Fridays.
      if (typeof patch.paidOn === "string" && patch.paidOn) {
        const datedBefore = rows.filter((row) => row.paidOn).map((row) => row.weekNo);
        const isEarliestAnchor =
          datedBefore.length === 0 || Math.min(...datedBefore, weekNo) === weekNo;
        if (isEarliestAnchor) {
          return suggestFridayDates(next, releaseDate).map((row) =>
            lockedWeeks.has(row.weekNo)
              ? (next.find((item) => item.weekNo === row.weekNo) ?? row)
              : row,
          );
        }
      }
      return next;
    });
  }

  function toggleLock(weekNo: number) {
    setLockedWeeks((prev) => {
      const next = new Set(prev);
      if (next.has(weekNo)) next.delete(weekNo);
      else next.add(weekNo);
      return next;
    });
  }

  function fillFridaySuggestions() {
    setPayments((rows) =>
      suggestFridayDates(rows, releaseDate).map((row) =>
        lockedWeeks.has(row.weekNo)
          ? (rows.find((item) => item.weekNo === row.weekNo) ?? row)
          : row,
      ),
    );
  }

  function clearAllDates() {
    setPayments((rows) =>
      rows.map((row) =>
        lockedWeeks.has(row.weekNo)
          ? row
          : {
              ...row,
              paidOn: "",
              amount: data?.weeklyDue ?? row.amount,
            },
      ),
    );
  }

  function handleSave() {
    if (!data) return;
    setError(null);
    startTransition(async () => {
      const result = await saveLoanEdit({
        loanId: data.id,
        releaseDate,
        status,
        payments,
      });
      if (result.error) {
        setError(result.error);
        return;
      }
      router.refresh();
      onClose();
    });
  }

  const paidCount = payments.filter((row) => row.paidOn).length;
  const paidTotal = payments
    .filter((row) => row.paidOn)
    .reduce((sum, row) => sum + Number(row.amount || 0), 0);
  const projectedBalance = Math.max(0, (data?.totalPayable ?? 0) - paidTotal);

  return (
    <div
      className="fixed inset-0 z-50 flex items-end justify-center bg-black/40 p-4 sm:items-center"
      role="dialog"
      aria-modal="true"
      aria-labelledby="loan-edit-title"
      onClick={() => {
        if (!pending) onClose();
      }}
    >
      <div
        className="flex max-h-[92vh] w-full max-w-2xl flex-col overflow-hidden rounded-[28px] bg-white shadow-xl ring-1 ring-[#E4EEE8]"
        onClick={(event) => event.stopPropagation()}
      >
        <div className="flex items-start justify-between gap-4 border-b border-[#EEF3EF] px-5 py-4 sm:px-6">
          <div className="min-w-0">
            <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">Edit loan</p>
            <h2 id="loan-edit-title" className="mt-1 truncate text-lg font-extrabold text-auth-text">
              {data?.loanNo ?? "Loading…"}
            </h2>
            {data ? (
              <p className="mt-0.5 truncate text-sm text-auth-muted">
                {data.borrowerName} · {data.accountNo}
              </p>
            ) : null}
          </div>
          <button
            type="button"
            aria-label="Close"
            disabled={pending}
            onClick={onClose}
            className="inline-flex h-9 w-9 shrink-0 items-center justify-center rounded-xl text-auth-muted hover:bg-[#F3F7F4] hover:text-auth-text disabled:opacity-50"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        <div className="flex-1 overflow-y-auto px-5 py-5 sm:px-6">
          {loading ? (
            <div className="flex items-center justify-center gap-2 py-16 text-auth-muted">
              <Loader2 className="h-5 w-5 animate-spin" />
              Loading loan…
            </div>
          ) : error && !data ? (
            <p className="rounded-2xl bg-red-50 px-4 py-3 text-sm font-semibold text-red-700">
              {error}
            </p>
          ) : data ? (
            <div className="space-y-5">
              <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                <label className="block">
                  <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                    Release date
                  </span>
                  <input
                    type="date"
                    value={releaseDate}
                    onChange={(event) => setReleaseDate(event.target.value)}
                    className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
                  />
                </label>
                <label className="block">
                  <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                    Status
                  </span>
                  <select
                    value={status}
                    onChange={(event) => setStatus(event.target.value as LoanDbStatus)}
                    className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
                  >
                    {STATUS_OPTIONS.map((option) => (
                      <option key={option.value} value={option.value}>
                        {option.label}
                      </option>
                    ))}
                  </select>
                </label>
              </div>

              <div className="grid grid-cols-2 gap-3 rounded-2xl bg-[#F7FBF8] p-4 ring-1 ring-[#E4EEE8] sm:grid-cols-4">
                <SummaryChip label="Principal" value={pesos.format(data.principal)} />
                <SummaryChip label="Weekly due" value={pesos.format(data.weeklyDue)} />
                <SummaryChip label="Weeks dated" value={`${paidCount}/${data.termWeeks}`} />
                <SummaryChip label="Balance after save" value={pesos.format(projectedBalance)} />
              </div>

              <div>
                <div className="mb-2 flex flex-col gap-2 sm:flex-row sm:items-end sm:justify-between">
                  <div>
                    <h3 className="text-sm font-extrabold text-auth-text">Payment dates</h3>
                    <p className="mt-0.5 text-xs text-auth-muted">
                      Check Lock to keep a date when using Clear all dates.
                    </p>
                  </div>
                  <div className="flex shrink-0 flex-wrap gap-2">
                    <button
                      type="button"
                      onClick={clearAllDates}
                      className="rounded-xl border border-[#FECACA] bg-white px-3 py-2 text-xs font-bold text-red-600 hover:bg-red-50"
                    >
                      Clear all dates
                    </button>
                    <button
                      type="button"
                      onClick={fillFridaySuggestions}
                      className="rounded-xl border border-[#DCE6E0] bg-white px-3 py-2 text-xs font-bold text-brand-800 hover:bg-[#F3F7F4]"
                    >
                      Suggest Fridays
                    </button>
                  </div>
                </div>

                <div className="overflow-hidden rounded-2xl ring-1 ring-[#E4EEE8]">
                  <div className="grid grid-cols-[4rem_1fr_1fr_2.5rem_2.75rem] gap-2 bg-[#F7FBF8] px-3 py-2 text-[11px] font-bold tracking-wide text-auth-muted uppercase">
                    <span>Week</span>
                    <span>Amount</span>
                    <span>Date paid</span>
                    <span className="sr-only">Clear</span>
                    <span className="text-center">Lock</span>
                  </div>
                  <div className="max-h-[40vh] divide-y divide-[#EEF3EF] overflow-y-auto">
                    {payments.map((row) => {
                      const locked = lockedWeeks.has(row.weekNo);
                      return (
                        <div
                          key={row.weekNo}
                          className="grid grid-cols-[4rem_1fr_1fr_2.5rem_2.75rem] items-center gap-2 px-3 py-2"
                        >
                          <span className="text-sm font-bold text-auth-text">{row.weekNo}</span>
                          <input
                            type="number"
                            min={0}
                            step="0.01"
                            value={row.amount}
                            disabled={locked}
                            onChange={(event) =>
                              updatePayment(row.weekNo, {
                                amount: Number(event.target.value),
                              })
                            }
                            className="h-9 w-full rounded-lg border border-[#DCE6E0] bg-white px-2 text-sm font-semibold text-auth-text outline-none focus:border-brand-600 disabled:bg-[#F7FBF8] disabled:text-auth-muted"
                          />
                          <input
                            type="date"
                            value={row.paidOn}
                            disabled={locked}
                            onChange={(event) =>
                              updatePayment(row.weekNo, { paidOn: event.target.value })
                            }
                            className="h-9 w-full rounded-lg border border-[#DCE6E0] bg-white px-2 text-sm font-semibold text-auth-text outline-none focus:border-brand-600 disabled:bg-[#F7FBF8] disabled:text-auth-muted"
                          />
                          <button
                            type="button"
                            aria-label={`Clear week ${row.weekNo} payment`}
                            title="Clear payment date"
                            disabled={locked || (!row.paidOn && Number(row.amount) === 0)}
                            onClick={() =>
                              updatePayment(row.weekNo, {
                                paidOn: "",
                                amount: data?.weeklyDue ?? 0,
                              })
                            }
                            className="inline-flex h-9 w-9 items-center justify-center rounded-lg text-auth-muted hover:bg-red-50 hover:text-red-600 disabled:opacity-30"
                          >
                            <Eraser className="h-4 w-4" />
                          </button>
                          <label className="grid place-items-center">
                            <span className="sr-only">Lock week {row.weekNo}</span>
                            <input
                              type="checkbox"
                              checked={locked}
                              onChange={() => toggleLock(row.weekNo)}
                              className="h-4 w-4 rounded border-[#DCE6E0] text-brand-800"
                            />
                          </label>
                        </div>
                      );
                    })}
                  </div>
                </div>
              </div>

              {error ? (
                <p className="rounded-2xl bg-red-50 px-4 py-3 text-sm font-semibold text-red-700">
                  {error}
                </p>
              ) : null}
            </div>
          ) : null}
        </div>

        <div className="flex items-center justify-end gap-2 border-t border-[#EEF3EF] px-5 py-4 sm:px-6">
          <button
            type="button"
            disabled={pending}
            onClick={onClose}
            className="h-11 rounded-xl border border-[#DCE6E0] bg-white px-4 text-sm font-bold text-auth-text hover:bg-[#F7FBF8] disabled:opacity-50"
          >
            Cancel
          </button>
          <button
            type="button"
            disabled={pending || loading || !data}
            onClick={handleSave}
            className="inline-flex h-11 items-center justify-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-5 text-sm font-bold text-white shadow-sm disabled:opacity-50"
          >
            {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : null}
            Save changes
          </button>
        </div>
      </div>
    </div>
  );
}

function SummaryChip({ label, value }: { label: string; value: string }) {
  return (
    <div>
      <p className="text-[11px] font-semibold text-auth-muted">{label}</p>
      <p className="mt-1 text-sm font-extrabold text-auth-text">{value}</p>
    </div>
  );
}
