"use client";

import { Eye, EyeOff, Lock, AlertCircle } from "lucide-react";
import { useId, useState } from "react";

type PasswordInputProps = {
  name?: string;
  label?: string;
  placeholder?: string;
  autoComplete?: string;
  error?: string;
  value: string;
  onChange: (value: string) => void;
  required?: boolean;
};

export function PasswordInput({
  name = "password",
  label = "Password",
  placeholder = "Enter your password",
  autoComplete = "current-password",
  error,
  value,
  onChange,
  required = true,
}: PasswordInputProps) {
  const id = useId();
  const [show, setShow] = useState(false);

  return (
    <div>
      <label
        htmlFor={id}
        className="mb-2 flex items-center gap-2 text-[15px] font-semibold text-auth-text"
      >
        <Lock className="h-[18px] w-[18px] text-brand-800" aria-hidden="true" strokeWidth={2} />
        {label}
      </label>
      <div className="relative">
        <input
          id={id}
          name={name}
          type={show ? "text" : "password"}
          required={required}
          autoComplete={autoComplete}
          placeholder={placeholder}
          value={value}
          onChange={(event) => onChange(event.target.value)}
          aria-invalid={Boolean(error)}
          aria-describedby={error ? `${id}-error` : undefined}
          className="h-[52px] w-full rounded-[14px] border border-auth-border bg-auth-field px-[18px] pr-12 text-base font-medium text-auth-text outline-none placeholder:font-normal placeholder:text-auth-muted/70 focus:border-brand-600 focus:ring-4 focus:ring-[rgba(22,163,74,0.18)] focus-visible:border-brand-600"
        />
        <button
          type="button"
          className="absolute top-1/2 right-3.5 -translate-y-1/2 rounded-md p-1 text-auth-muted hover:text-auth-text focus-visible:ring-2 focus-visible:ring-brand-600/40 focus-visible:outline-none"
          aria-label={show ? "Hide password" : "Show password"}
          aria-pressed={show}
          onClick={() => setShow((current) => !current)}
        >
          {show ? (
            <EyeOff className="h-5 w-5" aria-hidden="true" />
          ) : (
            <Eye className="h-5 w-5" aria-hidden="true" />
          )}
        </button>
      </div>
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
