"use client";

import { useEffect, useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { KeyRound, Loader2, X } from "lucide-react";
import { saveCollector } from "@/app/actions/collectors";
import {
  COLLECTION_DAYS,
  type CollectionDay,
  type CollectorRecord,
} from "@/lib/lending/types";

type Props = {
  collector: CollectorRecord;
  canSetLogin?: boolean;
  onClose: () => void;
};

export function CollectorEditModal({
  collector,
  canSetLogin = false,
  onClose,
}: Props) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [error, setError] = useState<string | null>(null);
  const [fullName, setFullName] = useState(collector.fullName);
  const [mobile, setMobile] = useState(collector.mobile === "—" ? "" : collector.mobile);
  const [email, setEmail] = useState(collector.email === "—" ? "" : collector.email);
  const [area, setArea] = useState(collector.area === "—" ? "" : collector.area);
  const [collectionDay, setCollectionDay] = useState<CollectionDay | "">(
    collector.collectionDay ?? "",
  );
  const [isActive, setIsActive] = useState(collector.status === "Active");
  const [updateLogin, setUpdateLogin] = useState(false);
  const [loginEmail, setLoginEmail] = useState(
    collector.email !== "—" ? collector.email : "",
  );
  const [loginPassword, setLoginPassword] = useState("");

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
    startTransition(async () => {
      const result = await saveCollector({
        collectorId: collector.id,
        fullName,
        mobile,
        email,
        area,
        collectionDay,
        isActive,
        loginEmail: canSetLogin && updateLogin ? loginEmail : undefined,
        loginPassword: canSetLogin && updateLogin ? loginPassword : undefined,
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
      aria-labelledby="collector-edit-title"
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
              Edit collector
            </p>
            <h2
              id="collector-edit-title"
              className="mt-1 truncate text-lg font-extrabold text-auth-text"
            >
              {collector.collectorNo}
            </h2>
            <p className="mt-0.5 truncate text-sm text-auth-muted">{collector.fullName}</p>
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
          <label className="block">
            <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
              Full name
            </span>
            <input
              type="text"
              value={fullName}
              onChange={(event) => setFullName(event.target.value)}
              className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
            />
          </label>

          <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Mobile
              </span>
              <input
                type="text"
                value={mobile}
                onChange={(event) => setMobile(event.target.value)}
                placeholder="09…"
                className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600"
              />
            </label>
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Email
              </span>
              <input
                type="email"
                value={email}
                onChange={(event) => setEmail(event.target.value)}
                className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              />
            </label>
          </div>

          <label className="block">
            <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
              Area / route
            </span>
            <input
              type="text"
              value={area}
              onChange={(event) => setArea(event.target.value)}
              className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
            />
          </label>

          <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Day set for collection
              </span>
              <select
                value={collectionDay}
                onChange={(event) =>
                  setCollectionDay(event.target.value as CollectionDay | "")
                }
                className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              >
                <option value="">Not set</option>
                {COLLECTION_DAYS.map((day) => (
                  <option key={day} value={day}>
                    {day}
                  </option>
                ))}
              </select>
            </label>
            <label className="block">
              <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                Status
              </span>
              <select
                value={isActive ? "active" : "inactive"}
                onChange={(event) => setIsActive(event.target.value === "active")}
                className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
              >
                <option value="active">Active</option>
                <option value="inactive">Inactive</option>
              </select>
            </label>
          </div>

          {canSetLogin ? (
            <div className="space-y-3 rounded-2xl bg-[#F7FBF8] p-4 ring-1 ring-[#E4EEE8]">
              <div className="flex items-start gap-3">
                <span className="grid h-9 w-9 shrink-0 place-items-center rounded-xl bg-[#E8F8EC] text-brand-800">
                  <KeyRound className="h-4 w-4" />
                </span>
                <div className="min-w-0 flex-1">
                  <p className="text-sm font-extrabold text-auth-text">Login credentials</p>
                  <p className="mt-0.5 text-xs text-auth-muted">
                    Super Admin only. Optional — turn on only when you want to set or reset this
                    collector&apos;s sign-in email and password.
                  </p>
                  <p className="mt-2 text-xs font-bold text-auth-muted">
                    {collector.hasLogin ? "Login linked" : "No login linked yet"}
                  </p>
                </div>
              </div>

              <label className="flex cursor-pointer items-start gap-3 rounded-xl border border-[#DCE6E0] bg-white px-3 py-3">
                <input
                  type="checkbox"
                  checked={updateLogin}
                  onChange={(event) => {
                    const checked = event.target.checked;
                    setUpdateLogin(checked);
                    if (!checked) setLoginPassword("");
                  }}
                  className="mt-0.5 h-4 w-4 rounded border-[#DCE6E0] text-brand-800 focus:ring-brand-600"
                />
                <span className="min-w-0">
                  <span className="block text-sm font-bold text-auth-text">
                    {collector.hasLogin
                      ? "Update login email & password"
                      : "Set temporary login credentials"}
                  </span>
                  <span className="mt-0.5 block text-xs text-auth-muted">
                    Leave unchecked to save collector details without changing login.
                  </span>
                </span>
              </label>

              {updateLogin ? (
                <>
                  <label className="block">
                    <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                      Temporary login email
                    </span>
                    <input
                      type="email"
                      value={loginEmail}
                      onChange={(event) => setLoginEmail(event.target.value)}
                      placeholder="collector@mrhaz.local"
                      autoComplete="off"
                      className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600"
                    />
                  </label>

                  <label className="block">
                    <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
                      Temporary password
                    </span>
                    <input
                      type="text"
                      value={loginPassword}
                      onChange={(event) => setLoginPassword(event.target.value)}
                      placeholder="At least 8 characters"
                      autoComplete="new-password"
                      className="h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600"
                    />
                  </label>
                </>
              ) : null}
            </div>
          ) : null}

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
            disabled={pending}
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
