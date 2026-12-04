"use client";

import { useEffect, useState, type ReactNode } from "react";
import { ImpersonationBanner } from "@/components/app/impersonation-banner";
import { PageSearchProvider } from "@/components/app/page-search";
import { Sidebar } from "@/components/app/sidebar";
import { Topbar } from "@/components/app/topbar";
import type { CurrentProfile } from "@/lib/auth/profile";

export function AppShell({
  profile,
  impersonation = null,
  children,
}: {
  profile: CurrentProfile;
  impersonation?: { collectorName: string; adminName: string } | null;
  children: ReactNode;
}) {
  const [mobileOpen, setMobileOpen] = useState(false);

  useEffect(() => {
    if (!mobileOpen) return;

    const previousOverflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";

    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape") setMobileOpen(false);
    };

    window.addEventListener("keydown", onKeyDown);
    return () => {
      document.body.style.overflow = previousOverflow;
      window.removeEventListener("keydown", onKeyDown);
    };
  }, [mobileOpen]);

  return (
    <div className="min-h-dvh bg-[#F4F8F5]">
      <div className="flex min-h-dvh">
        <div className="sticky top-0 hidden h-dvh shrink-0 lg:block">
          <Sidebar roleCode={profile.roleCode} />
        </div>

        {mobileOpen ? (
          <div className="fixed inset-0 z-50 lg:hidden">
            <button
              type="button"
              className="absolute inset-0 bg-black/40"
              aria-label="Close navigation"
              onClick={() => setMobileOpen(false)}
            />
            <div className="absolute inset-y-0 left-0 flex max-w-[min(100vw,20rem)] pt-[env(safe-area-inset-top)] pb-[env(safe-area-inset-bottom)]">
              <Sidebar
                roleCode={profile.roleCode}
                onNavigate={() => setMobileOpen(false)}
              />
            </div>
          </div>
        ) : null}

        <PageSearchProvider>
          <div className="flex min-w-0 flex-1 flex-col">
            {impersonation ? (
              <ImpersonationBanner
                collectorName={impersonation.collectorName}
                adminName={impersonation.adminName}
              />
            ) : null}
            <Topbar profile={profile} onOpenMenu={() => setMobileOpen(true)} />
            <div className="flex-1 px-3 py-4 sm:px-5 sm:py-5 lg:px-6 lg:py-6">
              {children}
            </div>
          </div>
        </PageSearchProvider>
      </div>
    </div>
  );
}
