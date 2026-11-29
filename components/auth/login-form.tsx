"use client";

import Link from "next/link";
import { AlertCircle, Loader2, LogIn, Mail } from "lucide-react";
import { useActionState, useId, useState } from "react";
import { signIn, type AuthActionState } from "@/app/actions/auth";
import { PasswordInput } from "@/components/auth/password-input";

const initialState: AuthActionState = { error: null };

export function LoginForm({ next = "/dashboard" }: { next?: string }) {
  const emailId = useId();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [remember, setRemember] = useState(true);
  const [emailError, setEmailError] = useState("");
  const [passwordError, setPasswordError] = useState("");
  const [state, formAction, isPending] = useActionState(signIn, initialState);

  function validateClient() {
    let ok = true;
    const trimmed = email.trim();

    if (!trimmed) {
      setEmailError("Email address is required.");
      ok = false;
    } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(trimmed)) {
      setEmailError("Please enter a valid email address.");
      ok = false;
    } else {
      setEmailError("");
    }

    if (!password) {
      setPasswordError("Password is required.");
      ok = false;
    } else {
      setPasswordError("");
    }

    return ok;
  }

  return (
    <form
      className="mt-6 lg:mt-5"
      action={formAction}
      noValidate
      onSubmit={(event) => {
        if (!validateClient()) event.preventDefault();
      }}
    >
      <input type="hidden" name="next" value={next} />
      <input type="hidden" name="remember" value={remember ? "1" : "0"} />

      {state.error ? (
        <div
          role="alert"
          className="mb-5 flex items-start gap-2.5 rounded-[14px] border border-red-200 bg-red-50 px-3.5 py-3 text-sm text-auth-danger"
        >
          <AlertCircle className="mt-0.5 h-4 w-4 shrink-0" aria-hidden="true" />
          <p>{state.error}</p>
        </div>
      ) : null}

      <div>
        <label
          htmlFor={emailId}
          className="mb-2 flex items-center gap-2 text-[15px] font-semibold text-auth-text"
        >
          <Mail className="h-[18px] w-[18px] text-brand-800" aria-hidden="true" strokeWidth={2} />
          Email address
        </label>
        <input
          id={emailId}
          type="email"
          name="email"
          autoComplete="email"
          placeholder="Enter your email"
          value={email}
          onChange={(event) => setEmail(event.target.value)}
          aria-invalid={Boolean(emailError)}
          aria-describedby={emailError ? `${emailId}-error` : undefined}
          className="h-[52px] w-full rounded-[14px] border border-auth-border bg-auth-field px-[18px] text-base font-medium text-auth-text outline-none placeholder:font-normal placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.18)]"
        />
        {emailError ? (
          <p
            id={`${emailId}-error`}
            role="alert"
            className="mt-1.5 flex items-center gap-1.5 text-[13px] text-auth-danger"
          >
            <AlertCircle className="h-3.5 w-3.5 shrink-0" aria-hidden="true" />
            {emailError}
          </p>
        ) : null}
      </div>

      <div className="mt-4">
        <PasswordInput value={password} onChange={setPassword} error={passwordError} />
      </div>

      <div className="mt-3.5 flex items-center justify-between gap-3 text-sm">
        <label className="flex cursor-pointer items-center gap-2.5 font-medium text-auth-text">
          <span className="relative inline-grid h-[22px] w-[22px] shrink-0">
            <input
              type="checkbox"
              checked={remember}
              onChange={(event) => setRemember(event.target.checked)}
              className="peer absolute inset-0 z-10 cursor-pointer opacity-0"
            />
            <span className="col-start-1 row-start-1 h-[22px] w-[22px] rounded-[6px] border-2 border-brand-800 bg-white peer-checked:bg-brand-800 peer-focus-visible:ring-2 peer-focus-visible:ring-brand-600/40" />
            <svg
              viewBox="0 0 16 16"
              className="pointer-events-none col-start-1 row-start-1 m-auto h-3.5 w-3.5 text-white opacity-0 peer-checked:opacity-100"
              fill="none"
              stroke="currentColor"
              strokeWidth="2.4"
              aria-hidden="true"
            >
              <path d="M3.5 8.2 6.4 11 12.5 4.5" />
            </svg>
          </span>
          Remember me
        </label>
        <Link
          href="/forgot-password"
          className="font-semibold text-brand-800 underline decoration-brand-800 underline-offset-2 hover:text-brand-950 focus-visible:rounded focus-visible:ring-2 focus-visible:ring-brand-600/40 focus-visible:outline-none"
        >
          Forgot password?
        </Link>
      </div>

      <button
        type="submit"
        disabled={isPending}
        className="mt-5 flex h-[52px] w-full items-center justify-center gap-2.5 rounded-[14px] bg-[linear-gradient(180deg,var(--brand-800)_0%,var(--brand-600)_100%)] text-lg font-bold text-white shadow-[0_10px_24px_rgba(8,122,58,0.3)] transition-[transform,filter] hover:-translate-y-px hover:brightness-105 active:scale-[0.99] focus-visible:ring-4 focus-visible:ring-[rgba(22,163,74,0.25)] focus-visible:outline-none disabled:cursor-not-allowed disabled:opacity-80 disabled:hover:translate-y-0"
      >
        {isPending ? (
          <>
            <Loader2 className="h-5 w-5 animate-spin" aria-hidden="true" />
            Signing in…
          </>
        ) : (
          <>
            <LogIn className="h-5 w-5" aria-hidden="true" />
            Login
          </>
        )}
      </button>

      <div className="mt-5 flex items-center gap-4 text-sm text-auth-muted">
        <span className="h-px flex-1 bg-auth-border" />
        or
        <span className="h-px flex-1 bg-auth-border" />
      </div>

      <p className="mt-4 text-center text-sm text-auth-muted">
        Don&apos;t have an account?{" "}
        <Link
          href="/register"
          className="font-bold text-brand-800 hover:text-brand-950 focus-visible:rounded focus-visible:ring-2 focus-visible:ring-brand-600/40 focus-visible:outline-none"
        >
          Register
        </Link>
      </p>
    </form>
  );
}
