"use client";

import { useTransition } from "react";
import { Loader2, LogOut } from "lucide-react";
import { exitCollectorImpersonation } from "@/app/actions/collectors";

export function ImpersonationBanner({
  collectorName,
  adminName,
}: {
  collectorName: string;
  adminName: string;
}) {
  const [pending, startTransition] = useTransition();

  return (
    <div className="border-b border-amber-200 bg-[#FFF7E6] px-3 py-2.5 sm:px-5 lg:px-6">
      <div className="flex flex-col gap-2 sm:flex-row sm:items-center sm:justify-between">
        <p className="text-sm font-semibold text-amber-900">
          Viewing as collector <span className="font-extrabold">{collectorName}</span>
          <span className="font-medium text-amber-800/80"> · signed in by {adminName}</span>
        </p>
        <button
          type="button"
          disabled={pending}
          onClick={() => {
            startTransition(async () => {
              await exitCollectorImpersonation();
            });
          }}
          className="inline-flex h-9 items-center justify-center gap-2 rounded-xl border border-amber-300 bg-white px-3 text-sm font-bold text-amber-900 hover:bg-amber-50 disabled:opacity-50"
        >
          {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : <LogOut className="h-4 w-4" />}
          Exit to admin
        </button>
      </div>
    </div>
  );
}
