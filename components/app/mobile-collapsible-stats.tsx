"use client";

import { useState, type ReactNode } from "react";
import { ChevronDown } from "lucide-react";

export function MobileCollapsibleStats({
  children,
  className,
}: {
  children: ReactNode;
  className: string;
}) {
  const [open, setOpen] = useState(false);

  return (
    <section>
      <button
        type="button"
        aria-expanded={open}
        onClick={() => setOpen((value) => !value)}
        className="mb-3 flex h-11 w-full items-center justify-between rounded-2xl bg-white px-4 text-sm font-bold text-auth-text shadow-sm ring-1 ring-[#E4EEE8] sm:hidden"
      >
        Summary
        <ChevronDown
          className={`h-4 w-4 text-auth-muted transition-transform ${open ? "rotate-180" : ""}`}
        />
      </button>
      <div className={`${open ? "grid" : "hidden sm:grid"} ${className}`}>{children}</div>
    </section>
  );
}
