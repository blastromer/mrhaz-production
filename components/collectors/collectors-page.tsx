"use client";

import { useEffect, useMemo, useRef, useState, useTransition, type ReactNode } from "react";
import {
  Eye,
  Loader2,
  LogIn,
  MapPin,
  MoreHorizontal,
  Pencil,
  Plus,
  RefreshCw,
  Search,
  UserCheck,
  Users,
  Wallet,
} from "lucide-react";
import { loginAsCollector } from "@/app/actions/collectors";
import { CollectorCreateModal } from "@/components/collectors/collector-create-modal";
import { CollectorEditModal } from "@/components/collectors/collector-edit-modal";
import { CollectorViewModal } from "@/components/collectors/collector-view-modal";
import type { CollectorRecord, CollectorStatus } from "@/lib/lending/types";

const pesos = new Intl.NumberFormat("en-PH", {
  style: "currency",
  currency: "PHP",
  minimumFractionDigits: 2,
});

function collectorInitials(name: string) {
  return name
    .split(/\s+/)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");
}

function summarizeCollectors(collectors: CollectorRecord[]) {
  return {
    total: collectors.length,
    active: collectors.filter((c) => c.status === "Active").length,
    assignedAccounts: collectors.reduce((sum, c) => sum + c.assignedAccounts, 0),
    totalCollected: collectors.reduce((sum, c) => sum + c.totalCollected, 0),
  };
}

export function CollectorsPage({
  collectors,
  canSetLogin = false,
  canLoginAs = false,
}: {
  collectors: CollectorRecord[];
  canSetLogin?: boolean;
  canLoginAs?: boolean;
}) {
  const summary = useMemo(() => summarizeCollectors(collectors), [collectors]);
  const [query, setQuery] = useState("");
  const [statusFilter, setStatusFilter] = useState<"all" | CollectorStatus>("all");
  const [viewingCollector, setViewingCollector] = useState<CollectorRecord | null>(null);
  const [editingCollector, setEditingCollector] = useState<CollectorRecord | null>(null);
  const [creating, setCreating] = useState(false);

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    return collectors.filter((collector) => {
      if (statusFilter !== "all" && collector.status !== statusFilter) return false;
      if (!q) return true;
      return (
        collector.fullName.toLowerCase().includes(q) ||
        collector.mobile.replace(/\s+/g, "").includes(q.replace(/\s+/g, "")) ||
        collector.collectorNo.toLowerCase().includes(q) ||
        collector.area.toLowerCase().includes(q) ||
        collector.email.toLowerCase().includes(q) ||
        (collector.collectionDay?.toLowerCase().includes(q) ?? false)
      );
    });
  }, [collectors, query, statusFilter]);

  function resetFilters() {
    setQuery("");
    setStatusFilter("all");
  }

  return (
    <div className="space-y-4 sm:space-y-5">
      <section className="grid grid-cols-1 gap-3 sm:grid-cols-2 xl:grid-cols-4 sm:gap-4">
        <StatCard
          label="Total Collectors"
          value={String(summary.total)}
          icon={<Users className="h-5 w-5" />}
          accent="teal"
        />
        <StatCard
          label="Active"
          value={String(summary.active)}
          icon={<UserCheck className="h-5 w-5" />}
          accent="green"
        />
        <StatCard
          label="Assigned Accounts"
          value={String(summary.assignedAccounts)}
          icon={<MapPin className="h-5 w-5" />}
          accent="purple"
        />
        <StatCard
          label="Total Collected"
          value={pesos.format(summary.totalCollected)}
          icon={<Wallet className="h-5 w-5" />}
          accent="amber"
        />
      </section>

      <section className="overflow-hidden rounded-[22px] bg-white shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="flex flex-col gap-3 border-b border-[#E4EEE8] p-4 sm:flex-row sm:items-center sm:justify-between sm:p-5">
          <div>
            <h2 className="text-base font-extrabold text-auth-text">Collector Roster</h2>
            <p className="text-sm text-auth-muted">Manage field collectors and assigned routes.</p>
          </div>
          <button
            type="button"
            onClick={() => setCreating(true)}
            className="inline-flex h-11 items-center justify-center gap-2 rounded-full bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 text-sm font-bold text-white shadow-[0_10px_20px_-12px_rgba(8,122,58,0.8)]"
          >
            <Plus className="h-4 w-4" />
            Add Collector
          </button>
        </div>

        <div className="flex flex-col gap-3 border-b border-[#E4EEE8] p-4 sm:flex-row sm:flex-wrap sm:items-center sm:p-5">
          <label className="relative min-w-0 flex-1">
            <span className="sr-only">Search collectors</span>
            <Search className="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-auth-muted" />
            <input
              type="search"
              value={query}
              onChange={(event) => setQuery(event.target.value)}
              placeholder="Search name, mobile, area, or collector no..."
              className="h-11 w-full rounded-full border border-[#DCE6E0] bg-[#F7FBF8] pr-4 pl-10 text-sm text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.12)]"
            />
          </label>

          <select
            value={statusFilter}
            onChange={(event) => setStatusFilter(event.target.value as "all" | CollectorStatus)}
            className="h-11 min-w-[10rem] rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-semibold text-auth-text outline-none focus:border-brand-600"
          >
            <option value="all">All Status</option>
            <option value="Active">Active</option>
            <option value="On Leave">On Leave</option>
            <option value="Inactive">Inactive</option>
          </select>

          <button
            type="button"
            onClick={resetFilters}
            className="inline-flex h-11 items-center justify-center gap-2 rounded-full border border-[#DCE6E0] bg-white px-4 text-sm font-bold text-auth-text hover:bg-[#F7FBF8]"
          >
            <RefreshCw className="h-4 w-4" />
            Reset
          </button>
        </div>

        <div className="divide-y divide-[#EEF3EF] xl:hidden">
          {filtered.length === 0 ? (
            <p className="px-4 py-10 text-center text-sm text-auth-muted">
              No collectors match your filters.
            </p>
          ) : (
            filtered.map((row) => (
              <MobileCollectorCard
                key={row.id}
                collector={row}
                canLoginAs={canLoginAs}
                onView={() => setViewingCollector(row)}
                onEdit={() => setEditingCollector(row)}
              />
            ))
          )}
        </div>

        <div className="hidden overflow-x-auto xl:block">
          <table className="min-w-[1080px] w-full text-left text-sm">
            <thead className="bg-[#F7FBF8] text-xs tracking-wide text-auth-muted uppercase">
              <tr>
                <th className="px-5 py-3.5 font-bold">Collector No.</th>
                <th className="px-5 py-3.5 font-bold">Name</th>
                <th className="px-5 py-3.5 font-bold">Mobile</th>
                <th className="px-5 py-3.5 font-bold">Area / Route</th>
                <th className="px-5 py-3.5 font-bold">Assigned</th>
                <th className="px-5 py-3.5 font-bold">Active Loans</th>
                <th className="px-5 py-3.5 font-bold">Day set for collection</th>
                <th className="px-5 py-3.5 font-bold">Total Collected</th>
                <th className="px-5 py-3.5 font-bold">Status</th>
                <th className="px-5 py-3.5 font-bold">Actions</th>
              </tr>
            </thead>
            <tbody>
              {filtered.length === 0 ? (
                <tr>
                  <td colSpan={10} className="px-5 py-12 text-center text-auth-muted">
                    No collectors match your filters.
                  </td>
                </tr>
              ) : (
                filtered.map((row) => (
                  <tr key={row.id} className="border-t border-[#EEF3EF] hover:bg-[#FBFDFC]">
                    <td className="px-5 py-3.5 font-semibold text-auth-text">{row.collectorNo}</td>
                    <td className="px-5 py-3.5">
                      <div className="flex items-center gap-3">
                        <Avatar name={row.fullName} color={row.avatarColor} />
                        <div className="min-w-0">
                          <p className="font-semibold text-auth-text">{row.fullName}</p>
                          <p className="text-xs text-auth-muted">{row.email}</p>
                        </div>
                      </div>
                    </td>
                    <td className="px-5 py-3.5 whitespace-nowrap text-auth-muted">{row.mobile}</td>
                    <td className="px-5 py-3.5 text-auth-muted">{row.area}</td>
                    <td className="px-5 py-3.5 font-bold text-auth-text">{row.assignedAccounts}</td>
                    <td className="px-5 py-3.5 font-bold text-auth-text">{row.activeLoans}</td>
                    <td className="px-5 py-3.5">
                      <CollectionDayBadge day={row.collectionDay} />
                    </td>
                    <td className="px-5 py-3.5 font-bold text-auth-text">
                      {pesos.format(row.totalCollected)}
                    </td>
                    <td className="px-5 py-3.5">
                      <StatusDot status={row.status} />
                    </td>
                    <td className="px-5 py-3.5">
                      <RowActions
                        collectorId={row.id}
                        hasLogin={row.hasLogin}
                        canLoginAs={canLoginAs}
                        onView={() => setViewingCollector(row)}
                        onEdit={() => setEditingCollector(row)}
                      />
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>

        <div className="border-t border-[#E4EEE8] px-4 py-4 sm:px-5">
          <p className="text-sm text-auth-muted">
            Showing{" "}
            <span className="font-semibold text-auth-text">
              {filtered.length} of {collectors.length}
            </span>{" "}
            collectors.
          </p>
        </div>
      </section>

      {creating ? <CollectorCreateModal onClose={() => setCreating(false)} /> : null}

      {viewingCollector && !editingCollector ? (
        <CollectorViewModal
          collector={viewingCollector}
          onClose={() => setViewingCollector(null)}
          onEdit={() => {
            setEditingCollector(viewingCollector);
            setViewingCollector(null);
          }}
        />
      ) : null}

      {editingCollector ? (
        <CollectorEditModal
          collector={editingCollector}
          canSetLogin={canSetLogin}
          onClose={() => setEditingCollector(null)}
        />
      ) : null}
    </div>
  );
}

function CollectionDayBadge({ day }: { day: CollectorRecord["collectionDay"] }) {
  if (!day) {
    return <span className="text-auth-muted">—</span>;
  }

  return (
    <span className="inline-flex rounded-full bg-[#E8F8EC] px-2.5 py-1 text-xs font-bold text-brand-800">
      {day}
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
  accent: "teal" | "green" | "purple" | "amber";
}) {
  const accents = {
    teal: { icon: "bg-[#E6F7F4] text-[#0F766E]", wash: "from-[#E6F7F4]/70" },
    green: { icon: "bg-[#E8F8EC] text-[#0A7A3B]", wash: "from-[#E8F8EC]/80" },
    purple: { icon: "bg-[#F3E8FF] text-[#7C3AED]", wash: "from-[#F3E8FF]/80" },
    amber: { icon: "bg-[#FFF7E6] text-[#D97706]", wash: "from-[#FFF7E6]/80" },
  }[accent];

  return (
    <div className="relative overflow-hidden rounded-[22px] bg-white p-4 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-5">
      <div
        className={`pointer-events-none absolute inset-x-0 bottom-0 h-16 bg-gradient-to-t ${accents.wash} to-transparent`}
      />
      <div className="relative flex items-start justify-between gap-3">
        <div className="min-w-0">
          <p className="text-sm font-semibold text-auth-muted">{label}</p>
          <p className="mt-2 text-2xl font-extrabold tracking-tight break-words text-auth-text sm:text-3xl">
            {value}
          </p>
        </div>
        <div className={`grid h-11 w-11 shrink-0 place-items-center rounded-2xl ${accents.icon}`}>
          {icon}
        </div>
      </div>
    </div>
  );
}

function Avatar({ name, color }: { name: string; color: string }) {
  return (
    <span
      className="grid h-9 w-9 shrink-0 place-items-center rounded-full text-xs font-bold text-white"
      style={{ backgroundColor: color }}
    >
      {collectorInitials(name)}
    </span>
  );
}

function StatusDot({ status }: { status: CollectorStatus }) {
  const color =
    status === "Active"
      ? "bg-brand-600"
      : status === "On Leave"
        ? "bg-amber-500"
        : "bg-orange-500";

  return (
    <span className="inline-flex items-center gap-2 text-sm font-semibold text-auth-text">
      <span className={`h-2.5 w-2.5 rounded-full ${color}`} />
      {status}
    </span>
  );
}

function RowActions({
  collectorId,
  hasLogin,
  canLoginAs,
  onView,
  onEdit,
}: {
  collectorId: string;
  hasLogin: boolean;
  canLoginAs: boolean;
  onView: () => void;
  onEdit: () => void;
}) {
  const [open, setOpen] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [pending, startTransition] = useTransition();
  const menuRef = useRef<HTMLDivElement>(null);
  const showLoginAs = canLoginAs && hasLogin;

  useEffect(() => {
    if (!open) return;
    const onPointerDown = (event: MouseEvent) => {
      if (!menuRef.current?.contains(event.target as Node)) setOpen(false);
    };
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape") setOpen(false);
    };
    window.addEventListener("mousedown", onPointerDown);
    window.addEventListener("keydown", onKeyDown);
    return () => {
      window.removeEventListener("mousedown", onPointerDown);
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [open]);

  return (
    <div className="relative" ref={menuRef}>
      <IconAction label="More actions" onClick={() => setOpen((value) => !value)}>
        <MoreHorizontal className="h-4 w-4" />
      </IconAction>

      {open ? (
        <div
          role="menu"
          className="absolute top-9 right-0 z-20 w-52 overflow-hidden rounded-2xl border border-[#E4EEE8] bg-white py-1.5 shadow-xl"
        >
          <button
            type="button"
            role="menuitem"
            className="flex w-full items-center gap-2.5 px-3.5 py-2 text-left text-sm font-semibold text-auth-text hover:bg-[#F7FBF8]"
            onClick={() => {
              setOpen(false);
              onView();
            }}
          >
            <Eye className="h-4 w-4 text-auth-muted" />
            View
          </button>
          <button
            type="button"
            role="menuitem"
            className="flex w-full items-center gap-2.5 px-3.5 py-2 text-left text-sm font-semibold text-auth-text hover:bg-[#F7FBF8]"
            onClick={() => {
              setOpen(false);
              onEdit();
            }}
          >
            <Pencil className="h-4 w-4 text-auth-muted" />
            Edit
          </button>
          {showLoginAs ? (
            <button
              type="button"
              role="menuitem"
              disabled={pending}
              className="flex w-full items-center gap-2.5 px-3.5 py-2 text-left text-sm font-semibold text-auth-text hover:bg-[#F7FBF8] disabled:opacity-50"
              onClick={() => {
                setError(null);
                startTransition(async () => {
                  const result = await loginAsCollector(collectorId);
                  if (result?.error) {
                    setError(result.error);
                    return;
                  }
                  setOpen(false);
                });
              }}
            >
              {pending ? (
                <Loader2 className="h-4 w-4 animate-spin text-auth-muted" />
              ) : (
                <LogIn className="h-4 w-4 text-auth-muted" />
              )}
              Login as Collector
            </button>
          ) : null}
          {error ? (
            <p className="border-t border-[#EEF3EF] px-3.5 py-2 text-xs font-semibold text-red-600">
              {error}
            </p>
          ) : null}
        </div>
      ) : null}
    </div>
  );
}

function IconAction({
  label,
  children,
  onClick,
}: {
  label: string;
  children: ReactNode;
  onClick?: () => void;
}) {
  return (
    <button
      type="button"
      aria-label={label}
      onClick={onClick}
      className="inline-flex h-8 w-8 items-center justify-center rounded-lg text-auth-muted hover:bg-[#F3F7F4] hover:text-auth-text"
    >
      {children}
    </button>
  );
}

function MobileCollectorCard({
  collector,
  canLoginAs,
  onView,
  onEdit,
}: {
  collector: CollectorRecord;
  canLoginAs: boolean;
  onView: () => void;
  onEdit: () => void;
}) {
  return (
    <article className="px-4 py-4">
      <div className="flex items-start gap-3">
        <Avatar name={collector.fullName} color={collector.avatarColor} />
        <div className="min-w-0 flex-1">
          <div className="flex items-start justify-between gap-3">
            <div className="min-w-0">
              <p className="truncate font-bold text-auth-text">{collector.fullName}</p>
              <p className="mt-0.5 text-xs font-semibold text-auth-muted">{collector.collectorNo}</p>
            </div>
            <RowActions
              collectorId={collector.id}
              hasLogin={collector.hasLogin}
              canLoginAs={canLoginAs}
              onView={onView}
              onEdit={onEdit}
            />
          </div>
          <p className="mt-2 text-sm text-auth-muted">{collector.mobile}</p>
          <p className="mt-1 text-sm text-auth-muted">{collector.area}</p>
          <div className="mt-2">
            <CollectionDayBadge day={collector.collectionDay} />
          </div>
          <div className="mt-3 flex flex-wrap items-center gap-2">
            <StatusDot status={collector.status} />
            <span className="text-sm font-bold text-auth-text">
              {pesos.format(collector.totalCollected)} collected
            </span>
          </div>
          <p className="mt-2 text-xs text-auth-muted">
            {collector.assignedAccounts} assigned · {collector.activeLoans} active loans
          </p>
        </div>
      </div>
    </article>
  );
}
