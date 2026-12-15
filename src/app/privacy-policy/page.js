import { Suspense } from "react";
import { connection } from "next/server";
import Link from "next/link";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import PageHero from "@/components/PageHero";
import PageCtaStrip from "@/components/PageCtaStrip";
import { PRIVACY_SECTIONS } from "@/data/sitePagesData";
import { getBusinessContactSettings } from "@/lib/repositories/settingsRepo";

async function LivePrivacyFooterCard() {
  await connection();
  const contact = await getBusinessContactSettings();
  return (
    <div className="rounded-2xl bg-[#111317] text-white p-6 sm:p-8 flex flex-col sm:flex-row sm:items-center justify-between gap-4">
      <div>
        <div className="text-[15px] font-bold">
          Data Protection Inquiries — {contact.email}
        </div>
        <a
          href={contact.googleMapsUrl}
          target="_blank"
          rel="noopener noreferrer"
          className="mt-1 inline-block text-[13px] text-white/70 hover:text-white whitespace-pre-line underline-offset-4 hover:underline transition-colors"
        >
          {contact.addressFull}
        </a>
      </div>
      <Link
        href="/terms-conditions"
        className="text-[13.5px] font-semibold text-[#F26B64] hover:text-white underline underline-offset-4 shrink-0"
      >
        View Terms &amp; Conditions →
      </Link>
    </div>
  );
}

export const metadata = {
  title: "Privacy Policy | We The Car Buyers Dubai",
  description:
    "Learn how WeTheCarBuyers.com collects, safeguards, and processes personal information across our online valuation and Dubai car buying services.",
};

export default function PrivacyPolicyPage() {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />

      <main className="flex-1">
        <PageHero
          eyebrow="Data Protection & Transparency • UAE"
          title="Privacy Policy"
          subtitle="How WeTheCarBuyers.com utilizes and safeguards information provided when requesting car valuations, booking inspections, or contacting our Dubai office."
          breadcrumbs={[{ label: "Privacy Policy" }]}
        />

        <section className="py-16 sm:py-20 bg-[#F8F7F5]">
          <div className="max-w-260 mx-auto px-4 sm:px-6 lg:px-8 space-y-6">
            {PRIVACY_SECTIONS.map((sec) => (
              <article
                key={sec.number}
                className="rounded-2xl bg-white border border-[#E4E3DE] p-6 sm:p-8"
              >
                <div className="flex items-center gap-3 pb-3 border-b border-[#F0EFEA]">
                  <span className="font-mono text-[12.5px] font-bold text-[#9C2F2A] bg-[#FDF6F5] border border-[#9C2F2A]/20 rounded-md px-2.5 py-1 tabular-nums">
                    0{sec.number}
                  </span>
                  <h2 className="text-[19px] sm:text-[21px] font-extrabold text-[#111317]">
                    {sec.title}
                  </h2>
                </div>

                {sec.paragraphs && (
                  <div className="mt-4 space-y-3 text-[14.5px] text-[#374151] leading-relaxed">
                    {sec.paragraphs.map((p) => (
                      <p key={p.slice(0, 24)}>{p}</p>
                    ))}
                  </div>
                )}

                {sec.bullets && (
                  <ul className="mt-4 space-y-2 text-[14px] text-[#374151]">
                    {sec.bullets.map((b) => (
                      <li key={b.slice(0, 24)} className="flex items-start gap-2.5">
                        <span className="w-1.5 h-1.5 rounded-full bg-[#9C2F2A] mt-2 shrink-0" />
                        <span>{b}</span>
                      </li>
                    ))}
                  </ul>
                )}
              </article>
            ))}

            <Suspense fallback={null}>
              <LivePrivacyFooterCard />
            </Suspense>
          </div>
        </section>

        <PageCtaStrip />
      </main>

      <Footer />
    </div>
  );
}

