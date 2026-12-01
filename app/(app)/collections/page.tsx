import { Suspense } from "react";
import { CollectionsPage } from "@/components/collections/collections-page";
import { getCurrentProfile } from "@/lib/auth/get-current-profile";
import { getCollectionBoard } from "@/lib/lending/queries";

async function CollectionsContent() {
  const profile = await getCurrentProfile();
  const board = await getCollectionBoard(profile.roleCode);
  return (
    <CollectionsPage
      board={board}
      viewerIsCollector={profile.roleCode === "collector"}
    />
  );
}

export default function CollectionsRoutePage() {
  return (
    <Suspense
      fallback={
        <div className="rounded-[28px] bg-white p-8 text-auth-muted shadow-sm ring-1 ring-[#E4EEE8]">
          Loading collections…
        </div>
      }
    >
      <CollectionsContent />
    </Suspense>
  );
}
