import { Suspense } from "react";
import { connection } from "next/server";
import Link from "next/link";
import { Check, FileCheck2, ArrowRight } from "lucide-react";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import PageHero from "@/components/PageHero";
import FaqAccordionList from "@/components/FaqAccordionList";
import PageCtaStrip from "@/components/PageCtaStrip";
import { getPublicFaqs } from "@/lib/repositories/faqsRepo";
import { getBusinessContactSettings } from "@/lib/repositories/settingsRepo";

export const metadata = {
  title: "Frequently Asked Questions | We The Car Buyers Dubai",
  description:
    "Answers to common questions about selling your car in Dubai: 20-minute inspections, imported & non-running cars, bank loan settlement, RTA transfer, and cash payout.",
};

async function LiveFaqPageBody() {
  await connection();
  const [faqs, contact] = await Promise.all([
    getPublicFaqs(),
    getBusinessContactSettings(),
  ]);

  return (
    <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8 grid grid-cols-1 lg:grid-cols-12 gap-10 lg:gap-12 items-start">
      {/* Left: Interactive Filterable FAQ Accordion */}
      <div className="lg:col-span-8">
        <FaqAccordionList items={faqs} enableCategoryFilter />
      </div>

      {/* Right: Document Checklist + Direct Support Card */}
      <aside className="lg:col-span-4 space-y-5 lg:sticky lg:top-26">
        <div className="rounded-2xl bg-white border border-[#E4E3DE] p-6 shadow-[0_8px_24px_-10px_rgba(17,19,23,0.07)]">
          <div className="flex items-center gap-2.5 pb-4 border-b border-[#ECEBE7]">
            <FileCheck2 className="w-5 h-5 text-[#9C2F2A] shrink-0" />
            <h2 className="text-[16px] font-bold text-[#111317]">
              What to Bring to Your Appointment
            </h2>
          </div>

          <ul className="mt-4 space-y-3">
            {(contact.requiredDocuments || []).map((doc) => (
              <li
                key={doc}
                className="flex items-start gap-2.5 text-[13.5px] text-[#374151]"
              >
                <span className="w-5 h-5 rounded-full bg-[#FDF6F5] border border-[#9C2F2A]/30 text-[#9C2F2A] inline-flex items-center justify-center shrink-0 mt-0.5">
                  <Check className="w-3 h-3 stroke-[2.5]" />
                </span>
                <span>{doc}</span>
              </li>
            ))}
          </ul>
        </div>

        <div className="rounded-2xl bg-[#111317] text-white p-6 space-y-3">
          <h3 className="text-[17px] font-bold">
            Still have a specific question?
          </h3>
          <p className="text-[13.5px] text-white/75 leading-relaxed">
            Speak directly with our Al Quoz valuation &amp; RTA paperwork
            specialists 7 days a week.
          </p>
          <Link
            href="/contact-us"
            className="inline-flex items-center gap-2 bg-[#9C2F2A] hover:bg-[#822420] text-white text-[13.5px] font-bold px-5 py-2.75 rounded-lg transition-colors"
          >
            <span>Contact Our Desk</span>
            <ArrowRight className="w-4 h-4" />
          </Link>
        </div>
      </aside>
    </div>
  );
}

export default function FrequentlyAskedQuestionsPage() {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />

      <main className="flex-1">
        <PageHero
          eyebrow="Complete Seller & Buyer Knowledge Base"
          title="Frequently Asked Questions"
          subtitle="Clear answers on how our 20-minute car valuation works, selling imported or financed vehicles, authorized family sales, and instant cash payouts."
          breadcrumbs={[{ label: "FAQs" }]}
        />

        <section className="py-16 sm:py-20 bg-[#F8F7F5]">
          <Suspense
            fallback={
              <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8 py-12 text-center text-[14px] text-[#64748B]">
                Loading frequently asked questions...
              </div>
            }
          >
            <LiveFaqPageBody />
          </Suspense>
        </section>

        <PageCtaStrip />
      </main>

      <Footer />
    </div>
  );
}
