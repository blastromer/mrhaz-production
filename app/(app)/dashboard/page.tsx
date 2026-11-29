import { Suspense } from "react";
import { DashboardHome } from "@/components/dashboard/dashboard-home";
import { requireAdminProfile } from "@/lib/auth/get-current-profile";
import { getDashboardData } from "@/lib/lending/queries";

async function DashboardContent() {
  const profile = await requireAdminProfile();
  const data = await getDashboardData();
  return <DashboardHome profile={profile} data={data} />;
}

export default function DashboardPage() {
  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading dashboard…
        </div>
      }
    >
      <DashboardContent />
    </Suspense>
  );
}
