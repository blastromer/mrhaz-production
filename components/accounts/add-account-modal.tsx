"use client";

import { useEffect, useMemo, useRef, useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { Loader2, Search, X } from "lucide-react";
import { createLoanAccount } from "@/app/actions/loans";
import {
  PROCESSING_FEE,
  interestFromIncome,
  netCashRelease,
} from "@/lib/lending/fees";
import type { BorrowerAccountGroup } from "@/lib/lending/types";

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

/** One account unit = ₱5,000 principal / ₱550 weekly (Jenny schedule). */
const UNIT_PRINCIPAL = 5000;
const UNIT_WEEKLY_DUE = 550;
const ACCOUNT_UNIT_OPTIONS = [1, 2, 3] as const;

function todayIso() {
  const now = new Date();
  const year = now.getFullYear();
  const month = String(now.getMonth() + 1).padStart(2, "0");
  const day = String(now.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
}

type Props = {
  groups: BorrowerAccountGroup[];
  initialBorrowerId?: string | null;
  onClose: () => void;
};

function borrowerLabel(group: BorrowerAccountGroup) {
  return `${group.fullName} (${group.accountNo})${
    group.accountCount > 0 ? ` · ${group.accountCount} cycle(s)` : " · new"
  }`;
}

export function AddAccountModal({ groups, initialBorrowerId = null, onClose }: Props) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [error, setError] = useState<string | null>(null);
  const initial =
    groups.find((g) => g.id === initialBorrowerId) ??
    groups.find((g) => g.accountCount < 5) ??
    groups[0] ??
    null;
  const [borrowerId, setBorrowerId] = useState(initial?.id ?? "");
  const [borrowerQuery, setBorrowerQuery] = useState(initial ? borrowerLabel(initial) : "");
  const [pickerOpen, setPickerOpen] = useState(false);
  const [accountUnits, setAccountUnits] = useState(1);
  const [principal, setPrincipal] = useState(UNIT_PRINCIPAL);
  const [weeklyDue, setWeeklyDue] = useState(UNIT_WEEKLY_DUE);
  const [termWeeks, setTermWeeks] = useState(12);
  const [termMonths, setTermMonths] = useState(3);
  const [releaseDate, setReleaseDate] = useState(todayIso());
  const [notes, setNotes] = useState("");
  const pickerRef = useRef<HTMLDivElement>(null);

  function applyAccountUnits(count: number) {
    setAccountUnits(count);
    setPrincipal(count * UNIT_PRINCIPAL);
    setWeeklyDue(count * UNIT_WEEKLY_DUE);
  }

  const selected = useMemo(
    () => groups.find((group) => group.id === borrowerId) ?? null,
    [groups, borrowerId],
  );

  const filteredBorrowers = useMemo(() => {
    const q = borrowerQuery.trim().toLowerCase();
    if (!q || (selected && borrowerQuery === borrowerLabel(selected))) {
      return groups.slice(0, 40);
    }
    return groups
      .filter((group) => {
        return (
          group.fullName.toLowerCase().includes(q) ||
          group.accountNo.toLowerCase().includes(q) ||
          (group.collectorName?.toLowerCase().includes(q) ?? false) ||
          group.mobile.replace(/\s+/g, "").includes(q.replace(/\s+/g, ""))
        );
      })
      .slice(0, 40);
  }, [borrowerQuery, groups, selected]);

  const nextCycle = (selected?.accountCount ?? 0) + 1;
  const totalPayable = Math.round(weeklyDue * termWeeks * 100) / 100;
  const incomeAmount = Math.round((totalPayable - principal) * 100) / 100;
  const processingFee = Math.min(PROCESSING_FEE, incomeAmount);
  const interestAmount = interestFromIncome(incomeAmount, processingFee);
  const cashRelease = netCashRelease(principal, processingFee);

  useEffect(() => {
    const previous = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape" && !pending) {
        if (pickerOpen) setPickerOpen(false);
        else onClose();
      }
    };
    const onPointerDown = (event: MouseEvent) => {
      if (!pickerRef.current?.contains(event.target as Node)) setPickerOpen(false);
    };
    window.addEventListener("keydown", onKeyDown);
    window.addEventListener("mousedown", onPointerDown);
    return () => {
      document.body.style.overflow = previous;
      window.removeEventListener("keydown", onKeyDown);
      window.removeEventListener("mousedown", onPointerDown);
    };
  }, [onClose, pending, pickerOpen]);

  function selectBorrower(group: BorrowerAccountGroup) {
    setBorrowerId(group.id);
    setBorrowerQuery(borrowerLabel(group));
    setPickerOpen(false);
    setError(null);
  }

  function handleSave() {
    setError(null);
    if (!borrowerId) {
      setError("Please select a borrower.");
      return;
    }
    if (nextCycle > 5) {
      setError("This borrower already has the maximum of 5 loan cycles.");
      return;
    }

    startTransition(async () => {
      const result = await createLoanAccount({
        borrowerId,
        principal,
        weeklyDue,
        termWeeks,
        termMonths,
        releaseDate,
        incomeAmount,
        notes,
      });
      if (result.error) {
        setError(result.error);
        return;
      }
      router.refresh();
      onClose();
    });
  }

  return (
    <div
      className="fixed inset-0 z-50 flex items-end justify-center bg-black/40 p-4 sm:items-center"
      role="dialog"
      aria-modal="true"
      aria-labelledby="add-account-title"
      onClick={() => {
        if (!pending) onClose();
      }}
    >
      <div
        className="flex max-h-[92vh] w-full max-w-lg flex-col overflow-hidden rounded-[28px] bg-white shadow-xl ring-1 ring-[#E4EEE8]"
        onClick={(event) => event.stopPropagation()}
      >
        <div className="flex items-start justify-between gap-4 border-b border-[#EEF3EF] px-5 py-4 sm:px-6">
          <div className="min-w-0">
            <p className="text-xs font-bold tracking-wide text-auth-muted uppercase">
              Add account
            </p>
            <h2 id="add-account-title" className="mt-1 text-lg font-extrabold text-auth-text">
              New loan cycle
            </h2>
            <p className="mt-0.5 text-sm text-auth-muted">
              Release a new or renewal account for a borrower.
            </p>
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

        <div className="flex-1 space-y-4 overflow-y-auto px-5 py-5 sm:px-6">
          <div ref={pickerRef} className="relative">
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Borrower *
              </span>
              <span className="relative block">
                <Search className="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-auth-muted" />
                <input
                  type="search"
                  value={borrowerQuery}
                  onFocus={() => setPickerOpen(true)}
                  onChange={(event) => {
                    setBorrowerQuery(event.target.value);
                    setPickerOpen(true);
                    if (selected && event.target.value !== borrowerLabel(selected)) {
                      setBorrowerId("");
                    }
                  }}
                  placeholder="Type name, account no., or collector..."
                  className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white pr-3 pl-10 text-sm font-semibold text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.12)]"
                  autoComplete="off"
                />
              </span>
            </label>

            {pickerOpen ? (
              <div className="absolute z-20 mt-2 max-h-56 w-full overflow-y-auto rounded-2xl border border-[#E4EEE8] bg-white py-1 shadow-lg">
                {filteredBorrowers.length === 0 ? (
                  <p className="px-4 py-3 text-sm text-auth-muted">No borrowers match your search.</p>
                ) : (
                  filteredBorrowers.map((group) => (
                    <button
                      key={group.id}
                      type="button"
                      onClick={() => selectBorrower(group)}
                      className={`flex w-full flex-col items-start px-4 py-2.5 text-left hover:bg-[#F7FBF8] ${
                        group.id === borrowerId ? "bg-[#E8F8EC]" : ""
                      }`}
                    >
                      <span className="text-sm font-bold text-auth-text">{group.fullName}</span>
                      <span className="text-xs text-auth-muted">
                        {group.accountNo}
                        {group.accountCount > 0
                          ? ` · ${group.accountCount} cycle(s)`
                          : " · new"}
                        {group.collectorName ? ` · ${group.collectorName}` : ""}
                      </span>
                    </button>
                  ))
                )}
              </div>
            ) : null}
          </div>

          {selected ? (
            <div className="rounded-2xl bg-[#F7FBF8] px-4 py-3 text-sm ring-1 ring-[#E4EEE8]">
              <p className="font-bold text-auth-text">
                Next cycle: {nextCycle > 5 ? "Max reached" : `Cycle ${nextCycle}`}
                {nextCycle === 1 ? " (new account)" : nextCycle <= 5 ? " (renewal)" : ""}
              </p>
              <p className="mt-1 text-auth-muted">
                Collector: {selected.collectorName ?? "—"}
              </p>
            </div>
          ) : null}

          <div className="flex flex-wrap gap-2" role="group" aria-label="Number of accounts">
            {ACCOUNT_UNIT_OPTIONS.map((count) => {
              const selectedUnits = accountUnits === count;
              return (
                <button
                  key={count}
                  type="button"
                  onClick={() => applyAccountUnits(count)}
                  className={`h-10 rounded-xl px-3.5 text-sm font-bold transition-colors ${
                    selectedUnits
                      ? "bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] text-white shadow-sm"
                      : "border border-[#DCE6E0] bg-white text-auth-text hover:bg-[#F7FBF8]"
                  }`}
                >
                  {count} {count === 1 ? "account" : "accounts"}
                </button>
              );
            })}
          </div>

          <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Principal *
              </span>
              <input
                type="number"
                min={1}
                step="0.01"
                value={principal}
                onChange={(event) => setPrincipal(Number(event.target.value))}
                className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              />
            </label>
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Weekly due *
              </span>
              <input
                type="number"
                min={1}
                step="0.01"
                value={weeklyDue}
                onChange={(event) => setWeeklyDue(Number(event.target.value))}
                className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              />
            </label>
          </div>

          <div className="grid grid-cols-1 gap-3 sm:grid-cols-3">
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Term weeks
              </span>
              <input
                type="number"
                min={1}
                max={52}
                value={termWeeks}
                onChange={(event) => setTermWeeks(Number(event.target.value))}
                className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              />
            </label>
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Term months
              </span>
              <input
                type="number"
                min={1}
                max={24}
                value={termMonths}
                onChange={(event) => setTermMonths(Number(event.target.value))}
                className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              />
            </label>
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
          </div>

          <div className="grid grid-cols-2 gap-3 rounded-2xl bg-[#F7FBF8] p-4 ring-1 ring-[#E4EEE8]">
            <div>
              <p className="text-xs font-semibold text-auth-muted">Total payable</p>
              <p className="mt-1 font-extrabold text-auth-text">{pesos.format(totalPayable)}</p>
            </div>
            <div>
              <p className="text-xs font-semibold text-auth-muted">Total income</p>
              <p className="mt-1 font-extrabold text-auth-text">{pesos.format(incomeAmount)}</p>
            </div>
            <div>
              <p className="text-xs font-semibold text-auth-muted">Processing fee</p>
              <p className="mt-1 font-extrabold text-auth-text">{pesos.format(processingFee)}</p>
            </div>
            <div>
              <p className="text-xs font-semibold text-auth-muted">Interest</p>
              <p className="mt-1 font-extrabold text-auth-text">{pesos.format(interestAmount)}</p>
            </div>
            <div className="col-span-2 border-t border-[#E4EEE8] pt-3">
              <p className="text-xs font-semibold text-auth-muted">
                Net cash release (principal − ₱{PROCESSING_FEE} fee)
              </p>
              <p className="mt-1 font-extrabold text-brand-800">{pesos.format(cashRelease)}</p>
            </div>
          </div>

          <label className="block">
            <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
              Notes
            </span>
            <input
              type="text"
              value={notes}
              onChange={(event) => setNotes(event.target.value)}
              placeholder="Optional"
              className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600"
            />
          </label>

          {error ? (
            <p className="rounded-2xl bg-red-50 px-4 py-3 text-sm font-semibold text-red-700">
              {error}
            </p>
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
            disabled={pending || !borrowerId || nextCycle > 5}
            onClick={handleSave}
            className="inline-flex h-11 items-center justify-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-5 text-sm font-bold text-white shadow-sm disabled:opacity-50"
          >
            {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : null}
            Create account
          </button>
        </div>
      </div>
    </div>
  );
}
