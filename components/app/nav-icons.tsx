import {
  BarChart3,
  Calculator,
  FileText,
  HandCoins,
  Layers3,
  LayoutDashboard,
  PlusCircle,
  UserRoundCog,
  Users,
  Wallet,
} from "lucide-react";
import type { AppNavItem } from "@/components/app/nav";

export function NavIcon({
  name,
  className = "h-5 w-5",
}: {
  name: AppNavItem["icon"];
  className?: string;
}) {
  const props = { className, "aria-hidden": true as const, strokeWidth: 2 };

  switch (name) {
    case "dashboard":
      return <LayoutDashboard {...props} />;
    case "new":
      return <PlusCircle {...props} />;
    case "borrowers":
      return <Users {...props} />;
    case "accounts":
      return <Layers3 {...props} />;
    case "loans":
      return <FileText {...props} />;
    case "collections":
      return <HandCoins {...props} />;
    case "collectors":
      return <UserRoundCog {...props} />;
    case "reports":
      return <BarChart3 {...props} />;
    case "finance":
      return <Wallet {...props} />;
    case "accounting":
      return <Calculator {...props} />;
    default:
      return <LayoutDashboard {...props} />;
  }
}
