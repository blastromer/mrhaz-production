"use client";

import { useEffect } from "react";
import { Pencil, X } from "lucide-react";
import type { BorrowerRecord } from "@/lib/lending/types";

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

type Props = {
  borrower: BorrowerRecord;
  onClose: () => void;
  onEdit: () => void;
};

function display(value: string) {
  return value.trim() ? value : "—";
}

export function BorrowerViewModal({ borrower, onClose, onEdit }: Props) {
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

  return (
    <div
      className="fixed inset-0 z-50 flex items-end justify-center bg-black/40 p-4 sm:items-center"
      role="dialog"
      aria-modal="true"
      aria-labelledby="borrower-view-title"
      onClick={onClose}
    >
      <div
        className="flex max-h-[92vh] w-full max-w-lg flex-col overflow-hidden rounded-[28px] bg-white shadow-xl ring-1 ring-[#E4EEE8]"
        onClick={(event) => event.stopPropagation()}
      >
        <div className="flex items-start justify-between gap-4 border-b border-[#EEF3EF] px-5 py-4 sm:px-6">
          <div className="min-w-0">
            <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">
              Borrower profile
            </p>
            <h2 id="borrower-view-title" className="mt-1 text-lg font-extrabold text-auth-text">
              {borrower.fullName}
            </h2>
            <p className="mt-0.5 text-sm text-auth-muted">{borrower.accountNo}</p>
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

        <div className="flex-1 space-y-4 overflow-y-auto px-5 py-5 sm:px-6">
          <div className="grid grid-cols-2 gap-3 rounded-2xl bg-[#F7FBF8] p-4 ring-1 ring-[#E4EEE8]">
            <div>
              <p className="text-xs font-semibold text-auth-muted">Loan status</p>
              <p className="mt-1 font-extrabold text-auth-text">{borrower.loanStatus}</p>
            </div>
            <div>
              <p className="text-xs font-semibold text-auth-muted">Outstanding</p>
              <p className="mt-1 font-extrabold text-auth-text">
                {pesos.format(borrower.outstanding)}
              </p>
            </div>
            <div>
              <p className="text-xs font-semibold text-auth-muted">Status</p>
              <p className="mt-1 font-extrabold text-auth-text">{borrower.status}</p>
            </div>
            <div>
              <p className="text-xs font-semibold text-auth-muted">Collector</p>
              <p className="mt-1 font-extrabold text-auth-text">
                {borrower.collectorName ?? "—"}
              </p>
            </div>
          </div>

          <dl className="space-y-3 text-sm">
            <Row label="Mobile" value={display(borrower.mobile === "—" ? "" : borrower.mobile)} />
            <Row label="Area" value={display(borrower.area)} />
            <Row label="Address" value={display(borrower.address)} />
            {borrower.forRenewal ? (
              <Row label="Renewal" value="Marked for renewal" />
            ) : null}
          </dl>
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
            onClick={onEdit}
            className="inline-flex h-11 items-center justify-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-5 text-sm font-bold text-white shadow-sm"
          >
            <Pencil className="h-4 w-4" />
            Edit
          </button>
        </div>
      </div>
    </div>
  );
}

function Row({ label, value }: { label: string; value: string }) {
  return (
    <div className="flex items-start justify-between gap-4 border-b border-[#EEF3EF] pb-3 last:border-0 last:pb-0">
      <dt className="text-xs font-bold tracking-wide text-auth-muted uppercase">{label}</dt>
      <dd className="text-right font-semibold text-auth-text">{value}</dd>
    </div>
  );
}
