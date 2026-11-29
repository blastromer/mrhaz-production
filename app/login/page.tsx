import { AuthShell } from "@/components/auth/AuthShell";
import { LoginForm } from "@/components/auth/login-form";

export default function LoginPage() {
  return (
    <AuthShell>
      <h1 className="text-center text-[clamp(1.75rem,2.6vw,2rem)] font-extrabold tracking-tight text-brand-800 lg:text-[2rem]">
        Sign in
      </h1>
      <p className="mt-2 text-center text-[15px] leading-relaxed text-auth-muted">
        Enter your account details to continue to
        <span className="mt-0.5 block font-bold text-auth-text">MR. HAZ.</span>
      </p>
      <LoginForm />
    </AuthShell>
  );
}
