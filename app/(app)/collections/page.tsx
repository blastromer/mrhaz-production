import { Suspense } from "react";
import { CollectionsPage } from "@/components/collections/collections-page";
import { getCollectionBoard } from "@/lib/lending/queries";

async function CollectionsContent() {
  const board = await getCollectionBoard();
  return <CollectionsPage board={board} />;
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
