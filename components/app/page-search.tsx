"use client";

import {
  createContext,
  useContext,
  useEffect,
  useMemo,
  useState,
  type ReactNode,
} from "react";
import { usePathname } from "next/navigation";

type PageSearchValue = {
  query: string;
  setQuery: (value: string) => void;
};

const PageSearchContext = createContext<PageSearchValue | null>(null);

export function PageSearchProvider({ children }: { children: ReactNode }) {
  const pathname = usePathname();
  const [query, setQuery] = useState("");

  useEffect(() => {
    setQuery("");
  }, [pathname]);

  const value = useMemo(() => ({ query, setQuery }), [query]);

  return <PageSearchContext.Provider value={value}>{children}</PageSearchContext.Provider>;
}

export function usePageSearch() {
  const value = useContext(PageSearchContext);
  if (!value) {
    throw new Error("usePageSearch must be used inside PageSearchProvider.");
  }
  return value;
}
