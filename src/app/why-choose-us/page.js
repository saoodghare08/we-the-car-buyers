import Image from "next/image";
import Link from "next/link";
import { ArrowRight, CheckCircle2 } from "lucide-react";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import PageHero from "@/components/PageHero";
import PageCtaStrip from "@/components/PageCtaStrip";
import { WHY_CHOOSE_PAGE_DATA } from "@/data/sitePagesData";
import loungeImage from "../../../public/images/inspection-lounge.jpg";

export const metadata = {
  title: "Trusted Premium Car Buyers Dubai | Why Choose We The Car Buyers",
  description:
    "Discover why thousands of UAE drivers choose WeTheCarBuyers.com—free 20-minute inspection, fair market pricing, bank loan clearance, and instant payout.",
};

export default function WhyChooseUsPage() {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />

      <main className="flex-1">
        <PageHero
          eyebrow={WHY_CHOOSE_PAGE_DATA.eyebrow}
          title={WHY_CHOOSE_PAGE_DATA.heading}
          subtitle={WHY_CHOOSE_PAGE_DATA.subheading}
          breadcrumbs={[{ label: "Why Choose Us" }]}
          actions={
            <>
              <Link
                href="/sell-your-car"
                className="inline-flex items-center gap-2 bg-[#9C2F2A] hover:bg-[#822420] text-white font-bold text-[14px] px-6 py-3.25 rounded-lg transition-colors"
              >
                <span>Sell Your Car</span>
                <ArrowRight className="w-4 h-4" />
              </Link>
              <Link
                href="/contact-us"
                className="inline-flex items-center gap-2 bg-white/10 hover:bg-white/15 border border-white/15 text-white font-semibold text-[14px] px-5 py-3.25 rounded-lg transition-colors"
              >
                <span>Contact Us</span>
              </Link>
            </>
          }
        />

        {/* Mission & Facility Split */}
        <section className="py-16 sm:py-20 border-b border-[#E6E5E1] bg-white">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8 grid grid-cols-1 lg:grid-cols-12 gap-12 items-center">
            <div className="lg:col-span-6 space-y-5">
              <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A]">
                Simplicity, Integrity &amp; Fair Value
              </span>
              <h2 className="text-[28px] sm:text-[34px] font-extrabold text-[#111317] tracking-tight leading-tight">
                Transforming the car-selling experience across Dubai &amp; the
                UAE
              </h2>
              {WHY_CHOOSE_PAGE_DATA.missionParagraphs.map((para) => (
                <p
                  key={para.slice(0, 24)}
                  className="text-[15px] text-[#4B5563] leading-relaxed"
                >
                  {para}
                </p>
              ))}
            </div>

            <div className="lg:col-span-6">
              <div className="relative aspect-16/11 rounded-2xl overflow-hidden border border-[#E4E3DE] shadow-[0_14px_34px_-12px_rgba(17,19,23,0.14)]">
                <Image
                  src={loungeImage}
                  alt="We The Car Buyers Dubai inspection and customer lounge"
                  fill
                  sizes="(max-width: 1024px) 100vw, 50vw"
                  className="object-cover"
                />
              </div>
            </div>
          </div>
        </section>

        {/* 7 Core Differentiators Ledger */}
        <section className="py-16 sm:py-20 bg-[#F8F7F5] border-b border-[#E6E5E1]">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
            <div className="max-w-2xl mb-10">
              <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A] mb-2">
                What Sets Us Apart From The Competition
              </span>
              <h2 className="text-[27px] sm:text-[33px] font-extrabold text-[#111317] tracking-tight">
                7 Guarantees Every Seller Receives
              </h2>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-5">
              {WHY_CHOOSE_PAGE_DATA.sevenPromises.map((item) => (
                <div
                  key={item.code}
                  className="rounded-xl bg-white border border-[#E4E3DE] p-6 flex items-start gap-4"
                >
                  <span className="font-mono text-[12.5px] font-bold text-[#9C2F2A] bg-[#FDF6F5] border border-[#9C2F2A]/20 rounded-md px-2.5 py-1 shrink-0 mt-0.5 tabular-nums">
                    {item.code}
                  </span>
                  <div>
                    <h3 className="text-[16px] font-bold text-[#111317]">
                      {item.title}
                    </h3>
                    <p className="mt-1.5 text-[14px] text-[#4B5563] leading-relaxed">
                      {item.detail}
                    </p>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </section>

        {/* Side-by-Side UAE Selling Method Comparison Table */}
        <section className="py-16 sm:py-20 bg-white">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
            <div className="max-w-2xl mb-9">
              <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A] mb-2">
                Side-By-Side Comparison
              </span>
              <h2 className="text-[27px] sm:text-[32px] font-extrabold text-[#111317] tracking-tight">
                We The Car Buyers vs. Traditional Selling Methods
              </h2>
            </div>

            <div className="overflow-x-auto rounded-2xl border border-[#E4E3DE]">
              <table className="w-full text-left border-collapse min-w-170">
                <thead>
                  <tr className="bg-[#111317] text-white text-[13px]">
                    <th className="py-4 px-5 font-bold">Comparison Factor</th>
                    <th className="py-4 px-5 font-bold text-[#F26B64]">
                      We The Car Buyers
                    </th>
                    <th className="py-4 px-5 font-semibold text-white/75">
                      Private Classifieds
                    </th>
                    <th className="py-4 px-5 font-semibold text-white/75">
                      Dealership Trade-In
                    </th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-[#ECEBE7] text-[13.5px]">
                  {WHY_CHOOSE_PAGE_DATA.comparisonRows.map((row) => (
                    <tr key={row.criteria} className="bg-white">
                      <td className="py-4 px-5 font-bold text-[#111317]">
                        {row.criteria}
                      </td>
                      <td className="py-4 px-5 font-semibold text-[#111317] bg-[#FDF6F5]/60">
                        <span className="inline-flex items-center gap-1.5">
                          <CheckCircle2 className="w-4 h-4 text-[#9C2F2A] shrink-0" />
                          {row.wtcb}
                        </span>
                      </td>
                      <td className="py-4 px-5 text-[#4B5563]">
                        {row.privateAds}
                      </td>
                      <td className="py-4 px-5 text-[#4B5563]">
                        {row.dealerTrade}
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>
        </section>

        <PageCtaStrip />
      </main>

      <Footer />
    </div>
  );
}

