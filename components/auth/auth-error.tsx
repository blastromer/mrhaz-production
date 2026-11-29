export function AuthError({ message }: { message: string }) {
  if (!message) return null;

  return (
    <div
      role="alert"
      className="mt-5 flex items-start gap-2.5 rounded-xl border border-[#FECACA] bg-[#FFF4F4] px-3.5 py-3 text-sm text-[#B91C1C]"
    >
      {/* eslint-disable-next-line @next/next/no-img-element */}
      <img src="/assets/mr-haz/ui/error.svg" alt="" className="mt-0.5 h-5 w-5 shrink-0" />
      <p>{message}</p>
    </div>
  );
}
