"use client";

import { useEffect, useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { Loader2, X } from "lucide-react";
import { saveBorrower } from "@/app/actions/borrowers";
import type { BorrowerRecord, CollectorOption } from "@/lib/lending/types";

const inputClass =
  "h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.12)] disabled:bg-[#F7FBF8] disabled:opacity-70";

type Props = {
  borrower: BorrowerRecord;
  collectors: CollectorOption[];
  linkedCollectorId: string | null;
  viewerIsCollector: boolean;
  onClose: () => void;
};

export function BorrowerEditModal({
  borrower,
  collectors,
  linkedCollectorId,
  viewerIsCollector,
  onClose,
}: Props) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [error, setError] = useState<string | null>(null);
  const lockedCollector = Boolean(linkedCollectorId) || viewerIsCollector;

  const [firstName, setFirstName] = useState(borrower.firstName);
  const [middleName, setMiddleName] = useState(borrower.middleName);
  const [lastName, setLastName] = useState(borrower.lastName);
  const [phone, setPhone] = useState(borrower.mobile === "—" ? "" : borrower.mobile);
  const [address, setAddress] = useState(borrower.address);
  const [area, setArea] = useState(borrower.area);
  const [collectorId, setCollectorId] = useState(
    linkedCollectorId ?? borrower.collectorId ?? collectors[0]?.id ?? "",
  );
  const [status, setStatus] = useState<"active" | "inactive">(
    borrower.status === "Inactive" ? "inactive" : "active",
  );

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

    startTransition(async () => {
      const result = await saveBorrower({
        borrowerId: borrower.id,
        firstName,
        middleName,
        lastName,
        phone,
        address,
        area,
        collectorId,
        status,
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
      aria-labelledby="borrower-edit-title"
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
              Edit borrower
            </p>
            <h2 id="borrower-edit-title" className="mt-1 truncate text-lg font-extrabold text-auth-text">
              {borrower.accountNo}
            </h2>
            <p className="mt-0.5 truncate text-sm text-auth-muted">{borrower.fullName}</p>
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

          <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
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
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Status
              </span>
              <select
                value={status}
                onChange={(event) =>
                  setStatus(event.target.value === "inactive" ? "inactive" : "active")
                }
                disabled={
                  viewerIsCollector &&
                  (borrower.status === "Pending" || borrower.status === "Rejected")
                }
                className={inputClass}
              >
                <option value="active">Active</option>
                <option value="inactive">Inactive</option>
              </select>
            </label>
          </div>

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
            disabled={pending || collectors.length === 0}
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
