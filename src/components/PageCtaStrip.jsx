"use client";

import Link from "next/link";
import { ArrowRight, Phone } from "lucide-react";
import { WhatsAppIcon } from "./Icons";
import { useSiteConfig } from "./SiteConfigProvider";

export default function PageCtaStrip({
  heading = "Ready to sell your car in Dubai in 20 minutes?",
  subheading = "Visit our licensed Car Buying Centre in Al Quoz, Dubai or book a complimentary home inspection anywhere in the UAE.",
}) {
  const { contact } = useSiteConfig();

  return (
    <section className="bg-[#111317] text-white border-t border-white/10 py-14 sm:py-16">
      <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
        <div className="rounded-2xl bg-[#181B21] border border-white/10 p-7 sm:p-10 lg:p-12 flex flex-col lg:flex-row lg:items-center justify-between gap-8">
          <div className="max-w-2xl">
            <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#E04840] mb-2">
              Zero Fees • Instant Cash or Bank Transfer
            </span>
            <h2 className="text-[25px] sm:text-[31px] font-extrabold tracking-tight leading-tight text-white">
              {heading}
            </h2>
            <p className="mt-2.5 text-[14.5px] text-white/75 leading-relaxed">
              {subheading}
            </p>
          </div>

          <div className="flex flex-wrap items-center gap-3.5 shrink-0">
            <Link
              href="/sell-your-car"
              className="inline-flex items-center justify-center gap-2 bg-[#9C2F2A] hover:bg-[#822420] active:scale-[0.98] text-white font-bold text-[14px] px-6 py-3.5 rounded-lg transition-all duration-150"
            >
              <span>Get Free Valuation</span>
              <ArrowRight className="w-4 h-4" />
            </Link>

            <a
              href={contact.whatsappUrl}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center justify-center gap-2 bg-white/10 hover:bg-white/15 text-white font-semibold text-[14px] px-5 py-3.5 rounded-lg border border-white/15 transition-colors"
            >
              <WhatsAppIcon className="w-4.5 h-4.5" />
              <span>WhatsApp Desk</span>
            </a>

            <a
              href={contact.primaryPhoneHref}
              className="inline-flex items-center justify-center gap-2 text-[13.5px] font-semibold text-white/90 hover:text-[#F26B64] px-3 py-2 transition-colors tabular-nums"
            >
              <Phone className="w-4 h-4 text-[#E04840]" />
              <span>{contact.primaryPhone}</span>
            </a>
          </div>
        </div>
      </div>
    </section>
  );
}

