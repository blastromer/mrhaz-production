import { AuthShell } from "@/components/auth/AuthShell";
import { RegisterForm } from "@/components/auth/register-form";

export default function RegisterPage() {
  return (
    <AuthShell
      wide
      scrollable
      brandTitle="Join"
      brandHighlight="MR. HAZ"
      brandTagline="Create your system account to manage lending with clarity."
    >
      <h1 className="text-center text-[clamp(1.75rem,2.6vw,2rem)] font-extrabold tracking-tight text-brand-800 lg:text-[2rem]">
        Create account
      </h1>
      <p className="mt-2 text-center text-[15px] leading-relaxed text-auth-muted">
        Register your system user account for
        <span className="mt-0.5 block font-bold text-auth-text">MR. HAZ.</span>
      </p>
      <RegisterForm />
    </AuthShell>
  );
}
