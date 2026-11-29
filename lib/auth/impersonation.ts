import "server-only";
import { cookies } from "next/headers";

export const IMPERSONATOR_COOKIE = "mrhaz_impersonator_session";

export type ImpersonatorSession = {
  access_token: string;
  refresh_token: string;
  adminName: string;
  adminEmail: string | null;
};

export async function getImpersonatorSession(): Promise<ImpersonatorSession | null> {
  const jar = await cookies();
  const raw = jar.get(IMPERSONATOR_COOKIE)?.value;
  if (!raw) return null;
  try {
    const parsed = JSON.parse(raw) as ImpersonatorSession;
    if (!parsed?.access_token || !parsed?.refresh_token) return null;
    return parsed;
  } catch {
    return null;
  }
}

export async function setImpersonatorSession(session: ImpersonatorSession) {
  const jar = await cookies();
  jar.set(IMPERSONATOR_COOKIE, JSON.stringify(session), {
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production",
    path: "/",
    maxAge: 60 * 60 * 8,
  });
}

export async function clearImpersonatorSession() {
  const jar = await cookies();
  jar.delete(IMPERSONATOR_COOKIE);
}

export async function isImpersonatingCollector() {
  return Boolean(await getImpersonatorSession());
}
