import { Features } from "@/components/marketing/features";
import { Header } from "@/components/marketing/header";
import { Hero } from "@/components/marketing/hero";
import { Benefits, Faq, Pricing, SiteFooter } from "@/components/marketing/rest";

export default function HomePage() {
  return (
    <>
      <Header />
      <main>
        <Hero />
        <Features />
        <Benefits />
        <Pricing />
        <Faq />
      </main>
      <SiteFooter />
    </>
  );
}
