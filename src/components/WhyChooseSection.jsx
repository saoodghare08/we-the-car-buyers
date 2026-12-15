import Image from "next/image";
import Link from "next/link";
import { ArrowRight } from "lucide-react";
import { WHY_CHOOSE_FEATURES } from "@/data/carsData";
import loungeImage from "../../public/images/inspection-lounge.jpg";

export default function WhyChooseSection() {
  return (
    <section
      id="why-choose-us"
      className="bg-white py-18 sm:py-22 border-b border-[#E6E5E1] scroll-mt-28"
    >
      <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-12 lg:gap-14 items-center">
          {/* Left Column: Editorial Facility Photography + Operational Ledger */}
          <div className="lg:col-span-5 space-y-5">
            <div className="relative aspect-4/3 w-full rounded-2xl overflow-hidden border border-[#E5E4DF] shadow-[0_14px_34px_-10px_rgba(17,19,23,0.12)]">
              <Image
                src={loungeImage}
                alt="We The Car Buyers Dubai inspection lounge and digital RTA transfer consultation"
                fill
                sizes="(max-width: 1024px) 100vw, 42vw"
                className="object-cover"
              />
            </div>

            {/* Grounded Operational Metrics Strip */}
            <div className="grid grid-cols-3 divide-x divide-[#E6E5E1] rounded-xl border border-[#E6E5E1] bg-[#F8F7F5] py-4 px-2 text-center">
              <div className="px-2">
                <div className="text-[20px] sm:text-[22px] font-extrabold text-[#111317] tabular-nums tracking-tight">
                  2015
                </div>
                <div className="text-[11.5px] text-[#64748B] mt-0.5">
                  Licensed in Dubai
                </div>
              </div>
              <div className="px-2">
                <div className="text-[20px] sm:text-[22px] font-extrabold text-[#9C2F2A] tabular-nums tracking-tight">
                  20 Min
                </div>
                <div className="text-[11.5px] text-[#64748B] mt-0.5">
                  Inspection to Payout
                </div>
              </div>
              <div className="px-2">
                <div className="text-[20px] sm:text-[22px] font-extrabold text-[#111317] tabular-nums tracking-tight">
                  100%
                </div>
                <div className="text-[11.5px] text-[#64748B] mt-0.5">
                  RTA &amp; Loan Handled
                </div>
              </div>
            </div>
          </div>

          {/* Right Column: What We Buy & Why UAE Sellers Choose Us */}
          <div className="lg:col-span-7">
            <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A] mb-2.5">
              Why UAE Car Owners Sell To Us
            </span>
            <h2 className="text-[28px] sm:text-[34px] font-extrabold text-[#111317] tracking-[-0.022em] leading-[1.16]">
              Skip classified scams, endless viewings, and lowball dealer
              trade-ins.
            </h2>
            <p className="mt-3.5 text-[15px] text-[#4B5563] leading-relaxed max-w-2xl">
              Operating from Al Quoz since 2015,{" "}
              <strong className="font-semibold text-[#111317]">
                We The Car Buyers
              </strong>{" "}
              provides a licensed corporate buying desk engineered around true
              UAE market values and immediate liquidity.
            </p>

            {/* Structured 4-Point Specification Ledger */}
            <div className="mt-8 divide-y divide-[#ECEBE7] border-t border-b border-[#ECEBE7]">
              {WHY_CHOOSE_FEATURES.map((item) => (
                <div
                  key={item.code}
                  className="py-4.5 flex items-start gap-4 sm:gap-5"
                >
                  <span className="font-mono text-[12.5px] font-bold text-[#9C2F2A] bg-[#FDF6F5] border border-[#9C2F2A]/20 rounded-md px-2.5 py-1 shrink-0 mt-0.5 tabular-nums">
                    {item.code}
                  </span>
                  <div>
                    <h3 className="text-[15.5px] font-bold text-[#111317] leading-snug">
                      {item.title}
                    </h3>
                    <p className="mt-1 text-[13.5px] text-[#4B5563] leading-relaxed">
                      {item.description}
                    </p>
                  </div>
                </div>
              ))}
            </div>

            <div className="mt-7 flex flex-wrap items-center gap-4">
              <Link
                href="/sell-your-car"
                className="inline-flex items-center justify-center gap-2 bg-[#9C2F2A] hover:bg-[#822420] active:scale-[0.98] text-white font-bold text-[14px] px-6 py-3.5 rounded-lg transition-all duration-150"
              >
                <span>Start Free Online Valuation</span>
                <ArrowRight className="w-4 h-4" />
              </Link>
              <Link
                href="/why-choose-us"
                className="inline-flex items-center justify-center gap-2 bg-[#F8F7F5] hover:bg-[#F0EFEA] text-[#111317] font-semibold text-[13.5px] px-5 py-3.5 rounded-lg border border-[#DCDFE4] transition-colors"
              >
                <span>Why Choose Us</span>
                <ArrowRight className="w-4 h-4 text-[#9C2F2A]" />
              </Link>
              <Link
                href="/about-us"
                className="text-[13.5px] font-semibold text-[#374151] hover:text-[#9C2F2A] underline underline-offset-4 transition-colors px-1"
              >
                About Our Dubai Team
              </Link>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}