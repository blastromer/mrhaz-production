"use client";

import { useTransition } from "react";
import { Loader2, LogOut } from "lucide-react";
import { signOut } from "@/app/actions/auth";

export function LogoutButton({
  variant = "header",
  onDone,
}: {
  variant?: "header" | "sidebar";
  onDone?: () => void;
}) {
  const [pending, startTransition] = useTransition();

  function handleClick() {
    onDone?.();
    startTransition(() => {
      void signOut();
    });
  }

  if (variant === "sidebar") {
    return (
      <button
        type="button"
        disabled={pending}
        onClick={handleClick}
        className="flex min-h-11 w-full items-center gap-3 rounded-2xl px-3.5 py-3 text-sm font-semibold text-white/80 hover:bg-white/8 hover:text-white disabled:opacity-60"
      >
        {pending ? (
          <Loader2 className="h-[18px] w-[18px] shrink-0 animate-spin" />
        ) : (
          <LogOut className="h-[18px] w-[18px] shrink-0" />
        )}
        Log out
      </button>
    );
  }

  return (
    <button
      type="button"
      disabled={pending}
      onClick={handleClick}
      aria-label="Log out"
      title="Log out"
      className="inline-flex h-10 w-10 items-center justify-center rounded-full border border-[#DCE6E0] bg-white text-auth-text hover:bg-[#F7FBF8] hover:text-red-700 disabled:opacity-60"
    >
      {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : <LogOut className="h-4 w-4" />}
    </button>
  );
}
