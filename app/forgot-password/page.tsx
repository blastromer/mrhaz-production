"use client";

import Link from "next/link";
import { useState } from "react";
import { AuthFrame } from "@/components/auth/auth-frame";

export default function ForgotPasswordPage() {
  const [message, setMessage] = useState("");

  return (
    <AuthFrame>
      <h1 className="text-center text-4xl font-extrabold tracking-tight text-[#146b32]">Reset password</h1>
      <p className="mt-2 text-center text-sm text-neutral-500">
        Enter the email for your MR. HAZ account.
      </p>
      <form
        className="mt-8"
        onSubmit={(event) => {
          event.preventDefault();
          setMessage("Password reset is not connected yet.");
        }}
      >
        <label className="block text-sm font-semibold text-[#1f2933]">
          Email address
          <input
            type="email"
            name="email"
            required
            autoComplete="email"
            placeholder="Enter your email"
            className="mt-2 w-full rounded-lg border border-[#d5dbe3] px-3 py-3 text-sm font-medium outline-none placeholder:text-neutral-400 focus:border-[#16a34a] focus:ring-4 focus:ring-[#16a34a]/15"
          />
        </label>
        <button
          type="submit"
          className="mt-6 w-full rounded-lg bg-gradient-to-b from-[#22a84a] to-[#128a38] py-3.5 text-base font-bold text-white"
        >
          Send reset link
        </button>
        {message ? (
          <p className="mt-3 text-center text-sm text-neutral-600" role="status">
            {message}
          </p>
        ) : null}
      </form>
      <p className="mt-5 text-center text-sm">
        <Link href="/login" className="font-bold text-[#178a3c] hover:underline">
          Back to sign in
        </Link>
      </p>
    </AuthFrame>
  );
}
