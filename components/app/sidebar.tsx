"use client";

import Image from "next/image";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { APP_NAV } from "@/components/app/nav";
import { NavIcon } from "@/components/app/nav-icons";

export function Sidebar({ onNavigate }: { onNavigate?: () => void }) {
  const pathname = usePathname();

  return (
    <aside className="flex h-full w-[min(100vw,16.25rem)] flex-col bg-[linear-gradient(180deg,#05572C_0%,#03452A_100%)] text-white sm:w-[260px]">
      <div className="border-b border-white/10 px-4 py-4 sm:py-5">
        <Link href="/dashboard" className="flex items-center" onClick={onNavigate}>
          <Image
            src="/brand/mr-haz-logo.png"
            alt="MR. HAZ"
            width={220}
            height={74}
            priority
            className="h-12 w-auto object-contain object-left sm:h-14"
          />
        </Link>
      </div>

      <nav
        className="flex-1 space-y-1 overflow-y-auto overscroll-contain px-3 py-4 [-webkit-overflow-scrolling:touch]"
        aria-label="Main"
      >
        {APP_NAV.map((item) => {
          const active =
            pathname === item.href || pathname.startsWith(`${item.href}/`);

          return (
            <Link
              key={item.href}
              href={item.href}
              onClick={onNavigate}
              className={`flex min-h-11 items-center gap-3 rounded-2xl px-3.5 py-3 text-sm font-semibold transition-colors ${
                active
                  ? "bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] text-white shadow-[0_10px_24px_rgba(0,0,0,0.18)]"
                  : "text-white/75 hover:bg-white/8 hover:text-white"
              }`}
            >
              <NavIcon name={item.icon} className="h-[18px] w-[18px] shrink-0" />
              <span className="truncate">{item.label}</span>
            </Link>
          );
        })}
      </nav>

      <div className="border-t border-white/10 px-5 py-4 text-xs text-white/45">
        MR. HAZ Production
      </div>
    </aside>
  );
}
