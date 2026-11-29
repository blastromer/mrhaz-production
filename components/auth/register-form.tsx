"use client";

import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  AlertCircle,
  Camera,
  CheckCircle2,
  Loader2,
  Mail,
  Phone,
  UserPlus,
  UserRound,
  X,
} from "lucide-react";
import {
  useActionState,
  useEffect,
  useId,
  useRef,
  useState,
  type ChangeEvent,
  type ReactNode,
} from "react";
import { signUp, type AuthActionState } from "@/app/actions/auth";
import { PasswordInput } from "@/components/auth/password-input";
import { uploadAvatar } from "@/lib/supabase/avatars";

const inputClass =
  "h-[48px] w-full rounded-[14px] border border-auth-border bg-auth-field px-4 text-[15px] font-medium text-auth-text outline-none placeholder:font-normal placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.18)]";

const initialState: AuthActionState = { error: null };

function isValidEmail(value: string) {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value);
}

function isValidMobile(value: string) {
  const digits = value.replace(/\D/g, "");
  return /^(09\d{9}|639\d{9}|9\d{9})$/.test(digits);
}

type FieldErrors = {
  firstName?: string;
  lastName?: string;
  mobile?: string;
  email?: string;
  password?: string;
  confirmPassword?: string;
};

export function RegisterForm() {
  const router = useRouter();
  const photoId = useId();
  const fileRef = useRef<HTMLInputElement>(null);
  const photoFileRef = useRef<File | null>(null);
  const finishingRef = useRef(false);

  const [firstName, setFirstName] = useState("");
  const [lastName, setLastName] = useState("");
  const [middleName, setMiddleName] = useState("");
  const [mobile, setMobile] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [photoName, setPhotoName] = useState("");
  const [photoPreview, setPhotoPreview] = useState<string | null>(null);
  const [errors, setErrors] = useState<FieldErrors>({});
  const [clientError, setClientError] = useState("");
  const [uploadingPhoto, setUploadingPhoto] = useState(false);
  const [state, formAction, isPending] = useActionState(signUp, initialState);

  useEffect(() => {
    if (!state.signedIn || finishingRef.current) return;
    finishingRef.current = true;

    async function finishSignup() {
      const file = photoFileRef.current;
      if (file) {
        setUploadingPhoto(true);
        const result = await uploadAvatar(file);
        setUploadingPhoto(false);
        if ("error" in result) {
          setClientError(`${result.error} You can add a photo later from your profile.`);
          // Still continue into the app after a short beat
          window.setTimeout(() => router.replace("/dashboard"), 1200);
          return;
        }
      }
      router.replace("/dashboard");
    }

    void finishSignup();
  }, [state.signedIn, router]);

  function clearPhoto() {
    setPhotoName("");
    photoFileRef.current = null;
    if (photoPreview) URL.revokeObjectURL(photoPreview);
    setPhotoPreview(null);
    if (fileRef.current) fileRef.current.value = "";
  }

  function onPhotoChange(event: ChangeEvent<HTMLInputElement>) {
    const file = event.target.files?.[0];
    if (!file) {
      clearPhoto();
      return;
    }
    if (!file.type.startsWith("image/")) {
      clearPhoto();
      setClientError("Profile photo must be a JPG, PNG, WebP, or GIF.");
      return;
    }
    if (file.size > 5 * 1024 * 1024) {
      clearPhoto();
      setClientError("Profile photo must be 5MB or smaller.");
      return;
    }
    setClientError("");
    photoFileRef.current = file;
    setPhotoName(file.name);
    if (photoPreview) URL.revokeObjectURL(photoPreview);
    setPhotoPreview(URL.createObjectURL(file));
  }

  function validate() {
    const next: FieldErrors = {};

    if (!firstName.trim()) next.firstName = "First name is required.";
    if (!lastName.trim()) next.lastName = "Last name is required.";

    if (!mobile.trim()) next.mobile = "Mobile number is required.";
    else if (!isValidMobile(mobile.trim())) next.mobile = "Enter a valid mobile number.";

    if (!email.trim()) next.email = "Email address is required.";
    else if (!isValidEmail(email.trim())) next.email = "Please enter a valid email address.";

    if (!password) next.password = "Password is required.";
    else if (password.length < 8) next.password = "Password must be at least 8 characters.";

    if (!confirmPassword) next.confirmPassword = "Confirm your password.";
    else if (confirmPassword !== password) next.confirmPassword = "Passwords do not match.";

    setErrors(next);
    return Object.keys(next).length === 0;
  }

  return (
    <form
      className="mt-5 space-y-3.5"
      action={formAction}
      noValidate
      onSubmit={(event) => {
        if (!validate()) event.preventDefault();
      }}
    >
      {state.error || clientError ? (
        <div
          role="alert"
          className="flex items-start gap-2.5 rounded-[14px] border border-red-200 bg-red-50 px-3.5 py-3 text-sm text-auth-danger"
        >
          <AlertCircle className="mt-0.5 h-4 w-4 shrink-0" aria-hidden="true" />
          <p>{state.error || clientError}</p>
        </div>
      ) : null}

      {state.success && !state.signedIn ? (
        <div
          role="status"
          className="flex items-start gap-2.5 rounded-[14px] border border-emerald-200 bg-emerald-50 px-3.5 py-3 text-sm text-brand-800"
        >
          <CheckCircle2 className="mt-0.5 h-4 w-4 shrink-0" aria-hidden="true" />
          <p>{state.success}</p>
        </div>
      ) : null}

      <p className="text-xs font-bold tracking-[0.08em] text-auth-muted uppercase">
        Personal information
      </p>

      <div className="flex items-center gap-3.5">
        <div className="relative h-16 w-16 shrink-0 overflow-hidden rounded-2xl border border-auth-border bg-auth-field">
          {photoPreview ? (
            // eslint-disable-next-line @next/next/no-img-element
            <img src={photoPreview} alt="" className="h-full w-full object-cover" />
          ) : (
            <span className="grid h-full w-full place-items-center text-auth-muted">
              <UserRound className="h-7 w-7" aria-hidden="true" />
            </span>
          )}
        </div>
        <div className="min-w-0 flex-1">
          <label htmlFor={photoId} className="text-[15px] font-semibold text-auth-text">
            Profile photo <span className="font-normal text-auth-muted">(optional)</span>
          </label>
          <div className="mt-1.5 flex flex-wrap items-center gap-2">
            <button
              type="button"
              onClick={() => fileRef.current?.click()}
              className="inline-flex items-center gap-1.5 rounded-[10px] border border-auth-border bg-white px-3 py-1.5 text-sm font-semibold text-brand-800 hover:bg-auth-wash focus-visible:ring-2 focus-visible:ring-brand-600/40 focus-visible:outline-none"
            >
              <Camera className="h-4 w-4" aria-hidden="true" />
              Upload
            </button>
            {photoName ? (
              <button
                type="button"
                onClick={clearPhoto}
                className="inline-flex items-center gap-1 text-sm text-auth-muted hover:text-auth-danger focus-visible:outline-none"
              >
                <X className="h-3.5 w-3.5" aria-hidden="true" />
                Remove
              </button>
            ) : null}
          </div>
          {photoName ? <p className="mt-1 truncate text-xs text-auth-muted">{photoName}</p> : null}
          {/* No `name` — keep preview local so the Server Action body stays under 1MB.
              Photo upload to Supabase Storage will be wired separately. */}
          <input
            ref={fileRef}
            id={photoId}
            type="file"
            accept="image/*"
            className="sr-only"
            onChange={onPhotoChange}
          />
        </div>
      </div>

      <div className="grid gap-3.5 sm:grid-cols-2">
        <TextField
          label="First name"
          name="firstName"
          autoComplete="given-name"
          placeholder="Juan"
          value={firstName}
          onChange={setFirstName}
          error={errors.firstName}
          required
          icon={<UserRound className="h-4 w-4 text-brand-800" aria-hidden="true" />}
        />
        <TextField
          label="Last name"
          name="lastName"
          autoComplete="family-name"
          placeholder="Dela Cruz"
          value={lastName}
          onChange={setLastName}
          error={errors.lastName}
          required
        />
      </div>

      <TextField
        label="Middle name"
        name="middleName"
        autoComplete="additional-name"
        placeholder="Optional"
        value={middleName}
        onChange={setMiddleName}
        optional
      />

      <TextField
        label="Mobile number"
        name="mobile"
        type="tel"
        autoComplete="tel"
        placeholder="09XXXXXXXXX"
        value={mobile}
        onChange={setMobile}
        error={errors.mobile}
        required
        icon={<Phone className="h-4 w-4 text-brand-800" aria-hidden="true" />}
      />

      <TextField
        label="Email address"
        name="email"
        type="email"
        autoComplete="email"
        placeholder="you@email.com"
        value={email}
        onChange={setEmail}
        error={errors.email}
        required
        icon={<Mail className="h-4 w-4 text-brand-800" aria-hidden="true" />}
      />

      <p className="pt-1 text-xs font-bold tracking-[0.08em] text-auth-muted uppercase">
        Account security
      </p>

      <PasswordInput
        name="password"
        label="Password"
        placeholder="Create a password"
        autoComplete="new-password"
        value={password}
        onChange={setPassword}
        error={errors.password}
      />

      <PasswordInput
        name="confirmPassword"
        label="Confirm password"
        placeholder="Re-enter password"
        autoComplete="new-password"
        value={confirmPassword}
        onChange={setConfirmPassword}
        error={errors.confirmPassword}
      />

      <button
        type="submit"
        disabled={isPending || uploadingPhoto || state.signedIn}
        className="mt-2 flex h-[52px] w-full items-center justify-center gap-2.5 rounded-[14px] bg-[linear-gradient(180deg,var(--brand-800)_0%,var(--brand-600)_100%)] text-lg font-bold text-white shadow-[0_10px_24px_rgba(8,122,58,0.3)] transition-[transform,filter] hover:-translate-y-px hover:brightness-105 active:scale-[0.99] focus-visible:ring-4 focus-visible:ring-[rgba(22,163,74,0.25)] focus-visible:outline-none disabled:cursor-not-allowed disabled:opacity-80 disabled:hover:translate-y-0"
      >
        {isPending || uploadingPhoto || state.signedIn ? (
          <>
            <Loader2 className="h-5 w-5 animate-spin" aria-hidden="true" />
            {uploadingPhoto ? "Uploading photo…" : "Creating account…"}
          </>
        ) : (
          <>
            <UserPlus className="h-5 w-5" aria-hidden="true" />
            Create account
          </>
        )}
      </button>

      <div className="flex items-center gap-4 pt-1 text-sm text-auth-muted">
        <span className="h-px flex-1 bg-auth-border" />
        or
        <span className="h-px flex-1 bg-auth-border" />
      </div>

      <p className="text-center text-sm text-auth-muted">
        Already have an account?{" "}
        <Link
          href="/login"
          className="font-bold text-brand-800 hover:text-brand-950 focus-visible:rounded focus-visible:ring-2 focus-visible:ring-brand-600/40 focus-visible:outline-none"
        >
          Sign in
        </Link>
      </p>
    </form>
  );
}

function TextField({
  label,
  name,
  type = "text",
  placeholder,
  autoComplete,
  value,
  onChange,
  error,
  required,
  optional,
  icon,
}: {
  label: string;
  name: string;
  type?: string;
  placeholder: string;
  autoComplete?: string;
  value: string;
  onChange: (value: string) => void;
  error?: string;
  required?: boolean;
  optional?: boolean;
  icon?: ReactNode;
}) {
  const id = useId();

  return (
    <div>
      <label htmlFor={id} className="mb-1.5 flex items-center gap-2 text-[15px] font-semibold text-auth-text">
        {icon}
        {label}
        {optional ? <span className="font-normal text-auth-muted">· optional</span> : null}
      </label>
      <input
        id={id}
        name={name}
        type={type}
        autoComplete={autoComplete}
        placeholder={placeholder}
        value={value}
        required={required}
        onChange={(event) => onChange(event.target.value)}
        aria-invalid={Boolean(error)}
        aria-describedby={error ? `${id}-error` : undefined}
        className={inputClass}
      />
      {error ? (
        <p
          id={`${id}-error`}
          role="alert"
          className="mt-1.5 flex items-center gap-1.5 text-[13px] text-auth-danger"
        >
          <AlertCircle className="h-3.5 w-3.5 shrink-0" aria-hidden="true" />
          {error}
        </p>
      ) : null}
    </div>
  );
}
