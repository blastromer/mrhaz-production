import { Suspense, type ReactNode } from "react";
import { AppShell } from "@/components/app/app-shell";
import { requireAdminProfile } from "@/lib/auth/get-current-profile";

async function AuthenticatedShell({ children }: { children: ReactNode }) {
  const profile = await requireAdminProfile();
  return <AppShell profile={profile}>{children}</AppShell>;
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
