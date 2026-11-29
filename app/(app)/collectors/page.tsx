import { Suspense } from "react";
import { CollectorsPage } from "@/components/collectors/collectors-page";
import { getCurrentProfile } from "@/lib/auth/get-current-profile";
import { getCollectors } from "@/lib/lending/queries";

async function CollectorsContent() {
  const [collectors, profile] = await Promise.all([getCollectors(), getCurrentProfile()]);
  return (
    <CollectorsPage
      collectors={collectors}
      canSetLogin={profile.roleCode === "super_admin"}
      canLoginAs={profile.roleCode === "super_admin"}
    />
  );
}

export default function CollectorsRoutePage() {
  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading collectors…
        </div>
      }
    >
      <CollectorsContent />
    </Suspense>
  );
}
