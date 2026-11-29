import type { ReactNode } from "react";
import { AuthShell } from "@/components/auth/AuthShell";

/** Back-compat wrapper for register / forgot-password pages. */
export function AuthFrame({ children }: { children: ReactNode }) {
  return <AuthShell>{children}</AuthShell>;
}
