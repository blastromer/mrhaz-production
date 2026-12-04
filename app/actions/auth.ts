"use server";

import { redirect } from "next/navigation";
import { clearImpersonatorSession } from "@/lib/auth/impersonation";
import { homePathForRole, type AppRoleCode } from "@/lib/auth/profile";
import { createClient } from "@/lib/supabase/server";

export type AuthActionState = {
  error: string | null;
  success?: string | null;
  /** True when signup created an active session (email confirm off). */
  signedIn?: boolean;
};

async function resolvePostLoginPath(
  supabase: Awaited<ReturnType<typeof createClient>>,
  requestedNext: string,
) {
  const next = requestedNext.startsWith("/") ? requestedNext : "/dashboard";

  const { data: claimsData } = await supabase.auth.getClaims();
  const userId =
    typeof claimsData?.claims?.sub === "string" ? claimsData.claims.sub : null;
  if (!userId) return next;

  const { data: profile } = await supabase
    .from("profiles")
    .select("roles(code)")
    .eq("id", userId)
    .maybeSingle();

  const roleRelation = profile?.roles as
    | { code: string }
    | { code: string }[]
    | null
    | undefined;
  const role = Array.isArray(roleRelation) ? roleRelation[0] : roleRelation;
  const roleCode = (role?.code as AppRoleCode | undefined) ?? null;
  const home = homePathForRole(roleCode);

  // Collectors should not stay on admin-only defaults like /dashboard.
  if (roleCode === "collector" && (next === "/dashboard" || next === "/")) {
    return home;
  }

  return next;
}

function friendlyAuthError(message: string | undefined) {
  if (!message) return "Something went wrong. Please try again.";
  const lower = message.toLowerCase();
  if (lower.includes("invalid login") || lower.includes("invalid credentials")) {
    return "Invalid email or password.";
  }
  if (lower.includes("email not confirmed")) {
    return "Please confirm your email before signing in.";
  }
  if (lower.includes("already registered") || lower.includes("already been registered")) {
    return "An account with this email already exists.";
  }
  if (lower.includes("password")) {
    return message;
  }
  return "Unable to complete the request. Please try again.";
}

export async function signIn(
  _prev: AuthActionState,
  formData: FormData,
): Promise<AuthActionState> {
  const email = String(formData.get("email") ?? "").trim();
  const password = String(formData.get("password") ?? "");
  const next = String(formData.get("next") ?? "/dashboard");

  if (!email || !password) {
    return { error: "Email and password are required." };
  }

  const supabase = await createClient();
  const { error } = await supabase.auth.signInWithPassword({ email, password });

  if (error) {
    return { error: friendlyAuthError(error.message) };
  }

  redirect(await resolvePostLoginPath(supabase, next));
}

export async function signUp(
  _prev: AuthActionState,
  formData: FormData,
): Promise<AuthActionState> {
  const firstName = String(formData.get("firstName") ?? "").trim();
  const lastName = String(formData.get("lastName") ?? "").trim();
  const middleName = String(formData.get("middleName") ?? "").trim();
  const mobile = String(formData.get("mobile") ?? "").trim();
  const email = String(formData.get("email") ?? "").trim();
  const password = String(formData.get("password") ?? "");
  const confirmPassword = String(formData.get("confirmPassword") ?? "");

  if (!firstName || !lastName || !mobile || !email || !password) {
    return { error: "Please fill in all required fields." };
  }
  if (password !== confirmPassword) {
    return { error: "Passwords do not match." };
  }
  if (password.length < 8) {
    return { error: "Password must be at least 8 characters." };
  }

  const fullName = [firstName, middleName, lastName].filter(Boolean).join(" ");

  const supabase = await createClient();
  const { data, error } = await supabase.auth.signUp({
    email,
    password,
    options: {
      data: {
        first_name: firstName,
        last_name: lastName,
        middle_name: middleName || null,
        phone: mobile,
        full_name: fullName,
      },
    },
  });

  if (error) {
    return { error: friendlyAuthError(error.message) };
  }

  // If email confirmation is required, there may be no session yet.
  if (!data.session) {
    return {
      error: null,
      success: "Account created. Check your email to confirm, then sign in.",
      signedIn: false,
    };
  }

  // Let the client upload an optional avatar, then navigate to /dashboard.
  return {
    error: null,
    success: "Account created.",
    signedIn: true,
  };
}

export async function signOut() {
  const supabase = await createClient();
  await supabase.auth.signOut();
  await clearImpersonatorSession();
  redirect("/login");
}
