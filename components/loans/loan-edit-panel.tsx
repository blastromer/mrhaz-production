"use client";

import { useEffect, useState, useTransition } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { ArrowLeft, Eraser, Loader2, Lock, LockOpen, X } from "lucide-react";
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

function snapToFriday(value: string) {
  const date = parseIsoDate(value);
  if (!date) return "";
  const day = date.getDay();
  const delta = day <= 5 ? 5 - day : 5 + (7 - day);
  date.setDate(date.getDate() + delta);
  return toIsoDate(date);
}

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
  variant?: "modal" | "page";
  backHref?: string;
  onClose?: () => void;
  onSaved?: () => void;
};

export function LoanEditPanel({
  loanId,
  variant = "modal",
  backHref,
  onClose,
  onSaved,
}: Props) {
  const router = useRouter();
  const isPage = variant === "page";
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
    if (isPage) return;
    const previous = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape" && !pending) onClose?.();
    };
    window.addEventListener("keydown", onKeyDown);
    return () => {
      document.body.style.overflow = previous;
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [isPage, onClose, pending]);

  function updatePayment(weekNo: number, patch: Partial<LoanPaymentEditRow>) {
    if (lockedWeeks.has(weekNo) && ("paidOn" in patch || "amount" in patch)) {
      return;
    }
    setPayments((rows) => {
      if (typeof patch.paidOn === "string" && patch.paidOn) {
        const anchorDate = patch.paidOn;
        return rows.map((row) => {
          if (row.weekNo === weekNo) {
            return { ...row, ...patch };
          }
          if (lockedWeeks.has(row.weekNo)) {
            return row;
          }
          const cascaded = addDaysIso(anchorDate, (row.weekNo - weekNo) * 7);
          return cascaded ? { ...row, paidOn: cascaded } : row;
        });
      }

      return rows.map((row) => (row.weekNo === weekNo ? { ...row, ...patch } : row));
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

  function toggleLockAll(locked: boolean) {
    if (!locked) {
      setLockedWeeks(new Set());
      return;
    }
    setLockedWeeks(new Set(payments.map((row) => row.weekNo)));
  }

  const allLocked =
    payments.length > 0 && payments.every((row) => lockedWeeks.has(row.weekNo));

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

  function handleCancel() {
    if (onClose) {
      onClose();
      return;
    }
    if (backHref) {
      router.push(backHref);
      return;
    }
    router.back();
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
      if (onSaved) {
        onSaved();
        return;
      }
      if (onClose) {
        onClose();
        return;
      }
      if (backHref) {
        router.push(backHref);
      }
    });
  }

  const paidCount = payments.filter((row) => row.paidOn).length;
  const paidTotal = payments
    .filter((row) => row.paidOn)
    .reduce((sum, row) => sum + Number(row.amount || 0), 0);
  const projectedBalance = Math.max(0, (data?.totalPayable ?? 0) - paidTotal);

  const body = (
    <>
      <div
        className={`flex items-start justify-between gap-3 border-b border-[#EEF3EF] px-4 py-3 sm:gap-4 sm:px-6 sm:py-4 ${
          isPage ? "rounded-t-[22px] sm:rounded-t-[28px]" : ""
        }`}
      >
        <div className="min-w-0">
          {isPage && backHref ? (
            <Link
              href={backHref}
              className="mb-3 inline-flex h-9 items-center gap-2 rounded-lg text-sm font-bold text-auth-muted hover:text-auth-text"
            >
              <ArrowLeft className="h-4 w-4" />
              Back
            </Link>
          ) : null}
          <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">Edit loan</p>
          <h2 className="mt-1 truncate text-lg font-extrabold text-auth-text sm:text-xl">
            {data?.loanNo ?? "Loading…"}
          </h2>
          {data ? (
            <p className="mt-0.5 truncate text-sm text-auth-muted">
              {data.borrowerName} · {data.accountNo}
            </p>
          ) : null}
        </div>
        {!isPage ? (
          <button
            type="button"
            aria-label="Close"
            disabled={pending}
            onClick={handleCancel}
            className="inline-flex h-11 w-11 shrink-0 items-center justify-center rounded-xl text-auth-muted hover:bg-[#F3F7F4] hover:text-auth-text disabled:opacity-50"
          >
            <X className="h-5 w-5" />
          </button>
        ) : null}
      </div>

      <div className="flex-1 overflow-y-auto overscroll-contain px-4 py-4 sm:px-6 sm:py-5">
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
                  className="h-12 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-base font-semibold text-auth-text outline-none focus:border-brand-600 sm:h-11 sm:text-sm"
                />
              </label>
              <label className="block">
                <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                  Status
                </span>
                <select
                  value={status}
                  onChange={(event) => setStatus(event.target.value as LoanDbStatus)}
                  className="h-12 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-base font-semibold text-auth-text outline-none focus:border-brand-600 sm:h-11 sm:text-sm"
                >
                  {STATUS_OPTIONS.map((option) => (
                    <option key={option.value} value={option.value}>
                      {option.label}
                    </option>
                  ))}
                </select>
              </label>
            </div>

            <div className="grid grid-cols-2 gap-3 rounded-2xl bg-[#F7FBF8] p-3.5 ring-1 ring-[#E4EEE8] sm:grid-cols-4 sm:p-4">
              <SummaryChip label="Principal" value={pesos.format(data.principal)} />
              <SummaryChip label="Weekly due" value={pesos.format(data.weeklyDue)} />
              <SummaryChip label="Weeks dated" value={`${paidCount}/${data.termWeeks}`} />
              <SummaryChip label="Balance after save" value={pesos.format(projectedBalance)} />
            </div>

            <div>
              <div className="mb-3 flex flex-col gap-3 sm:flex-row sm:items-end sm:justify-between">
                <div>
                  <h3 className="text-sm font-extrabold text-auth-text">Payment dates</h3>
                  <p className="mt-0.5 text-xs text-auth-muted">
                    Changing a date updates other weeks weekly. Locked weeks stay fixed.
                  </p>
                </div>
                <button
                  type="button"
                  onClick={fillFridaySuggestions}
                  className="h-11 rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-bold text-brand-800 hover:bg-[#F3F7F4] sm:px-4"
                >
                  Suggest Fridays
                </button>
              </div>

              <div className="space-y-3 sm:hidden">
                <div className="flex items-center justify-between gap-3 rounded-2xl border border-[#E4EEE8] bg-[#F7FBF8] px-3.5 py-3">
                  <p className="text-sm font-extrabold text-auth-text">All weeks</p>
                  <div className="flex items-center gap-2">
                    <button
                      type="button"
                      aria-label="Clear all dates"
                      title="Clear all dates"
                      onClick={clearAllDates}
                      className="inline-flex h-10 w-10 items-center justify-center rounded-xl text-auth-muted hover:bg-red-50 hover:text-red-600"
                    >
                      <Eraser className="h-4 w-4" />
                    </button>
                    <LockToggle
                      checked={allLocked}
                      label="Lock all weeks"
                      onChange={toggleLockAll}
                    />
                  </div>
                </div>
                {payments.map((row) => {
                  const locked = lockedWeeks.has(row.weekNo);
                  return (
                    <div
                      key={row.weekNo}
                      className={`rounded-2xl border p-3.5 ${
                        locked
                          ? "border-[#DCE6E0] bg-[#F7FBF8]"
                          : "border-[#E4EEE8] bg-white"
                      }`}
                    >
                      <div className="mb-3 flex items-center justify-between gap-3">
                        <p className="text-sm font-extrabold text-auth-text">Week {row.weekNo}</p>
                        <LockToggle
                          checked={locked}
                          label={`Lock week ${row.weekNo}`}
                          onChange={() => toggleLock(row.weekNo)}
                        />
                      </div>
                      <div className="space-y-3">
                        <label className="block">
                          <span className="mb-1 block text-[11px] font-bold tracking-wide text-auth-muted uppercase">
                            Amount
                          </span>
                          <input
                            type="number"
                            inputMode="decimal"
                            min={0}
                            step="0.01"
                            value={row.amount}
                            disabled={locked}
                            onChange={(event) =>
                              updatePayment(row.weekNo, {
                                amount: Number(event.target.value),
                              })
                            }
                            className="h-12 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-base font-semibold text-auth-text outline-none focus:border-brand-600 disabled:bg-[#EEF3EF] disabled:text-auth-muted"
                          />
                        </label>
                        <label className="block">
                          <span className="mb-1 block text-[11px] font-bold tracking-wide text-auth-muted uppercase">
                            Date paid
                          </span>
                          <input
                            type="date"
                            value={row.paidOn}
                            disabled={locked}
                            onChange={(event) =>
                              updatePayment(row.weekNo, { paidOn: event.target.value })
                            }
                            className="h-12 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-base font-semibold text-auth-text outline-none focus:border-brand-600 disabled:bg-[#EEF3EF] disabled:text-auth-muted"
                          />
                        </label>
                        <button
                          type="button"
                          disabled={locked || (!row.paidOn && Number(row.amount) === 0)}
                          onClick={() =>
                            updatePayment(row.weekNo, {
                              paidOn: "",
                              amount: data.weeklyDue,
                            })
                          }
                          className="inline-flex h-11 w-full items-center justify-center gap-2 rounded-xl border border-[#DCE6E0] bg-white text-sm font-bold text-auth-muted hover:border-[#FECACA] hover:bg-red-50 hover:text-red-600 disabled:opacity-30"
                        >
                          <Eraser className="h-4 w-4" />
                          Clear week
                        </button>
                      </div>
                    </div>
                  );
                })}
              </div>

              <div className="hidden overflow-hidden rounded-2xl ring-1 ring-[#E4EEE8] sm:block">
                <div className={`${isPage ? "max-h-[55vh]" : "max-h-[40vh]"} overflow-y-auto overscroll-contain`}>
                  <div className="sticky top-0 z-10 grid grid-cols-[3rem_minmax(5rem,1fr)_minmax(8rem,1.2fr)_2.5rem_3rem] items-center gap-2 bg-[#F7FBF8] px-3 py-2 text-[11px] font-bold tracking-wide text-auth-muted uppercase">
                    <span>Week</span>
                    <span>Amount</span>
                    <span>Date paid</span>
                    <div className="flex items-center justify-center">
                      <button
                        type="button"
                        aria-label="Clear all dates"
                        title="Clear all dates"
                        onClick={clearAllDates}
                        className="inline-flex h-9 w-9 items-center justify-center rounded-lg text-auth-muted hover:bg-red-50 hover:text-red-600"
                      >
                        <Eraser className="h-4 w-4" />
                      </button>
                    </div>
                    <div className="flex items-center justify-center">
                      <LockToggle
                        checked={allLocked}
                        label="Lock all weeks"
                        onChange={toggleLockAll}
                      />
                    </div>
                  </div>
                  <div className="divide-y divide-[#EEF3EF]">
                    {payments.map((row) => {
                      const locked = lockedWeeks.has(row.weekNo);
                      return (
                        <div
                          key={row.weekNo}
                          className="grid grid-cols-[3rem_minmax(5rem,1fr)_minmax(8rem,1.2fr)_2.5rem_3rem] items-center gap-2 px-3 py-2"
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
                            className="h-10 w-full min-w-0 rounded-lg border border-[#DCE6E0] bg-white px-2 text-sm font-semibold text-auth-text outline-none focus:border-brand-600 disabled:bg-[#F7FBF8] disabled:text-auth-muted"
                          />
                          <input
                            type="date"
                            value={row.paidOn}
                            disabled={locked}
                            onChange={(event) =>
                              updatePayment(row.weekNo, { paidOn: event.target.value })
                            }
                            className="h-10 w-full min-w-0 rounded-lg border border-[#DCE6E0] bg-white px-2 text-sm font-semibold text-auth-text outline-none focus:border-brand-600 disabled:bg-[#F7FBF8] disabled:text-auth-muted"
                          />
                          <div className="flex items-center justify-center">
                            <button
                              type="button"
                              aria-label={`Clear week ${row.weekNo} payment`}
                              title="Clear payment date"
                              disabled={locked || (!row.paidOn && Number(row.amount) === 0)}
                              onClick={() =>
                                updatePayment(row.weekNo, {
                                  paidOn: "",
                                  amount: data.weeklyDue,
                                })
                              }
                              className="inline-flex h-9 w-9 items-center justify-center rounded-lg text-auth-muted hover:bg-red-50 hover:text-red-600 disabled:opacity-30"
                            >
                              <Eraser className="h-4 w-4" />
                            </button>
                          </div>
                          <div className="flex items-center justify-center">
                            <LockToggle
                              checked={locked}
                              label={`Lock week ${row.weekNo}`}
                              onChange={() => toggleLock(row.weekNo)}
                            />
                          </div>
                        </div>
                      );
                    })}
                  </div>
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

      <div className="grid grid-cols-2 gap-2 border-t border-[#EEF3EF] px-4 py-3 pb-[max(0.75rem,env(safe-area-inset-bottom))] sm:flex sm:items-center sm:justify-end sm:gap-2 sm:px-6 sm:py-4">
        <button
          type="button"
          disabled={pending}
          onClick={handleCancel}
          className="h-12 rounded-xl border border-[#DCE6E0] bg-white px-4 text-sm font-bold text-auth-text hover:bg-[#F7FBF8] disabled:opacity-50 sm:h-11"
        >
          Cancel
        </button>
        <button
          type="button"
          disabled={pending || loading || !data}
          onClick={handleSave}
          className="inline-flex h-12 items-center justify-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-5 text-sm font-bold text-white shadow-sm disabled:opacity-50 sm:h-11"
        >
          {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : null}
          Save changes
        </button>
      </div>
    </>
  );

  if (isPage) {
    return (
      <div className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="flex min-h-[70vh] flex-col">{body}</div>
      </div>
    );
  }

  return (
    <div
      className="fixed inset-0 z-50 flex items-end justify-center bg-black/40 sm:items-center sm:p-4"
      role="dialog"
      aria-modal="true"
      aria-labelledby="loan-edit-title"
      onClick={() => {
        if (!pending) onClose?.();
      }}
    >
      <div
        className="flex h-[96dvh] w-full max-w-2xl flex-col overflow-hidden rounded-t-[24px] bg-white shadow-xl ring-1 ring-[#E4EEE8] sm:h-auto sm:max-h-[92vh] sm:rounded-[28px]"
        onClick={(event) => event.stopPropagation()}
      >
        {body}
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

function LockToggle({
  checked,
  label,
  onChange,
}: {
  checked: boolean;
  label: string;
  onChange: (checked: boolean) => void;
}) {
  return (
    <button
      type="button"
      role="switch"
      aria-checked={checked}
      aria-label={label}
      onClick={() => onChange(!checked)}
      className={`relative inline-flex h-7 w-12 shrink-0 items-center rounded-full transition-colors ${
        checked ? "bg-brand-800" : "bg-[#D5DED8]"
      }`}
    >
      <span
        className={`inline-flex h-5 w-5 items-center justify-center rounded-full bg-white shadow transition-transform ${
          checked ? "translate-x-6 text-brand-800" : "translate-x-1 text-auth-muted"
        }`}
      >
        {checked ? (
          <Lock className="h-3 w-3" strokeWidth={2.5} />
        ) : (
          <LockOpen className="h-3 w-3" strokeWidth={2.5} />
        )}
      </span>
    </button>
  );
}
