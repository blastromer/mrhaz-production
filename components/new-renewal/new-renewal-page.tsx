"use client";

import { useMemo, useState, useTransition, type ReactNode } from "react";
import { useRouter } from "next/navigation";
import {
  CheckCircle2,
  ClipboardCheck,
  Loader2,
  RefreshCw,
  Search,
  UserPlus,
  Users,
  XCircle,
} from "lucide-react";
import {
  approveBorrower,
  createBorrower,
  markLoanForRenewal,
  rejectBorrower,
} from "@/app/actions/borrowers";
import type {
  LoanStatus,
  NewRenewalPageData,
  PendingBorrower,
  RenewalCandidate,
} from "@/lib/lending/types";

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

function initials(name: string) {
  return name
    .split(/\s+/)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");
}

type TabKey = "new" | "approvals" | "renewal";

export function NewRenewalPage({ data }: { data: NewRenewalPageData }) {
  const [tab, setTab] = useState<TabKey>(
    data.viewerCanApprove && data.pendingBorrowers.length > 0 ? "approvals" : "new",
  );

  return (
    <div className="space-y-4 sm:space-y-5">
      <section className="grid grid-cols-1 gap-3 sm:grid-cols-3 sm:gap-4">
        <StatCard
          label="Pending approval"
          value={String(data.pendingBorrowers.length)}
          icon={<ClipboardCheck className="h-5 w-5" />}
          accent="amber"
        />
        <StatCard
          label="Ready for renewal"
          value={String(data.renewalCandidates.length)}
          icon={<RefreshCw className="h-5 w-5" />}
          accent="green"
        />
        <StatCard
          label="Active collectors"
          value={String(data.collectors.length)}
          icon={<Users className="h-5 w-5" />}
          accent="teal"
        />
      </section>

      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="flex flex-col gap-3 border-b border-[#E4EEE8] p-4 sm:flex-row sm:items-center sm:justify-between sm:p-5">
          <div>
            <h2 className="text-base font-extrabold text-auth-text">New / Renewal</h2>
            <p className="text-sm text-auth-muted">
              Collectors submit new borrowers for admin approval. Renewal lists accounts with 2
              payments or fewer left.
            </p>
          </div>
          <div className="flex flex-wrap gap-2">
            <TabChip active={tab === "new"} label="New borrower" onClick={() => setTab("new")} />
            <TabChip
              active={tab === "approvals"}
              label={`Approvals (${data.pendingBorrowers.length})`}
              onClick={() => setTab("approvals")}
            />
            <TabChip
              active={tab === "renewal"}
              label={`For renewal (${data.renewalCandidates.length})`}
              onClick={() => setTab("renewal")}
            />
          </div>
        </div>

        {tab === "new" ? (
          <NewBorrowerForm
            collectors={data.collectors}
            linkedCollectorId={data.linkedCollectorId}
            viewerIsCollector={data.viewerIsCollector}
          />
        ) : null}
        {tab === "approvals" ? (
          <ApprovalsList
            pending={data.pendingBorrowers}
            canApprove={data.viewerCanApprove}
          />
        ) : null}
        {tab === "renewal" ? <RenewalList candidates={data.renewalCandidates} /> : null}
      </section>
    </div>
  );
}

function NewBorrowerForm({
  collectors,
  linkedCollectorId,
  viewerIsCollector,
}: {
  collectors: NewRenewalPageData["collectors"];
  linkedCollectorId: string | null;
  viewerIsCollector: boolean;
}) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [error, setError] = useState<string | null>(null);
  const [success, setSuccess] = useState<string | null>(null);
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

  function resetForm() {
    setFirstName("");
    setMiddleName("");
    setLastName("");
    setPhone("");
    setAddress("");
    setArea("");
    setCollectorId(linkedCollectorId ?? collectors[0]?.id ?? "");
  }

  function handleSubmit(event: React.FormEvent) {
    event.preventDefault();
    setError(null);
    setSuccess(null);
    startTransition(async () => {
      const result = await createBorrower({
        firstName,
        middleName,
        lastName,
        phone,
        address,
        area,
        collectorId,
      });
      if (result.error) {
        setError(result.error);
        return;
      }
      const accountPart = result.accountNo ? ` Account ${result.accountNo}.` : "";
      setSuccess(`${result.success ?? "Saved."}${accountPart}`);
      resetForm();
      router.refresh();
    });
  }

  return (
    <form onSubmit={handleSubmit} className="space-y-5 p-4 sm:p-5">
      <div className="flex items-start gap-3 rounded-2xl bg-[#F7FBF8] p-4 ring-1 ring-[#E4EEE8]">
        <div className="grid h-10 w-10 place-items-center rounded-2xl bg-[#E8F8EC] text-brand-800">
          <UserPlus className="h-5 w-5" />
        </div>
        <div>
          <p className="font-bold text-auth-text">Create borrower</p>
          <p className="mt-0.5 text-sm text-auth-muted">
            {viewerIsCollector
              ? "Your submission will stay pending until an admin approves the account."
              : "Admin-created accounts become active immediately. Collector submissions require approval."}
          </p>
        </div>
      </div>

      <div className="grid grid-cols-1 gap-3 sm:grid-cols-3">
        <Field label="First name" required>
          <input
            required
            value={firstName}
            onChange={(event) => setFirstName(event.target.value)}
            className={inputClass}
          />
        </Field>
        <Field label="Middle name">
          <input
            value={middleName}
            onChange={(event) => setMiddleName(event.target.value)}
            className={inputClass}
          />
        </Field>
        <Field label="Last name" required>
          <input
            required
            value={lastName}
            onChange={(event) => setLastName(event.target.value)}
            className={inputClass}
          />
        </Field>
      </div>

      <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
        <Field label="Mobile">
          <input
            value={phone}
            onChange={(event) => setPhone(event.target.value)}
            placeholder="09…"
            className={inputClass}
          />
        </Field>
        <Field label="Area">
          <input
            value={area}
            onChange={(event) => setArea(event.target.value)}
            className={inputClass}
          />
        </Field>
      </div>

      <Field label="Address">
        <input
          value={address}
          onChange={(event) => setAddress(event.target.value)}
          className={inputClass}
        />
      </Field>

      <Field label="Assigned collector" required>
        <select
          required
          disabled={lockedCollector || collectors.length === 0}
          value={collectorId}
          onChange={(event) => setCollectorId(event.target.value)}
          className={inputClass}
        >
          {collectors.length === 0 ? <option value="">No collectors available</option> : null}
          {collectors.map((collector) => (
            <option key={collector.id} value={collector.id}>
              {collector.fullName} ({collector.collectorNo})
            </option>
          ))}
        </select>
      </Field>

      {error ? (
        <p className="rounded-2xl bg-red-50 px-4 py-3 text-sm font-semibold text-red-700">
          {error}
        </p>
      ) : null}
      {success ? (
        <p className="rounded-2xl bg-[#E8F8EC] px-4 py-3 text-sm font-semibold text-brand-800">
          {success}
        </p>
      ) : null}

      <div className="flex justify-end gap-2">
        <button
          type="button"
          disabled={pending}
          onClick={resetForm}
          className="h-11 rounded-xl border border-[#DCE6E0] bg-white px-4 text-sm font-bold text-auth-text hover:bg-[#F7FBF8] disabled:opacity-50"
        >
          Clear
        </button>
        <button
          type="submit"
          disabled={pending || collectors.length === 0}
          className="inline-flex h-11 items-center justify-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-5 text-sm font-bold text-white shadow-sm disabled:opacity-50"
        >
          {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : <UserPlus className="h-4 w-4" />}
          {viewerIsCollector ? "Submit for approval" : "Create borrower"}
        </button>
      </div>
    </form>
  );
}

function ApprovalsList({
  pending,
  canApprove,
}: {
  pending: PendingBorrower[];
  canApprove: boolean;
}) {
  const router = useRouter();
  const [query, setQuery] = useState("");
  const [busyId, setBusyId] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [message, setMessage] = useState<string | null>(null);
  const [isPending, startTransition] = useTransition();

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return pending;
    return pending.filter(
      (row) =>
        row.fullName.toLowerCase().includes(q) ||
        row.accountNo.toLowerCase().includes(q) ||
        row.collectorName.toLowerCase().includes(q) ||
        row.mobile.replace(/\s+/g, "").includes(q.replace(/\s+/g, "")),
    );
  }, [pending, query]);

  function runAction(id: string, action: "approve" | "reject") {
    if (!canApprove) return;
    setError(null);
    setMessage(null);
    setBusyId(id);
    startTransition(async () => {
      const result =
        action === "approve" ? await approveBorrower(id) : await rejectBorrower(id);
      setBusyId(null);
      if (result.error) {
        setError(result.error);
        return;
      }
      setMessage(result.success ?? "Updated.");
      router.refresh();
    });
  }

  return (
    <div>
      <div className="flex flex-col gap-3 border-b border-[#E4EEE8] p-4 sm:flex-row sm:items-center sm:p-5">
        <label className="relative min-w-0 flex-1">
          <span className="sr-only">Search pending borrowers</span>
          <Search className="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-auth-muted" />
          <input
            type="search"
            value={query}
            onChange={(event) => setQuery(event.target.value)}
            placeholder="Search pending borrower, account, or collector..."
            className="h-11 w-full rounded-full border border-[#DCE6E0] bg-[#F7FBF8] pr-4 pl-10 text-sm text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.12)]"
          />
        </label>
      </div>

      {!canApprove ? (
        <p className="mx-4 mt-4 rounded-2xl bg-[#FFF7E6] px-4 py-3 text-sm font-semibold text-amber-800 sm:mx-5">
          Waiting for admin approval. You can track submissions here after creating a borrower.
        </p>
      ) : null}

      {error ? (
        <p className="mx-4 mt-4 rounded-2xl bg-red-50 px-4 py-3 text-sm font-semibold text-red-700 sm:mx-5">
          {error}
        </p>
      ) : null}
      {message ? (
        <p className="mx-4 mt-4 rounded-2xl bg-[#E8F8EC] px-4 py-3 text-sm font-semibold text-brand-800 sm:mx-5">
          {message}
        </p>
      ) : null}

      <div className="divide-y divide-[#EEF3EF] xl:hidden">
        {filtered.length === 0 ? (
          <p className="px-4 py-10 text-center text-sm text-auth-muted">
            No borrower accounts waiting for approval.
          </p>
        ) : (
          filtered.map((row) => (
            <article key={row.id} className="px-4 py-4">
              <div className="flex items-start gap-3">
                <Avatar name={row.fullName} color={row.avatarColor} />
                <div className="min-w-0 flex-1">
                  <p className="truncate font-bold text-auth-text">{row.fullName}</p>
                  <p className="mt-0.5 text-xs font-semibold text-auth-muted">
                    {row.accountNo} · {row.collectorName}
                  </p>
                  <p className="mt-2 text-sm text-auth-muted">{row.mobile}</p>
                  <p className="mt-1 text-sm text-auth-muted">{row.area}</p>
                  <p className="mt-1 text-xs text-auth-muted">Submitted {row.createdAt}</p>
                  {canApprove ? (
                    <div className="mt-3 flex gap-2">
                      <button
                        type="button"
                        disabled={isPending && busyId === row.id}
                        onClick={() => runAction(row.id, "approve")}
                        className="inline-flex h-10 flex-1 items-center justify-center gap-1.5 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] text-sm font-bold text-white disabled:opacity-50"
                      >
                        {isPending && busyId === row.id ? (
                          <Loader2 className="h-4 w-4 animate-spin" />
                        ) : (
                          <CheckCircle2 className="h-4 w-4" />
                        )}
                        Approve
                      </button>
                      <button
                        type="button"
                        disabled={isPending && busyId === row.id}
                        onClick={() => runAction(row.id, "reject")}
                        className="inline-flex h-10 flex-1 items-center justify-center gap-1.5 rounded-full border border-[#FECACA] bg-white text-sm font-bold text-red-600 hover:bg-red-50 disabled:opacity-50"
                      >
                        <XCircle className="h-4 w-4" />
                        Reject
                      </button>
                    </div>
                  ) : null}
                </div>
              </div>
            </article>
          ))
        )}
      </div>

      <div className="hidden overflow-x-auto xl:block">
        <table className="min-w-[980px] w-full text-left text-sm">
          <thead className="bg-[#F7FBF8] text-xs tracking-wide text-auth-muted uppercase">
            <tr>
              <th className="px-5 py-3.5 font-bold">Borrower</th>
              <th className="px-5 py-3.5 font-bold">Account</th>
              <th className="px-5 py-3.5 font-bold">Mobile</th>
              <th className="px-5 py-3.5 font-bold">Area</th>
              <th className="px-5 py-3.5 font-bold">Collector</th>
              <th className="px-5 py-3.5 font-bold">Submitted</th>
              <th className="px-5 py-3.5 font-bold">Action</th>
            </tr>
          </thead>
          <tbody>
            {filtered.length === 0 ? (
              <tr>
                <td colSpan={7} className="px-5 py-12 text-center text-auth-muted">
                  No borrower accounts waiting for approval.
                </td>
              </tr>
            ) : (
              filtered.map((row) => (
                <tr key={row.id} className="border-t border-[#EEF3EF] hover:bg-[#FBFDFC]">
                  <td className="px-5 py-3.5">
                    <div className="flex items-center gap-3">
                      <Avatar name={row.fullName} color={row.avatarColor} />
                      <p className="font-semibold text-auth-text">{row.fullName}</p>
                    </div>
                  </td>
                  <td className="px-5 py-3.5 font-semibold text-auth-text">{row.accountNo}</td>
                  <td className="px-5 py-3.5 text-auth-muted">{row.mobile}</td>
                  <td className="px-5 py-3.5 text-auth-muted">{row.area}</td>
                  <td className="px-5 py-3.5 text-auth-muted">{row.collectorName}</td>
                  <td className="px-5 py-3.5 whitespace-nowrap text-auth-muted">{row.createdAt}</td>
                  <td className="px-5 py-3.5">
                    {canApprove ? (
                      <div className="flex items-center gap-2">
                        <button
                          type="button"
                          disabled={isPending && busyId === row.id}
                          onClick={() => runAction(row.id, "approve")}
                          className="inline-flex h-9 items-center justify-center gap-1.5 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-3 text-xs font-bold text-white disabled:opacity-50"
                        >
                          {isPending && busyId === row.id ? (
                            <Loader2 className="h-3.5 w-3.5 animate-spin" />
                          ) : (
                            <CheckCircle2 className="h-3.5 w-3.5" />
                          )}
                          Approve
                        </button>
                        <button
                          type="button"
                          disabled={isPending && busyId === row.id}
                          onClick={() => runAction(row.id, "reject")}
                          className="inline-flex h-9 items-center justify-center gap-1.5 rounded-full border border-[#FECACA] bg-white px-3 text-xs font-bold text-red-600 hover:bg-red-50 disabled:opacity-50"
                        >
                          <XCircle className="h-3.5 w-3.5" />
                          Reject
                        </button>
                      </div>
                    ) : (
                      <span className="inline-flex rounded-full bg-[#FEF3C7] px-2.5 py-1 text-xs font-bold text-amber-800">
                        Pending
                      </span>
                    )}
                  </td>
                </tr>
              ))
            )}
          </tbody>
        </table>
      </div>

      <div className="border-t border-[#E4EEE8] px-4 py-4 text-sm text-auth-muted sm:px-5">
        Showing{" "}
        <span className="font-semibold text-auth-text">
          {filtered.length} of {pending.length}
        </span>{" "}
        pending accounts.
      </div>
    </div>
  );
}

function RenewalList({ candidates }: { candidates: RenewalCandidate[] }) {
  const router = useRouter();
  const [query, setQuery] = useState("");
  const [pendingId, setPendingId] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [pending, startTransition] = useTransition();

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return candidates;
    return candidates.filter(
      (row) =>
        row.borrowerName.toLowerCase().includes(q) ||
        row.accountNo.toLowerCase().includes(q) ||
        row.loanNo.toLowerCase().includes(q) ||
        row.collectorName.toLowerCase().includes(q),
    );
  }, [candidates, query]);

  function handleMark(loanId: string) {
    setError(null);
    setPendingId(loanId);
    startTransition(async () => {
      const result = await markLoanForRenewal(loanId);
      setPendingId(null);
      if (result.error) {
        setError(result.error);
        return;
      }
      router.refresh();
    });
  }

  return (
    <div>
      <div className="flex flex-col gap-3 border-b border-[#E4EEE8] p-4 sm:flex-row sm:items-center sm:p-5">
        <label className="relative min-w-0 flex-1">
          <span className="sr-only">Search renewal list</span>
          <Search className="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-auth-muted" />
          <input
            type="search"
            value={query}
            onChange={(event) => setQuery(event.target.value)}
            placeholder="Search borrower, account, loan, or collector..."
            className="h-11 w-full rounded-full border border-[#DCE6E0] bg-[#F7FBF8] pr-4 pl-10 text-sm text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.12)]"
          />
        </label>
      </div>

      {error ? (
        <p className="mx-4 mt-4 rounded-2xl bg-red-50 px-4 py-3 text-sm font-semibold text-red-700 sm:mx-5">
          {error}
        </p>
      ) : null}

      <div className="divide-y divide-[#EEF3EF] xl:hidden">
        {filtered.length === 0 ? (
          <p className="px-4 py-10 text-center text-sm text-auth-muted">
            No accounts with 2 payments or fewer remaining.
          </p>
        ) : (
          filtered.map((row) => (
            <article key={row.loanId} className="px-4 py-4">
              <div className="flex items-start gap-3">
                <Avatar name={row.borrowerName} color={row.avatarColor} />
                <div className="min-w-0 flex-1">
                  <div className="flex items-start justify-between gap-3">
                    <div className="min-w-0">
                      <p className="truncate font-bold text-auth-text">{row.borrowerName}</p>
                      <p className="mt-0.5 text-xs font-semibold text-auth-muted">
                        {row.loanNo} · {row.accountNo}
                      </p>
                    </div>
                    <StatusBadge status={row.status} />
                  </div>
                  <div className="mt-3 grid grid-cols-2 gap-2 text-sm">
                    <div>
                      <p className="text-xs text-auth-muted">Payments left</p>
                      <p className="font-bold text-auth-text">{row.weeksRemaining}</p>
                    </div>
                    <div>
                      <p className="text-xs text-auth-muted">Balance</p>
                      <p className="font-bold text-auth-text">{pesos.format(row.outstanding)}</p>
                    </div>
                    <div>
                      <p className="text-xs text-auth-muted">Collector</p>
                      <p className="font-semibold text-auth-text">{row.collectorName}</p>
                    </div>
                    <div>
                      <p className="text-xs text-auth-muted">Progress</p>
                      <p className="font-semibold text-auth-text">
                        {row.weeksPaid}/{row.termWeeks} weeks
                      </p>
                    </div>
                  </div>
                  {row.status !== "For Renewal" ? (
                    <button
                      type="button"
                      disabled={pending && pendingId === row.loanId}
                      onClick={() => handleMark(row.loanId)}
                      className="mt-3 inline-flex h-10 w-full items-center justify-center gap-2 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] text-sm font-bold text-white disabled:opacity-50"
                    >
                      {pending && pendingId === row.loanId ? (
                        <Loader2 className="h-4 w-4 animate-spin" />
                      ) : (
                        <RefreshCw className="h-4 w-4" />
                      )}
                      Mark for renewal
                    </button>
                  ) : (
                    <p className="mt-3 inline-flex items-center gap-1.5 text-sm font-bold text-brand-800">
                      <CheckCircle2 className="h-4 w-4" />
                      Already marked
                    </p>
                  )}
                </div>
              </div>
            </article>
          ))
        )}
      </div>

      <div className="hidden overflow-x-auto xl:block">
        <table className="min-w-[980px] w-full text-left text-sm">
          <thead className="bg-[#F7FBF8] text-xs tracking-wide text-auth-muted uppercase">
            <tr>
              <th className="px-5 py-3.5 font-bold">Borrower</th>
              <th className="px-5 py-3.5 font-bold">Loan</th>
              <th className="px-5 py-3.5 font-bold">Payments left</th>
              <th className="px-5 py-3.5 font-bold">Progress</th>
              <th className="px-5 py-3.5 font-bold">Balance</th>
              <th className="px-5 py-3.5 font-bold">Collector</th>
              <th className="px-5 py-3.5 font-bold">Status</th>
              <th className="px-5 py-3.5 font-bold">Action</th>
            </tr>
          </thead>
          <tbody>
            {filtered.length === 0 ? (
              <tr>
                <td colSpan={8} className="px-5 py-12 text-center text-auth-muted">
                  No accounts with 2 payments or fewer remaining.
                </td>
              </tr>
            ) : (
              filtered.map((row) => (
                <tr key={row.loanId} className="border-t border-[#EEF3EF] hover:bg-[#FBFDFC]">
                  <td className="px-5 py-3.5">
                    <div className="flex items-center gap-3">
                      <Avatar name={row.borrowerName} color={row.avatarColor} />
                      <div className="min-w-0">
                        <p className="font-semibold text-auth-text">{row.borrowerName}</p>
                        <p className="text-xs text-auth-muted">{row.accountNo}</p>
                      </div>
                    </div>
                  </td>
                  <td className="px-5 py-3.5 font-semibold text-auth-text">{row.loanNo}</td>
                  <td className="px-5 py-3.5">
                    <span className="inline-flex rounded-full bg-[#FEF3C7] px-2.5 py-1 text-xs font-bold text-amber-800">
                      {row.weeksRemaining} left
                    </span>
                  </td>
                  <td className="px-5 py-3.5 text-auth-muted">
                    {row.weeksPaid}/{row.termWeeks} weeks
                  </td>
                  <td className="px-5 py-3.5 font-bold text-auth-text">
                    {pesos.format(row.outstanding)}
                  </td>
                  <td className="px-5 py-3.5 text-auth-muted">{row.collectorName}</td>
                  <td className="px-5 py-3.5">
                    <StatusBadge status={row.status} />
                  </td>
                  <td className="px-5 py-3.5">
                    {row.status === "For Renewal" ? (
                      <span className="inline-flex items-center gap-1 text-xs font-bold text-brand-800">
                        <CheckCircle2 className="h-3.5 w-3.5" />
                        Marked
                      </span>
                    ) : (
                      <button
                        type="button"
                        disabled={pending && pendingId === row.loanId}
                        onClick={() => handleMark(row.loanId)}
                        className="inline-flex h-9 items-center justify-center gap-1.5 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-3 text-xs font-bold text-white disabled:opacity-50"
                      >
                        {pending && pendingId === row.loanId ? (
                          <Loader2 className="h-3.5 w-3.5 animate-spin" />
                        ) : (
                          <RefreshCw className="h-3.5 w-3.5" />
                        )}
                        Mark renewal
                      </button>
                    )}
                  </td>
                </tr>
              ))
            )}
          </tbody>
        </table>
      </div>

      <div className="border-t border-[#E4EEE8] px-4 py-4 text-sm text-auth-muted sm:px-5">
        Showing{" "}
        <span className="font-semibold text-auth-text">
          {filtered.length} of {candidates.length}
        </span>{" "}
        renewal candidates.
      </div>
    </div>
  );
}

const inputClass =
  "h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none focus:border-brand-600 disabled:bg-[#F7FBF8] disabled:text-auth-muted";

function Field({
  label,
  required,
  children,
}: {
  label: string;
  required?: boolean;
  children: ReactNode;
}) {
  return (
    <label className="block">
      <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
        {label}
        {required ? " *" : ""}
      </span>
      {children}
    </label>
  );
}

function TabChip({
  active,
  label,
  onClick,
}: {
  active: boolean;
  label: string;
  onClick: () => void;
}) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={`shrink-0 rounded-full px-4 py-2 text-sm font-bold transition ${
        active
          ? "bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] text-white shadow-sm"
          : "bg-[#F3F7F4] text-auth-muted hover:text-auth-text"
      }`}
    >
      {label}
    </button>
  );
}

function Avatar({ name, color }: { name: string; color: string }) {
  return (
    <span
      className="grid h-9 w-9 shrink-0 place-items-center rounded-full text-xs font-bold text-white"
      style={{ backgroundColor: color }}
    >
      {initials(name)}
    </span>
  );
}

function StatusBadge({ status }: { status: LoanStatus }) {
  const styles: Record<LoanStatus, string> = {
    Active: "bg-[#E8F8EC] text-brand-800",
    Completed: "bg-[#E0F2FE] text-sky-700",
    Overdue: "bg-[#FEE2E2] text-red-600",
    "For Renewal": "bg-[#F3E8FF] text-violet-700",
  };

  return (
    <span
      className={`inline-flex items-center rounded-full px-2.5 py-1 text-xs font-bold ${styles[status]}`}
    >
      {status}
    </span>
  );
}

function StatCard({
  label,
  value,
  icon,
  accent,
}: {
  label: string;
  value: string;
  icon: ReactNode;
  accent: "green" | "teal" | "amber";
}) {
  const accents = {
    green: { icon: "bg-[#E8F8EC] text-[#0A7A3B]", wash: "from-[#E8F8EC]/80" },
    teal: { icon: "bg-[#E6F7F4] text-[#0F766E]", wash: "from-[#E6F7F4]/70" },
    amber: { icon: "bg-[#FEF3C7] text-[#B45309]", wash: "from-[#FEF3C7]/80" },
  }[accent];

  return (
    <div className="relative overflow-hidden rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
      <div
        className={`pointer-events-none absolute inset-x-0 bottom-0 h-16 bg-gradient-to-t ${accents.wash} to-transparent`}
      />
      <div className="relative flex items-start justify-between gap-3">
        <div className="min-w-0">
          <p className="text-sm font-semibold text-auth-muted">{label}</p>
          <p className="mt-2 text-3xl font-extrabold tracking-tight text-auth-text">{value}</p>
        </div>
        <div className={`grid h-11 w-11 shrink-0 place-items-center rounded-2xl ${accents.icon}`}>
          {icon}
        </div>
      </div>
    </div>
  );
}
