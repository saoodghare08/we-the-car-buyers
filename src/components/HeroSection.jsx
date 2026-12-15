"use client";

import Image from "next/image";
import { ArrowRight, Phone } from "lucide-react";
import heroBannerImage from "../../public/images/hero-banner.jpg";
import { useSiteConfig } from "./SiteConfigProvider";

export default function HeroSection() {
  const { contact } = useSiteConfig();

  return (
    <section className="relative w-full overflow-hidden bg-[#0B0D10] min-h-120 sm:min-h-130 lg:h-145 xl:h-155 flex items-center">
      {/* Background Stage: Solid Dark/Black Left + Vertically Centered, Right-Aligned Automotive Photo */}
      <div className="absolute inset-0 z-0 overflow-hidden pointer-events-none">
        <div className="relative w-full max-w-[1920px] h-full mx-auto">
          {/* Right-aligned container locked to image aspect ratio on desktop so top & bottom NEVER crop */}
          <div className="absolute inset-y-0 right-0 w-full lg:w-auto lg:h-full lg:aspect-1376/768">
            <Image
              src={heroBannerImage}
              alt="We The Car Buyers Dubai Car Buying Centre with black BMW X5 and Dubai skyline"
              fill
              preload
              sizes="(max-width: 1024px) 100vw, 1250px"
              className="object-cover object-[75%_center] lg:object-contain lg:object-right"
            />

            {/* Seamless left-edge feather blending photo into solid #0B0D10 black */}
            <div
              className="hidden lg:block absolute inset-y-0 left-0 w-[36%]"
              style={{
                background:
                  "linear-gradient(90deg, #0B0D10 0%, rgba(11,13,16,0.95) 24%, rgba(11,13,16,0.48) 64%, rgba(11,13,16,0) 100%)",
              }}
            />

            {/* Subtle right-edge vignette for ultrawide >1920px displays */}
            <div
              className="hidden 2xl:block absolute inset-y-0 right-0 w-16"
              style={{
                background:
                  "linear-gradient(270deg, rgba(11,13,16,0.45) 0%, rgba(11,13,16,0) 100%)",
              }}
            />
          </div>

          {/* Left copy protection gradient for mid-size laptops (1024px–1440px) */}
          <div
            className="hidden lg:block absolute inset-y-0 left-0 w-[54%]"
            style={{
              background:
                "linear-gradient(90deg, #0B0D10 0%, #0B0D10 48%, rgba(11,13,16,0.78) 76%, rgba(11,13,16,0) 100%)",
            }}
          />

          {/* Mobile & Tablet dark readability overlay */}
          <div
            className="lg:hidden absolute inset-0"
            style={{
              background:
                "linear-gradient(90deg, rgba(11,13,16,0.92) 0%, rgba(11,13,16,0.78) 55%, rgba(11,13,16,0.45) 100%)",
            }}
          />
        </div>
      </div>

      {/* Main Hero Copy Container */}
      <div className="relative z-10 w-full max-w-335 mx-auto px-4 sm:px-6 lg:px-8 pt-12 pb-36 sm:pt-16 sm:pb-32 lg:pt-10 lg:pb-14">
        <div className="max-w-140">
          <h1 className="text-[38px] sm:text-[48px] lg:text-[56px] font-extrabold tracking-tight leading-[1.08] text-white">
            Sell Your Car in
            <span className="block text-[#E04840] mt-1">20 Minutes.</span>
          </h1>

          <p className="mt-4 text-[16px] sm:text-[18px] font-medium text-white/95 leading-snug tracking-[-0.01em]">
            Free expert valuation. Secure paperwork. Get paid on the spot.
          </p>

          <p className="mt-3 text-[13.5px] sm:text-[14px] text-white/80 font-normal flex flex-wrap items-center gap-2">
            <span>A licensed UAE car buying business</span>
            <span aria-hidden="true" className="text-white/60">
              •
            </span>
            <span>Established {contact.established || "2015"}</span>
          </p>

          {/* CTA Buttons Row */}
          <div className="mt-7 flex flex-wrap items-center gap-5 sm:gap-6">
            <a
              href="#valuation-bar"
              className="inline-flex items-center justify-center gap-2.5 bg-[#9C2F2A] hover:bg-[#822420] active:scale-[0.98] text-white font-bold text-[14.5px] px-7 py-3.5 rounded-full shadow-[0_8px_24px_rgba(0,0,0,0.38)] ring-1 ring-white/10 transition-all duration-150"
            >
              <span>Get My Free Valuation</span>
              <ArrowRight className="w-4 h-4 stroke-[2.25]" />
            </a>

            <div className="inline-flex items-center gap-2 text-[14px] text-white/90">
              <Phone className="w-4 h-4 text-white/85 shrink-0" />
              <span>
                Prefer to talk?{" "}
                <a
                  href={contact.primaryPhoneHref}
                  className="font-semibold text-white underline underline-offset-4 decoration-white/70 hover:text-[#F26B64] hover:decoration-[#F26B64] transition-colors"
                >
                  Call us
                </a>
              </span>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}
