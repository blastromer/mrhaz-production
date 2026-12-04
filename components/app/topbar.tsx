"use client";

import Image from "next/image";
import { Bell, Menu, Search } from "lucide-react";
import { usePathname } from "next/navigation";
import { LogoutButton } from "@/components/app/logout-button";
import { pageMeta } from "@/components/app/nav";
import { usePageSearch } from "@/components/app/page-search";
import { roleLabel, type CurrentProfile } from "@/lib/auth/profile";

type TopbarProps = {
  profile: CurrentProfile;
  onOpenMenu: () => void;
};

export function Topbar({ profile, onOpenMenu }: TopbarProps) {
  const pathname = usePathname();
  const meta = pageMeta(pathname);
  const initials = profile.fullName
    .split(/\s+/)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");

  return (
    <header className="sticky top-0 z-30 border-b border-[#E4EEE8] bg-white/95 backdrop-blur">
      <div className="flex items-center gap-2.5 px-3 py-3 sm:gap-4 sm:px-4 sm:py-3.5 lg:px-6">
        <button
          type="button"
          className="inline-flex h-10 w-10 shrink-0 items-center justify-center rounded-xl border border-[#DCE6E0] text-auth-text lg:hidden"
          aria-label="Open navigation"
          onClick={onOpenMenu}
        >
          <Menu className="h-5 w-5" />
        </button>

        <div className="min-w-0 flex-1 lg:flex-none lg:max-w-[14rem] xl:max-w-none">
          <h1 className="truncate text-lg font-extrabold tracking-tight text-auth-text sm:text-xl lg:text-2xl">
            {meta.title}
          </h1>
          <p className="hidden truncate text-sm text-auth-muted sm:block">{meta.subtitle}</p>
        </div>

        <div className="ml-auto hidden min-w-0 flex-1 justify-center px-4 md:flex lg:max-w-xl xl:max-w-2xl">
          <SearchField placeholder={meta.searchPlaceholder} />
        </div>

        <div className="flex shrink-0 items-center gap-2 sm:gap-3">
          <button
            type="button"
            className="relative inline-flex h-10 w-10 items-center justify-center rounded-full border border-[#DCE6E0] bg-white text-auth-text"
            aria-label="Notifications"
          >
            <Bell className="h-4 w-4" />
            <span className="absolute top-2 right-2 h-2 w-2 rounded-full bg-red-500 ring-2 ring-white" />
          </button>

          <div className="flex max-w-[10.5rem] items-center gap-2 rounded-full border border-[#DCE6E0] bg-white py-1.5 pr-2.5 pl-1.5 sm:max-w-[14rem] sm:gap-2.5 sm:pr-3">
            <div className="relative h-8 w-8 shrink-0 overflow-hidden rounded-full bg-brand-800/10 sm:h-9 sm:w-9">
              {profile.avatarUrl ? (
                <Image
                  src={profile.avatarUrl}
                  alt=""
                  fill
                  sizes="36px"
                  className="object-cover"
                />
              ) : (
                <span className="grid h-full w-full place-items-center text-[11px] font-bold text-brand-800 sm:text-xs">
                  {initials || "U"}
                </span>
              )}
            </div>
            <div className="hidden min-w-0 sm:block">
              <p className="truncate text-sm font-bold text-auth-text">{profile.fullName}</p>
              <p className="truncate text-xs text-auth-muted">{roleLabel(profile.roleCode)}</p>
            </div>
          </div>
          <LogoutButton />
        </div>
      </div>

      <div className="border-t border-[#EEF3EF] px-3 pb-3 pt-2 md:hidden">
        <SearchField placeholder={meta.searchPlaceholder} />
      </div>
    </header>
  );
}

function SearchField({ placeholder }: { placeholder: string }) {
  const { query, setQuery } = usePageSearch();

  return (
    <label className="relative block w-full">
      <span className="sr-only">Search</span>
      <Search className="pointer-events-none absolute top-1/2 left-3.5 h-4 w-4 -translate-y-1/2 text-auth-muted" />
      <input
        type="search"
        value={query}
        onChange={(event) => setQuery(event.target.value)}
        placeholder={placeholder}
        className="h-10 w-full rounded-full border border-[#DCE6E0] bg-[#F7FBF8] pr-4 pl-10 text-sm text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.12)] sm:h-11"
      />
    </label>
  );
}
