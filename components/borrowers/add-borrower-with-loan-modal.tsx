"use client";

import { useEffect, useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { Loader2, X } from "lucide-react";
import { createBorrower } from "@/app/actions/borrowers";
import { createLoanAccount } from "@/app/actions/loans";
import {
  PROCESSING_FEE,
  interestFromIncome,
  netCashRelease,
} from "@/lib/lending/fees";
import type { CollectorOption } from "@/lib/lending/types";

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

const UNIT_PRINCIPAL = 5000;
const UNIT_WEEKLY_DUE = 550;
const ACCOUNT_UNIT_OPTIONS = [1, 2, 3] as const;

const inputClass =
  "h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.12)] disabled:bg-[#F7FBF8] disabled:opacity-70";

function todayIso() {
  const now = new Date();
  const year = now.getFullYear();
  const month = String(now.getMonth() + 1).padStart(2, "0");
  const day = String(now.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
}

type Props = {
  collectors: CollectorOption[];
  linkedCollectorId: string | null;
  viewerIsCollector: boolean;
  canCreateLoan: boolean;
  onClose: () => void;
};

export function AddBorrowerWithLoanModal({
  collectors,
  linkedCollectorId,
  viewerIsCollector,
  canCreateLoan,
  onClose,
}: Props) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [error, setError] = useState<string | null>(null);
  const lockedCollector = Boolean(linkedCollectorId) || viewerIsCollector;
  const [firstName, setFirstName] = useState("");
  const [middleName, setMiddleName] = useState("");
  const [lastName, setLastName] = useState("");
  const [phone, setPhone] = useState("");
  const [address, setAddress] = useState("");
  const [area, setArea] = useState("");
  const [collectorId, setCollectorId] = useState(
    linkedCollectorId ?? collectors[0]?.id ?? "",
  );
  const [accountUnits, setAccountUnits] = useState(1);
  const [principal, setPrincipal] = useState(UNIT_PRINCIPAL);
  const [weeklyDue, setWeeklyDue] = useState(UNIT_WEEKLY_DUE);
  const [termWeeks, setTermWeeks] = useState(12);
  const [termMonths, setTermMonths] = useState(3);
  const [releaseDate, setReleaseDate] = useState(todayIso());
  const [notes, setNotes] = useState("");

  const totalPayable = Math.round(weeklyDue * termWeeks * 100) / 100;
  const incomeAmount = Math.round((totalPayable - principal) * 100) / 100;
  const processingFee = Math.min(PROCESSING_FEE, incomeAmount);
  const interestAmount = interestFromIncome(incomeAmount, processingFee);
  const cashRelease = netCashRelease(principal, processingFee);

  function applyAccountUnits(count: number) {
    setAccountUnits(count);
    setPrincipal(count * UNIT_PRINCIPAL);
    setWeeklyDue(count * UNIT_WEEKLY_DUE);
  }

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

  function handleSave() {
    setError(null);
    if (!firstName.trim() || !lastName.trim()) {
      setError("First name and last name are required.");
      return;
    }
    if (!collectorId) {
      setError("Please assign a collector.");
      return;
    }
    if (!canCreateLoan) {
      setError("Only an admin can release a loan with a new borrower.");
      return;
    }

    startTransition(async () => {
      const borrowerResult = await createBorrower({
        firstName,
        middleName,
        lastName,
        phone,
        address,
        area,
        collectorId,
      });
      if (borrowerResult.error) {
        setError(borrowerResult.error);
        return;
      }
      if (borrowerResult.pendingApproval || !borrowerResult.borrowerId) {
        setError(
          "Borrower was saved for approval. An admin must approve before a loan can be released.",
        );
        router.refresh();
        return;
      }

      const loanResult = await createLoanAccount({
        borrowerId: borrowerResult.borrowerId,
        principal,
        weeklyDue,
        termWeeks,
        termMonths,
        releaseDate,
        incomeAmount,
        notes: notes || "New account release",
      });
      if (loanResult.error) {
        setError(
          `Borrower ${borrowerResult.accountNo ?? ""} was created, but the loan failed: ${loanResult.error}`,
        );
        router.refresh();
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
      aria-labelledby="add-borrower-loan-title"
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
              Add borrower
            </p>
            <h2
              id="add-borrower-loan-title"
              className="mt-1 text-lg font-extrabold text-auth-text"
            >
              Borrower with new loan
            </h2>
            <p className="mt-0.5 text-sm text-auth-muted">
              Create the profile and release the first loan cycle together.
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
          <div className="grid grid-cols-1 gap-3 sm:grid-cols-3">
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                First name *
              </span>
              <input
                value={firstName}
                onChange={(event) => setFirstName(event.target.value)}
                className={inputClass}
              />
            </label>
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Middle name
              </span>
              <input
                value={middleName}
                onChange={(event) => setMiddleName(event.target.value)}
                className={inputClass}
              />
            </label>
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Last name *
              </span>
              <input
                value={lastName}
                onChange={(event) => setLastName(event.target.value)}
                className={inputClass}
              />
            </label>
          </div>

          <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Mobile
              </span>
              <input
                value={phone}
                onChange={(event) => setPhone(event.target.value)}
                placeholder="09…"
                className={inputClass}
              />
            </label>
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Area
              </span>
              <input
                value={area}
                onChange={(event) => setArea(event.target.value)}
                className={inputClass}
              />
            </label>
          </div>

          <label className="block">
            <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
              Address
            </span>
            <input
              value={address}
              onChange={(event) => setAddress(event.target.value)}
              className={inputClass}
            />
          </label>

          <label className="block">
            <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
              Assigned collector *
            </span>
            <select
              disabled={lockedCollector || collectors.length === 0}
              value={collectorId}
              onChange={(event) => setCollectorId(event.target.value)}
              className={inputClass}
            >
              {collectors.length === 0 ? (
                <option value="">No collectors available</option>
              ) : null}
              {collectors.map((collector) => (
                <option key={collector.id} value={collector.id}>
                  {collector.fullName} ({collector.collectorNo})
                </option>
              ))}
            </select>
          </label>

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
                className={inputClass}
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
                className={inputClass}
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
                className={inputClass}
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
                className={inputClass}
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
                className={inputClass}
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
              className={inputClass}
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
            disabled={pending || collectors.length === 0 || !canCreateLoan}
            onClick={handleSave}
            className="inline-flex h-11 items-center justify-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-5 text-sm font-bold text-white shadow-sm disabled:opacity-50"
          >
            {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : null}
            Create borrower & loan
          </button>
        </div>
      </div>
    </div>
  );
}
