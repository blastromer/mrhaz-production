"use client";

import Link from "next/link";
import { useState } from "react";
import { Logo } from "@/components/marketing/logo";

const links = [
  { href: "/#top", label: "Home" },
  { href: "/#features", label: "Features" },
  { href: "/#benefits", label: "Benefits" },
  { href: "/#pricing", label: "Pricing" },
  { href: "/#faq", label: "FAQ" },
];

export function Header({ active = "Home" }: { active?: string }) {
  const [open, setOpen] = useState(false);

  return (
    <header className="sticky top-0 z-50 border-b border-black/5 bg-white/95 backdrop-blur">
      <div className="mx-auto flex h-[5.75rem] max-w-7xl items-center gap-6 px-5 lg:h-[6.5rem] lg:px-8">
        <Link href="/#top" className="flex min-w-0 shrink-0 items-center">
          <Logo
            height={120}
            priority
            className="h-[72px] w-auto sm:h-[88px] lg:h-[104px]"
          />
        </Link>

        <nav className="ml-auto hidden items-center gap-1 lg:flex" aria-label="Primary">
          {links.map((link) => {
            const isActive = link.label === active;
            return (
              <Link
                key={link.href}
                href={link.href}
                className={`rounded-full px-3.5 py-1.5 text-sm font-semibold ${
                  isActive
                    ? "bg-mint text-forest"
                    : "text-ink/80 hover:bg-neutral-100"
                }`}
              >
                {link.label}
              </Link>
            );
          })}
        </nav>

        <div className="ml-auto hidden items-center gap-2.5 lg:ml-0 lg:flex">
          <Link
            href="/login"
            className="rounded-full border border-ink/80 px-4 py-2 text-sm font-semibold text-ink hover:bg-neutral-50"
          >
            Sign In
          </Link>
          <Link
            href="/login"
            className="rounded-full bg-canopy px-4 py-2 text-sm font-semibold text-white hover:bg-[#178a3e]"
          >
            Get Started
          </Link>
        </div>

        <button
          type="button"
          className="ml-auto inline-flex h-10 w-10 items-center justify-center rounded-full border border-neutral-200 lg:hidden"
          aria-expanded={open}
          aria-label={open ? "Close menu" : "Open menu"}
          onClick={() => setOpen((value) => !value)}
        >
          <span className="sr-only">Menu</span>
          <svg viewBox="0 0 24 24" className="h-5 w-5" fill="none" stroke="currentColor" strokeWidth="2">
            {open ? (
              <path d="M6 6l12 12M18 6L6 18" />
            ) : (
              <path d="M4 7h16M4 12h16M4 17h16" />
            )}
          </svg>
        </button>
      </div>

      {open ? (
        <div className="border-t border-neutral-100 px-5 py-4 lg:hidden">
          <nav className="flex flex-col gap-1" aria-label="Mobile">
            {links.map((link) => (
              <Link
                key={link.href}
                href={link.href}
                className="rounded-xl px-3 py-2 text-sm font-semibold"
                onClick={() => setOpen(false)}
              >
                {link.label}
              </Link>
            ))}
          </nav>
          <div className="mt-3 flex gap-2">
            <Link
              href="/login"
              className="flex-1 rounded-full border border-ink px-4 py-2 text-center text-sm font-semibold"
              onClick={() => setOpen(false)}
            >
              Sign In
            </Link>
            <Link
              href="/login"
              className="flex-1 rounded-full bg-canopy px-4 py-2 text-center text-sm font-semibold text-white"
              onClick={() => setOpen(false)}
            >
              Get Started
            </Link>
          </div>
        </div>
      ) : null}
    </header>
  );
}
