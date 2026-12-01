export type AppRoleCode =
  | "super_admin"
  | "admin"
  | "manager"
  | "collector"
  | "accountant"
  | "viewer";

export type CurrentProfile = {
  id: string;
  email: string | null;
  firstName: string | null;
  lastName: string | null;
  fullName: string;
  phone: string | null;
  avatarUrl: string | null;
  roleCode: AppRoleCode | null;
  roleName: string | null;
  isActive: boolean;
};

export const ADMIN_ROLES = new Set<AppRoleCode>(["super_admin", "admin"]);

export function roleLabel(code: AppRoleCode | null | undefined) {
  if (code === "super_admin") return "Super Admin";
  if (code === "admin") return "Administrator";
  if (code === "manager") return "Manager";
  if (code === "collector") return "Collector";
  if (code === "accountant") return "Accountant";
  if (code === "viewer") return "Viewer";
  return "User";
}

export function firstNameFromProfile(profile: CurrentProfile) {
  if (profile.firstName?.trim()) return profile.firstName.trim();
  const first = profile.fullName.trim().split(/\s+/)[0];
  return first || "there";
}

/** Default landing path after login / logo home for each role. */
export function homePathForRole(roleCode: AppRoleCode | null | undefined) {
  if (roleCode === "collector") return "/collections";
  return "/dashboard";
}
