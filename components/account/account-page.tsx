"use client";

import Image from "next/image";
import { useRouter } from "next/navigation";
import { useState, useTransition, type ReactNode } from "react";
import { Loader2 } from "lucide-react";
import { updateAccountPassword, updateAccountProfile } from "@/app/actions/account";
import { roleLabel, type CurrentProfile } from "@/lib/auth/profile";
import { uploadAvatar } from "@/lib/supabase/avatars";

const inputClass =
  "h-11 w-full rounded-xl border border-[#DCE6E0] bg-white px-3 text-sm font-semibold text-auth-text outline-none placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.12)]";

export function AccountPage({ profile }: { profile: CurrentProfile }) {
  const router = useRouter();
  const initials = profile.fullName
    .split(/\s+/)
    .slice(0, 2)
    .map((part) => part[0]?.toUpperCase() ?? "")
    .join("");

  return (
    <div className="mx-auto grid max-w-5xl gap-4 lg:grid-cols-[18rem_minmax(0,1fr)]">
      <section className="rounded-[22px] bg-white p-5 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px]">
        <div className="flex items-center gap-4">
          <div className="relative h-16 w-16 shrink-0 overflow-hidden rounded-full bg-brand-800/10">
            {profile.avatarUrl ? (
              <Image src={profile.avatarUrl} alt="" fill sizes="64px" className="object-cover" />
            ) : (
              <span className="grid h-full w-full place-items-center text-lg font-bold text-brand-800">
                {initials || "U"}
              </span>
            )}
          </div>
          <div className="min-w-0">
            <p className="truncate text-lg font-extrabold text-auth-text">{profile.fullName}</p>
            <p className="truncate text-sm text-auth-muted">{roleLabel(profile.roleCode)}</p>
            <p className="truncate text-sm text-auth-muted">{profile.email ?? "No email"}</p>
          </div>
        </div>
        <AvatarUpload />
      </section>

      <div className="space-y-4">
        <ProfileForm profile={profile} onSaved={() => router.refresh()} />
        <PasswordForm />
      </div>
    </div>
  );
}

function AvatarUpload() {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [error, setError] = useState<string | null>(null);

  return (
    <div className="mt-5">
      <label className="inline-flex h-10 cursor-pointer items-center justify-center rounded-xl border border-[#DCE6E0] px-3 text-sm font-bold text-auth-text hover:bg-[#F7FBF8]">
        {pending ? "Uploading…" : "Change photo"}
        <input
          type="file"
          accept="image/jpeg,image/png,image/webp,image/gif"
          className="sr-only"
          disabled={pending}
          onChange={(event) => {
            const file = event.target.files?.[0];
            event.target.value = "";
            if (!file) return;
            setError(null);
            startTransition(async () => {
              const result = await uploadAvatar(file);
              if ("error" in result) {
                setError(result.error);
                return;
              }
              router.refresh();
            });
          }}
        />
      </label>
      {error ? <p className="mt-2 text-sm font-semibold text-red-600">{error}</p> : null}
    </div>
  );
}

function ProfileForm({
  profile,
  onSaved,
}: {
  profile: CurrentProfile;
  onSaved: () => void;
}) {
  const [firstName, setFirstName] = useState(profile.firstName ?? "");
  const [lastName, setLastName] = useState(profile.lastName ?? "");
  const [phone, setPhone] = useState(profile.phone ?? "");
  const [error, setError] = useState<string | null>(null);
  const [success, setSuccess] = useState<string | null>(null);
  const [pending, startTransition] = useTransition();

  return (
    <form
      className="rounded-[22px] bg-white p-5 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-6"
      onSubmit={(event) => {
        event.preventDefault();
        setError(null);
        setSuccess(null);
        startTransition(async () => {
          const result = await updateAccountProfile({ firstName, lastName, phone });
          if (result.error) {
            setError(result.error);
            return;
          }
          setSuccess(result.success ?? "Saved.");
          onSaved();
        });
      }}
    >
      <h2 className="text-base font-extrabold text-auth-text">Profile</h2>
      <p className="mt-1 text-sm text-auth-muted">Update the name and mobile number on your account.</p>

      <div className="mt-5 grid gap-4 sm:grid-cols-2">
        <Field label="First name">
          <input
            value={firstName}
            onChange={(event) => setFirstName(event.target.value)}
            className={inputClass}
            required
          />
        </Field>
        <Field label="Last name">
          <input
            value={lastName}
            onChange={(event) => setLastName(event.target.value)}
            className={inputClass}
            required
          />
        </Field>
        <Field label="Mobile">
          <input
            value={phone}
            onChange={(event) => setPhone(event.target.value)}
            className={inputClass}
            placeholder="09…"
          />
        </Field>
        <Field label="Email">
          <input value={profile.email ?? ""} className={`${inputClass} bg-[#F7FBF8]`} readOnly />
        </Field>
      </div>

      <FormStatus error={error} success={success} />
      <SaveButton pending={pending} label="Save profile" />
    </form>
  );
}

function PasswordForm() {
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [success, setSuccess] = useState<string | null>(null);
  const [pending, startTransition] = useTransition();

  return (
    <form
      className="rounded-[22px] bg-white p-5 shadow-sm ring-1 ring-[#E4EEE8] sm:rounded-[28px] sm:p-6"
      onSubmit={(event) => {
        event.preventDefault();
        setError(null);
        setSuccess(null);
        startTransition(async () => {
          const result = await updateAccountPassword({ password, confirmPassword });
          if (result.error) {
            setError(result.error);
            return;
          }
          setPassword("");
          setConfirmPassword("");
          setSuccess(result.success ?? "Password updated.");
        });
      }}
    >
      <h2 className="text-base font-extrabold text-auth-text">Password</h2>
      <p className="mt-1 text-sm text-auth-muted">Choose a new password with at least 8 characters.</p>

      <div className="mt-5 grid gap-4 sm:grid-cols-2">
        <Field label="New password">
          <input
            type="password"
            value={password}
            onChange={(event) => setPassword(event.target.value)}
            className={inputClass}
            autoComplete="new-password"
            required
          />
        </Field>
        <Field label="Confirm password">
          <input
            type="password"
            value={confirmPassword}
            onChange={(event) => setConfirmPassword(event.target.value)}
            className={inputClass}
            autoComplete="new-password"
            required
          />
        </Field>
      </div>

      <FormStatus error={error} success={success} />
      <SaveButton pending={pending} label="Update password" />
    </form>
  );
}

function Field({ label, children }: { label: string; children: ReactNode }) {
  return (
    <label className="block">
      <span className="mb-1.5 block text-xs font-bold tracking-wide text-auth-muted uppercase">
        {label}
      </span>
      {children}
    </label>
  );
}

function FormStatus({ error, success }: { error: string | null; success: string | null }) {
  if (error) {
    return <p className="mt-4 text-sm font-semibold text-red-600">{error}</p>;
  }
  if (success) {
    return <p className="mt-4 text-sm font-semibold text-brand-800">{success}</p>;
  }
  return null;
}

function SaveButton({ pending, label }: { pending: boolean; label: string }) {
  return (
    <button
      type="submit"
      disabled={pending}
      className="mt-5 inline-flex h-11 items-center justify-center gap-2 rounded-xl bg-[linear-gradient(90deg,#19A84A_0%,#0A7A3B_100%)] px-4 text-sm font-bold text-white disabled:opacity-60"
    >
      {pending ? <Loader2 className="h-4 w-4 animate-spin" /> : null}
      {label}
    </button>
  );
}
