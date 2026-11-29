import { Suspense, type ReactNode } from "react";
import { AppShell } from "@/components/app/app-shell";
import { requireAppProfile } from "@/lib/auth/get-current-profile";
import { getImpersonatorSession } from "@/lib/auth/impersonation";

async function AuthenticatedShell({ children }: { children: ReactNode }) {
  const [profile, impersonator] = await Promise.all([
    requireAppProfile(),
    getImpersonatorSession(),
  ]);
  return (
    <AppShell
      profile={profile}
      impersonation={
        impersonator
          ? {
              collectorName: profile.fullName,
              adminName: impersonator.adminName,
            }
          : null
      }
    >
      {children}
    </AppShell>
  );
}

export default function AppLayout({ children }: { children: ReactNode }) {
  return (
    <Suspense
      fallback={
        <div className="grid min-h-dvh place-items-center bg-[#F4F8F5] text-auth-muted">
          Loading workspace…
        </div>
      }
    >
      <AuthenticatedShell>{children}</AuthenticatedShell>
    </Suspense>
  );
}
