import Image from "next/image";
import Link from "next/link";
import { ArrowRight, CheckCircle2 } from "lucide-react";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import PageHero from "@/components/PageHero";
import PageCtaStrip from "@/components/PageCtaStrip";
import { ABOUT_US_DATA, WHY_CHOOSE_PAGE_DATA } from "@/data/sitePagesData";
import loungeImage from "../../../public/images/inspection-lounge.jpg";

export const metadata = {
  title: "Professional Car Buying Service Dubai | About We The Car Buyers",
  description:
    "Established in 2015, We The Car Buyers is a licensed Dubai car buying service offering Al Quoz & mobile home inspections, RTA transfers, and instant cash.",
};

export default function AboutUsPage() {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />

      <main className="flex-1">
        <PageHero
          eyebrow={ABOUT_US_DATA.eyebrow}
          title={ABOUT_US_DATA.heading}
          subtitle={ABOUT_US_DATA.subheading}
          breadcrumbs={[{ label: "About Us" }]}
          actions={
            <>
              <Link
                href="/sell-your-car"
                className="inline-flex items-center gap-2 bg-[#9C2F2A] hover:bg-[#822420] text-white font-bold text-[14px] px-6 py-3.25 rounded-lg transition-colors"
              >
                <span>Book Free Valuation</span>
                <ArrowRight className="w-4 h-4" />
              </Link>
              <Link
                href="/contact-us"
                className="inline-flex items-center gap-2 bg-white/10 hover:bg-white/15 border border-white/15 text-white font-semibold text-[14px] px-5 py-3.25 rounded-lg transition-colors"
              >
                <span>Contact Our Team</span>
              </Link>
            </>
          }
        />

        {/* Operational Metrics Strip */}
        <section className="bg-[#F8F7F5] border-b border-[#E6E5E1] py-9">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
            <div className="grid grid-cols-2 lg:grid-cols-4 gap-5">
              {ABOUT_US_DATA.stats.map((stat) => (
                <div
                  key={stat.label}
                  className="rounded-xl bg-white border border-[#E4E3DE] p-5 text-center"
                >
                  <div className="text-[28px] sm:text-[32px] font-extrabold text-[#111317] tabular-nums tracking-tight">
                    {stat.value}
                  </div>
                  <div className="text-[13px] font-medium text-[#64748B] mt-1">
                    {stat.label}
                  </div>
                </div>
              ))}
            </div>
          </div>
        </section>

        {/* Story & Inspection Experts */}
        <section className="py-16 sm:py-20 bg-white border-b border-[#E6E5E1]">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8 grid grid-cols-1 lg:grid-cols-12 gap-12 items-center">
            <div className="lg:col-span-5">
              <div className="relative aspect-4/3 rounded-2xl overflow-hidden border border-[#E4E3DE] shadow-[0_14px_34px_-12px_rgba(17,19,23,0.14)]">
                <Image
                  src={loungeImage}
                  alt="We The Car Buyers Dubai inspection specialists"
                  fill
                  sizes="(max-width: 1024px) 100vw, 42vw"
                  className="object-cover"
                />
              </div>
            </div>

            <div className="lg:col-span-7 space-y-5">
              <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A]">
                Prominent Car Buying Service In Dubai
              </span>
              <h2 className="text-[28px] sm:text-[34px] font-extrabold text-[#111317] tracking-tight leading-tight">
                {ABOUT_US_DATA.acclaimedTitle}
              </h2>
              <p className="text-[15px] text-[#4B5563] leading-relaxed">
                {ABOUT_US_DATA.acclaimedBody}
              </p>

              <div className="pt-2 grid grid-cols-1 sm:grid-cols-2 gap-3">
                {WHY_CHOOSE_PAGE_DATA.sevenPromises.slice(0, 6).map((item) => (
                  <div
                    key={item.code}
                    className="flex items-start gap-2.5 text-[13.5px] text-[#374151]"
                  >
                    <CheckCircle2 className="w-4 h-4 text-[#9C2F2A] shrink-0 mt-0.5" />
                    <span className="font-medium">{item.title}</span>
                  </div>
                ))}
              </div>
            </div>
          </div>
        </section>

        {/* Lock the Deal in Four Easy Steps */}
        <section className="py-16 sm:py-20 bg-[#F2F1EE]">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
            <div className="max-w-2xl mb-10">
              <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A] mb-2">
                Established in 2015
              </span>
              <h2 className="text-[27px] sm:text-[33px] font-extrabold text-[#111317] tracking-tight">
                Lock the Deal in Four Easy Steps
              </h2>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
              {ABOUT_US_DATA.fourLockSteps.map((step) => (
                <div
                  key={step.step}
                  className="rounded-2xl bg-white border border-[#E4E3DE] p-6"
                >
                  <span className="inline-block font-mono text-[12.5px] font-bold text-white bg-[#111317] rounded-md px-2.5 py-1 tabular-nums">
                    {step.step}
                  </span>
                  <h3 className="mt-4 text-[17px] font-bold text-[#111317]">
                    {step.title}
                  </h3>
                  <p className="mt-2 text-[13.5px] text-[#4B5563] leading-relaxed">
                    {step.description}
                  </p>
                </div>
              ))}
            </div>
          </div>
        </section>

        <PageCtaStrip />
      </main>

      <Footer />
    </div>
  );
}

