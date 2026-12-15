import { Suspense } from "react";
import { connection } from "next/server";
import Link from "next/link";
import { Phone, Star, CheckCircle2, ArrowRight } from "lucide-react";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import PageHero from "@/components/PageHero";
import ValuationBar from "@/components/ValuationBar";
import TrustBar from "@/components/TrustBar";
import FaqAccordionList from "@/components/FaqAccordionList";
import PageCtaStrip from "@/components/PageCtaStrip";
import { SELL_YOUR_CAR_DATA } from "@/data/sitePagesData";
import { getSellPageFaqs } from "@/lib/repositories/faqsRepo";
import { getBusinessContactSettings } from "@/lib/repositories/settingsRepo";

async function LiveCallToSellAction() {
  await connection();
  const contact = await getBusinessContactSettings();
  return (
    <a
      href={contact.primaryPhoneHref}
      className="inline-flex items-center gap-2 bg-white/10 hover:bg-white/15 border border-white/15 text-white text-[14px] font-semibold px-5 py-3 rounded-lg transition-colors tabular-nums"
    >
      <Phone className="w-4 h-4 text-[#E04840]" />
      <span>Call to Sell: {contact.primaryPhone}</span>
    </a>
  );
}

async function LiveSellPageFaqs() {
  await connection();
  const faqs = await getSellPageFaqs(8);
  return <FaqAccordionList items={faqs} />;
}

export const metadata = {
  title: "Sell Used Car in Dubai for Instant Cash | We The Car Buyers",
  description:
    "Looking to sell your used car in Dubai? We The Car Buyers offers free 20-minute valuation, RTA transfer, and instant cash or bank payment on the spot.",
};

export default function SellYourCarPage() {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />

      <main className="flex-1">
        <PageHero
          eyebrow={SELL_YOUR_CAR_DATA.eyebrow}
          title={SELL_YOUR_CAR_DATA.heading}
          subtitle={SELL_YOUR_CAR_DATA.subheading}
          breadcrumbs={[{ label: "Sell Your Car" }]}
          extraBottomSpace
          actions={
            <Suspense
              fallback={
                <span className="inline-flex items-center gap-2 bg-white/10 border border-white/15 text-white text-[14px] font-semibold px-5 py-3 rounded-lg">
                  <Phone className="w-4 h-4 text-[#E04840]" />
                  <span>Call Valuation Desk</span>
                </span>
              }
            >
              <LiveCallToSellAction />
            </Suspense>
          }
        />

        {/* Live Overlapping Valuation Bar + 4-Pillar Trust Strip */}
        <section
          aria-label="Schedule Your Car Valuation"
          className="bg-[#F8F7F5] border-b border-[#E6E5E1]"
        >
          <ValuationBar />
          <TrustBar />
        </section>

        {/* Intro & 3-Step Selling Ledger */}
        <section className="py-16 sm:py-20 border-b border-[#E6E5E1] bg-white">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
            <div className="max-w-3xl">
              <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A] mb-2">
                Direct Cash Car Buyers • Dubai
              </span>
              <h2 className="text-[28px] sm:text-[34px] font-extrabold text-[#111317] tracking-tight leading-tight">
                {SELL_YOUR_CAR_DATA.introTitle}
              </h2>
              <p className="mt-4 text-[15px] sm:text-[15.5px] text-[#4B5563] leading-relaxed">
                {SELL_YOUR_CAR_DATA.introBody}
              </p>
            </div>

            <div className="mt-12 grid grid-cols-1 md:grid-cols-3 gap-6">
              {SELL_YOUR_CAR_DATA.threeSteps.map((item) => (
                <div
                  key={item.step}
                  className="rounded-2xl bg-[#F8F7F5] border border-[#E4E3DE] p-6 sm:p-7 flex flex-col justify-between"
                >
                  <div>
                    <span className="inline-flex items-center justify-center font-mono text-[13px] font-bold text-white bg-[#9C2F2A] rounded-md px-3 py-1 tabular-nums">
                      Step {item.step}
                    </span>
                    <h3 className="mt-4 text-[18px] font-bold text-[#111317] leading-snug">
                      {item.title}
                    </h3>
                    <p className="mt-2.5 text-[14px] text-[#4B5563] leading-relaxed">
                      {item.description}
                    </p>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </section>

        {/* 6 Commitments Grid */}
        <section className="py-16 sm:py-20 bg-[#F2F1EE] border-b border-[#E5E4DF]">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
            <div className="max-w-2xl">
              <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A] mb-2">
                Our Commitment To You
              </span>
              <h2 className="text-[27px] sm:text-[33px] font-extrabold text-[#111317] tracking-tight">
                Sell Used Cars in Dubai With a Trusted Partner
              </h2>
              <p className="mt-2.5 text-[14.5px] text-[#4B5563] leading-relaxed">
                Forget the uncertainty of private classifieds. When you sell
                with WeTheCarBuyers, every step is structured around speed,
                fair market value, and legal clarity.
              </p>
            </div>

            <div className="mt-10 grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5">
              {SELL_YOUR_CAR_DATA.commitments.map((item) => (
                <div
                  key={item.code}
                  className="rounded-xl bg-white border border-[#E4E3DE] p-6"
                >
                  <span className="font-mono text-[12px] font-bold text-[#9C2F2A] bg-[#FDF6F5] border border-[#9C2F2A]/20 rounded px-2.5 py-0.5 tabular-nums">
                    {item.code}
                  </span>
                  <h3 className="mt-3.5 text-[16.5px] font-bold text-[#111317]">
                    {item.title}
                  </h3>
                  <p className="mt-1.5 text-[13.5px] text-[#4B5563] leading-relaxed">
                    {item.description}
                  </p>
                </div>
              ))}
            </div>
          </div>
        </section>

        {/* Verified Seller Quotes from Live Page */}
        <section className="py-16 sm:py-20 bg-[#111317] text-white border-b border-white/10">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
            <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4 pb-9 border-b border-white/10">
              <div>
                <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#E04840] mb-2">
                  Verified Feedback
                </span>
                <h2 className="text-[27px] sm:text-[32px] font-extrabold tracking-tight">
                  Hear From Our Happy Car Sellers
                </h2>
              </div>
              <Link
                href="/see-and-add-reviews"
                className="inline-flex items-center gap-1.5 text-[13.5px] font-semibold text-[#F26B64] hover:text-white transition-colors"
              >
                <span>Read &amp; add customer reviews</span>
                <ArrowRight className="w-4 h-4" />
              </Link>
            </div>

            <div className="mt-9 grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
              {SELL_YOUR_CAR_DATA.sellerQuotes.map((rev) => (
                <article
                  key={rev.name}
                  className="rounded-xl bg-[#181B21] border border-white/10 p-6 flex flex-col justify-between"
                >
                  <div>
                    <div className="flex items-center gap-1 text-[#E04840] mb-3">
                      {Array.from({ length: 5 }).map((_, i) => (
                        <Star
                          key={i}
                          className="w-3.75 h-3.75 fill-[#E04840] text-[#E04840]"
                        />
                      ))}
                    </div>
                    <p className="text-[14px] text-white/85 leading-relaxed">
                      &ldquo;{rev.quote}&rdquo;
                    </p>
                  </div>
                  <div className="mt-5 pt-3.5 border-t border-white/10 flex items-center justify-between">
                    <div>
                      <div className="text-[13.5px] font-bold text-white">
                        {rev.name}
                      </div>
                      <div className="text-[11.5px] text-white/55">
                        {rev.role}
                      </div>
                    </div>
                    <CheckCircle2 className="w-4 h-4 text-emerald-400 shrink-0" />
                  </div>
                </article>
              ))}
            </div>
          </div>
        </section>

        {/* Page FAQs */}
        <section className="py-16 sm:py-20 bg-[#F8F7F5]">
          <div className="max-w-250 mx-auto px-4 sm:px-6 lg:px-8">
            <div className="text-center mb-10">
              <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A] mb-2">
                Seller Questions
              </span>
              <h2 className="text-[27px] sm:text-[32px] font-extrabold text-[#111317] tracking-tight">
                Frequently Asked Questions About Selling Your Car
              </h2>
            </div>

            <Suspense
              fallback={<FaqAccordionList items={SELL_YOUR_CAR_DATA.pageFaqs} />}
            >
              <LiveSellPageFaqs />
            </Suspense>
          </div>
        </section>

        <PageCtaStrip />
      </main>

      <Footer />
    </div>
  );
}

