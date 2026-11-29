"use client";

import { useEffect, useState } from "react";
import { Loader2, Pencil, X } from "lucide-react";
import { getLoanEditData } from "@/app/actions/loans";
import { formatDisplayDate, type LoanEditData } from "@/lib/lending/types";

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

const STATUS_LABEL: Record<LoanEditData["status"], string> = {
  active: "Active",
  completed: "Completed",
  overdue: "Overdue",
  for_renewal: "For Renewal",
  cancelled: "Cancelled",
};

type Props = {
  loanId: string;
  onClose: () => void;
  onEdit: () => void;
};

export function LoanPaymentsViewModal({ loanId, onClose, onEdit }: Props) {
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [data, setData] = useState<LoanEditData | null>(null);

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
      setData(result.data);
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
      if (event.key === "Escape") onClose();
    };
    window.addEventListener("keydown", onKeyDown);
    return () => {
      document.body.style.overflow = previous;
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [onClose]);

  const datedCount = data?.payments.filter((row) => row.paidOn).length ?? 0;

  return (
    <div
      className="fixed inset-0 z-50 flex items-end justify-center bg-black/40 p-4 sm:items-center"
      role="dialog"
      aria-modal="true"
      aria-labelledby="loan-payments-view-title"
      onClick={onClose}
    >
      <div
        className="flex max-h-[92vh] w-full max-w-2xl flex-col overflow-hidden rounded-[28px] bg-white shadow-xl ring-1 ring-[#E4EEE8]"
        onClick={(event) => event.stopPropagation()}
      >
        <div className="flex items-start justify-between gap-4 border-b border-[#EEF3EF] px-5 py-4 sm:px-6">
          <div className="min-w-0">
            <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">
              Account payments
            </p>
            <h2
              id="loan-payments-view-title"
              className="mt-1 truncate text-lg font-extrabold text-auth-text"
            >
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
            onClick={onClose}
            className="inline-flex h-9 w-9 shrink-0 items-center justify-center rounded-xl text-auth-muted hover:bg-[#F3F7F4] hover:text-auth-text"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        <div className="flex-1 overflow-y-auto px-5 py-5 sm:px-6">
          {loading ? (
            <div className="flex items-center justify-center gap-2 py-16 text-auth-muted">
              <Loader2 className="h-5 w-5 animate-spin" />
              Loading payments…
            </div>
          ) : error ? (
            <p className="rounded-2xl bg-red-50 px-4 py-3 text-sm font-semibold text-red-700">
              {error}
            </p>
          ) : data ? (
            <div className="space-y-5">
              <div className="grid grid-cols-2 gap-3 rounded-2xl bg-[#F7FBF8] p-4 ring-1 ring-[#E4EEE8] sm:grid-cols-4">
                <Chip label="Principal" value={pesos.format(data.principal)} />
                <Chip label="Balance" value={pesos.format(data.outstanding)} />
                <Chip label="Status" value={STATUS_LABEL[data.status]} />
                <Chip label="Weeks paid" value={`${datedCount}/${data.termWeeks}`} />
              </div>

              <div>
                <h3 className="text-sm font-extrabold text-auth-text">Payment schedule</h3>
                <p className="mt-0.5 text-xs text-auth-muted">
                  Release {formatDisplayDate(data.releaseDate || null)} · Weekly due{" "}
                  {pesos.format(data.weeklyDue)}
                </p>

                <div className="mt-3 overflow-hidden rounded-2xl ring-1 ring-[#E4EEE8]">
                  <div className="grid grid-cols-[4rem_1fr_1fr] gap-2 bg-[#F7FBF8] px-3 py-2 text-[11px] font-bold tracking-wide text-auth-muted uppercase">
                    <span>Week</span>
                    <span>Amount</span>
                    <span>Date paid</span>
                  </div>
                  <div className="max-h-[42vh] divide-y divide-[#EEF3EF] overflow-y-auto">
                    {data.payments.map((row) => (
                      <div
                        key={row.weekNo}
                        className="grid grid-cols-[4rem_1fr_1fr] items-center gap-2 px-3 py-2.5 text-sm"
                      >
                        <span className="font-bold text-auth-text">{row.weekNo}</span>
                        <span className="font-semibold text-auth-text">
                          {pesos.format(row.amount)}
                        </span>
                        <span
                          className={
                            row.paidOn ? "font-semibold text-auth-text" : "text-auth-muted"
                          }
                        >
                          {row.paidOn ? formatDisplayDate(row.paidOn) : "Not paid"}
                        </span>
                      </div>
                    ))}
                  </div>
                </div>
              </div>
            </div>
          ) : null}
        </div>

        <div className="flex items-center justify-end gap-2 border-t border-[#EEF3EF] px-5 py-4 sm:px-6">
          <button
            type="button"
            onClick={onClose}
            className="h-11 rounded-xl border border-[#DCE6E0] bg-white px-4 text-sm font-bold text-auth-text hover:bg-[#F7FBF8]"
          >
            Close
          </button>
          <button
            type="button"
            disabled={!data}
            onClick={onEdit}
            className="inline-flex h-11 items-center justify-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-5 text-sm font-bold text-white shadow-sm disabled:opacity-50"
          >
            <Pencil className="h-4 w-4" />
            Edit payments
          </button>
        </div>
      </div>
    </div>
  );
}

function Chip({ label, value }: { label: string; value: string }) {
  return (
    <div>
      <p className="text-[11px] font-semibold text-auth-muted">{label}</p>
      <p className="mt-1 text-sm font-extrabold text-auth-text">{value}</p>
    </div>
  );
}
