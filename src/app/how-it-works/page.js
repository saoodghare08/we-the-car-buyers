import { Suspense } from "react";
import { connection } from "next/server";
import Link from "next/link";
import { ArrowRight, Banknote, Building2, Check, FileCheck2, Phone } from "lucide-react";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import PageHero from "@/components/PageHero";
import PageCtaStrip from "@/components/PageCtaStrip";
import { HOW_IT_WORKS_DATA } from "@/data/sitePagesData";
import { getBusinessContactSettings } from "@/lib/repositories/settingsRepo";

async function LiveHowItWorksPhoneAndDocs() {
  await connection();
  const contact = await getBusinessContactSettings();

  return (
    <>
      <div className="lg:col-span-7 space-y-5">
        <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A]">
          Flexible Same-Day Settlement
        </span>
        <h2 className="text-[28px] sm:text-[34px] font-extrabold text-[#111317] tracking-tight">
          {HOW_IT_WORKS_DATA.paymentSection.title}
        </h2>

        {HOW_IT_WORKS_DATA.paymentSection.paragraphs.map((para) => (
          <p
            key={para.slice(0, 20)}
            className="text-[15px] text-[#4B5563] leading-relaxed"
          >
            {para}
          </p>
        ))}

        <div className="pt-2 grid grid-cols-1 sm:grid-cols-2 gap-4">
          <div className="rounded-xl bg-white border border-[#E4E3DE] p-5">
            <Banknote className="w-6 h-6 text-[#9C2F2A] mb-2.5" />
            <h3 className="text-[16px] font-bold text-[#111317]">
              Instant Cash on the Spot
            </h3>
            <p className="mt-1 text-[13.5px] text-[#4B5563]">
              Walk out of our Al Quoz office with the full agreed cash sum
              immediately upon signing.
            </p>
          </div>

          <div className="rounded-xl bg-white border border-[#E4E3DE] p-5">
            <Building2 className="w-6 h-6 text-[#9C2F2A] mb-2.5" />
            <h3 className="text-[16px] font-bold text-[#111317]">
              Direct UAE Bank Transfer
            </h3>
            <p className="mt-1 text-[13.5px] text-[#4B5563]">
              Prefer electronic transfer? Provide your UAE IBAN and we initiate
              transfer right away.
            </p>
          </div>
        </div>

        <div className="pt-3 flex flex-wrap items-center gap-5 text-[14px]">
          <Link
            href="/frequently-asked-questions"
            className="font-bold text-[#9C2F2A] underline underline-offset-4 hover:text-[#7A221E]"
          >
            Check our FAQs page
          </Link>
          <a
            href={contact.primaryPhoneHref}
            className="inline-flex items-center gap-1.5 font-semibold text-[#111317] hover:text-[#9C2F2A] tabular-nums"
          >
            <Phone className="w-4 h-4 text-[#9C2F2A]" />
            <span>Call {contact.primaryPhone}</span>
          </a>
        </div>
      </div>

      {/* Right: Document Checklist */}
      <div className="lg:col-span-5">
        <div className="rounded-2xl bg-white border border-[#E4E3DE] p-6 sm:p-7 shadow-[0_8px_26px_-10px_rgba(17,19,23,0.08)]">
          <div className="flex items-center gap-2.5 pb-4 border-b border-[#ECEBE7]">
            <FileCheck2 className="w-5 h-5 text-[#9C2F2A]" />
            <h3 className="text-[16.5px] font-bold text-[#111317]">
              Bring These to Seal the Deal on the Spot
            </h3>
          </div>
          <ul className="mt-4 space-y-3">
            {(contact.requiredDocuments || []).map((doc) => (
              <li
                key={doc}
                className="flex items-start gap-3 text-[13.5px] text-[#374151]"
              >
                <span className="w-5 h-5 rounded-full bg-[#FDF6F5] border border-[#9C2F2A]/30 text-[#9C2F2A] inline-flex items-center justify-center shrink-0 mt-0.5">
                  <Check className="w-3 h-3 stroke-[2.5]" />
                </span>
                <span>{doc}</span>
              </li>
            ))}
          </ul>
        </div>
      </div>
    </>
  );
}

export const metadata = {
  title: "Quick Car Selling in Dubai Made Easy | How It Works | We The Car Buyers",
  description:
    "Learn how our 20-minute car selling process works in Dubai: fill the online form, complete a free inspection, and receive instant cash or bank transfer.",
};

export default function HowItWorksPage() {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />

      <main className="flex-1">
        <PageHero
          eyebrow={HOW_IT_WORKS_DATA.eyebrow}
          title={HOW_IT_WORKS_DATA.heading}
          subtitle={HOW_IT_WORKS_DATA.subheading}
          breadcrumbs={[{ label: "How It Works" }]}
          actions={
            <Link
              href="/sell-your-car"
              className="inline-flex items-center gap-2 bg-[#9C2F2A] hover:bg-[#822420] text-white font-bold text-[14px] px-6 py-3.25 rounded-lg transition-colors"
            >
              <span>Start Free Online Form</span>
              <ArrowRight className="w-4 h-4" />
            </Link>
          }
        />

        {/* 3 Detailed Steps */}
        <section className="py-16 sm:py-20 bg-white border-b border-[#E6E5E1]">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8 space-y-6">
            {HOW_IT_WORKS_DATA.detailedSteps.map((step) => (
              <div
                key={step.number}
                className="rounded-2xl bg-[#F8F7F5] border border-[#E4E3DE] p-6 sm:p-8 lg:p-10 grid grid-cols-1 lg:grid-cols-12 gap-6 items-center"
              >
                <div className="lg:col-span-3 flex items-center gap-4">
                  <span className="w-14 h-14 rounded-2xl bg-[#9C2F2A] text-white font-mono text-[20px] font-extrabold flex items-center justify-center shrink-0 tabular-nums">
                    {step.number}
                  </span>
                  <div>
                    <span className="inline-block text-[11px] font-mono font-semibold uppercase tracking-wider text-[#9C2F2A]">
                      {step.badge}
                    </span>
                    <h2 className="text-[20px] sm:text-[22px] font-extrabold text-[#111317] leading-snug">
                      {step.title}
                    </h2>
                  </div>
                </div>

                <div className="lg:col-span-9 space-y-3">
                  <p className="text-[15px] text-[#374151] leading-relaxed">
                    {step.description}
                  </p>
                  <p className="text-[13px] font-medium text-[#64748B] bg-white border border-[#E5E4DF] rounded-lg px-4 py-2.5 inline-block">
                    <strong className="text-[#111317]">Pro Tip:</strong>{" "}
                    {step.tip}
                  </p>
                </div>
              </div>
            ))}
          </div>
        </section>

        {/* Payment As You Want It + Documents Checklist */}
        <section className="py-16 sm:py-20 bg-[#F2F1EE]">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8 grid grid-cols-1 lg:grid-cols-12 gap-10 items-start">
            {/* Left: Payment Flexibility */}
            <Suspense
              fallback={
                <div className="lg:col-span-12 py-8 text-center text-[14px] text-[#64748B]">
                  Loading settlement options &amp; document checklist...
                </div>
              }
            >
              <LiveHowItWorksPhoneAndDocs />
            </Suspense>
          </div>
        </section>

        <PageCtaStrip />
      </main>

      <Footer />
    </div>
  );
}

