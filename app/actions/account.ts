"use server";

import { revalidatePath } from "next/cache";
import { getCurrentProfile } from "@/lib/auth/get-current-profile";
import { createClient } from "@/lib/supabase/server";

export type AccountActionResult = {
  error: string | null;
  success?: string | null;
};

export async function updateAccountProfile(input: {
  firstName: string;
  lastName: string;
  phone: string;
}): Promise<AccountActionResult> {
  const profile = await getCurrentProfile();
  if (!profile.isActive) return { error: "Your account is inactive." };

  const firstName = String(input.firstName ?? "").trim();
  const lastName = String(input.lastName ?? "").trim();
  const phone = String(input.phone ?? "").trim();
  if (!firstName || !lastName) {
    return { error: "First name and last name are required." };
  }

  const fullName = [firstName, lastName].filter(Boolean).join(" ");
  const supabase = await createClient();
  const { error } = await supabase
    .from("profiles")
    .update({
      first_name: firstName,
      last_name: lastName,
      full_name: fullName,
      phone: phone || null,
    })
    .eq("id", profile.id);

  if (error) return { error: error.message };

  await supabase.auth.updateUser({
    data: {
      first_name: firstName,
      last_name: lastName,
      full_name: fullName,
      phone: phone || null,
    },
  });

  revalidatePath("/account");
  revalidatePath("/", "layout");
  return { error: null, success: "Account details saved." };
}

export async function updateAccountPassword(input: {
  password: string;
  confirmPassword: string;
}): Promise<AccountActionResult> {
  const profile = await getCurrentProfile();
  if (!profile.isActive) return { error: "Your account is inactive." };

  const password = String(input.password ?? "");
  const confirmPassword = String(input.confirmPassword ?? "");
  if (password.length < 8) return { error: "Password must be at least 8 characters." };
  if (password !== confirmPassword) return { error: "Passwords do not match." };

  const supabase = await createClient();
  const { error } = await supabase.auth.updateUser({ password });
  if (error) return { error: error.message };

  return { error: null, success: "Password updated." };
}
