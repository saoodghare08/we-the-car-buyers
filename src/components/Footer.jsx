"use client";

import Link from "next/link";
import { MapPin, Phone, Clock, Mail } from "lucide-react";
import { BrandLogo, WhatsAppIcon } from "./Icons";
import { useSiteConfig } from "./SiteConfigProvider";

export default function Footer() {
  const { contact } = useSiteConfig();

  const socialLinks = [
    contact.instagramUrl
      ? { label: "Instagram", href: contact.instagramUrl }
      : null,
    contact.facebookUrl
      ? { label: "Facebook", href: contact.facebookUrl }
      : null,
    contact.tiktokUrl ? { label: "TikTok", href: contact.tiktokUrl } : null,
    contact.linkedinUrl
      ? { label: "LinkedIn", href: contact.linkedinUrl }
      : null,
  ].filter(Boolean);

  return (
    <footer
      id="contact"
      className="bg-[#111317] border-t-2 border-[#9C2F2A] text-white/80 scroll-mt-24"
    >
      <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8 py-12 sm:py-14">
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-12 gap-10 pb-10 border-b border-white/10">
          {/* Brand Column with Official Metallic Crest */}
          <div className="lg:col-span-4 space-y-4">
            <Link href="/" className="inline-block focus:outline-none">
              <BrandLogo size="footer" />
            </Link>
            <p className="text-[13.5px] text-white/65 max-w-sm leading-relaxed">
              {contact.legalName} transforms the car-selling and pre-owned
              buying journey in Dubai. Licensed UAE business operating since{" "}
              {contact.established || "2015"} with free 20-minute evaluation,
              RTA transfer, and instant cash payout.
            </p>
            {socialLinks.length > 0 && (
              <div className="flex flex-wrap items-center gap-2.5 pt-1">
                {socialLinks.map((soc) => (
                  <a
                    key={soc.label}
                    href={soc.href}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="text-[12px] font-semibold text-white/75 hover:text-white bg-white/8 hover:bg-[#9C2F2A] px-3 py-1.5 rounded-lg transition-colors"
                  >
                    {soc.label}
                  </a>
                ))}
              </div>
            )}
          </div>

          {/* Customer Links */}
          <div className="lg:col-span-2 space-y-3">
            <h3 className="text-xs font-bold uppercase tracking-wider text-[#E04840]">
              Customer
            </h3>
            <ul className="space-y-2 text-[13.5px] text-white/75">
              <li>
                <Link
                  href="/sell-your-car"
                  className="hover:text-white transition-colors"
                >
                  Sell Your Car
                </Link>
              </li>
              <li>
                <Link
                  href="/motors"
                  className="hover:text-white transition-colors"
                >
                  Buy a Pre-Owned Car
                </Link>
              </li>
              <li>
                <Link
                  href="/how-it-works"
                  className="hover:text-white transition-colors"
                >
                  How It Works
                </Link>
              </li>
              <li>
                <Link
                  href="/why-choose-us"
                  className="hover:text-white transition-colors"
                >
                  Why Choose Us
                </Link>
              </li>
              <li>
                <Link
                  href="/see-and-add-reviews"
                  className="hover:text-white transition-colors"
                >
                  See &amp; Add Reviews
                </Link>
              </li>
              <li>
                <Link
                  href="/frequently-asked-questions"
                  className="hover:text-white transition-colors"
                >
                  FAQs
                </Link>
              </li>
            </ul>
          </div>

          {/* Company Links */}
          <div className="lg:col-span-2 space-y-3">
            <h3 className="text-xs font-bold uppercase tracking-wider text-[#E04840]">
              Company
            </h3>
            <ul className="space-y-2 text-[13.5px] text-white/75">
              <li>
                <Link
                  href="/about-us"
                  className="hover:text-white transition-colors"
                >
                  About Us
                </Link>
              </li>
              <li>
                <Link
                  href="/blog"
                  className="hover:text-white transition-colors"
                >
                  Blogs &amp; Insights
                </Link>
              </li>
              <li>
                <Link
                  href="/contact-us"
                  className="hover:text-white transition-colors"
                >
                  Contact Us
                </Link>
              </li>
              <li>
                <Link
                  href="/privacy-policy"
                  className="hover:text-white transition-colors"
                >
                  Privacy Policy
                </Link>
              </li>
              <li>
                <Link
                  href="/terms-conditions"
                  className="hover:text-white transition-colors"
                >
                  Terms &amp; Conditions
                </Link>
              </li>
            </ul>
          </div>

          {/* Inspection Centre Contact */}
          <div className="lg:col-span-4 space-y-3">
            <h3 className="text-xs font-bold uppercase tracking-wider text-[#E04840]">
              Car Buying Centre — Dubai
            </h3>
            <ul className="space-y-2.5 text-[13.5px] text-white/75">
              <li className="flex items-start gap-2.5">
                <MapPin className="w-4 h-4 text-[#E04840] shrink-0 mt-0.5" />
                <a
                  href={contact.googleMapsUrl}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="whitespace-pre-line hover:text-white underline-offset-4 hover:underline transition-colors"
                >
                  {contact.addressFull}
                </a>
              </li>
              <li className="flex items-center gap-2.5">
                <Phone className="w-4 h-4 text-[#E04840] shrink-0" />
                <a
                  href={contact.primaryPhoneHref}
                  className="hover:text-white transition-colors tabular-nums"
                >
                  {contact.primaryPhone}
                </a>
              </li>
              <li className="flex items-center gap-2.5">
                <Mail className="w-4 h-4 text-[#E04840] shrink-0" />
                <a
                  href={`mailto:${contact.email}`}
                  className="hover:text-white transition-colors"
                >
                  {contact.email}
                </a>
              </li>
              <li className="flex items-center gap-2.5">
                <Clock className="w-4 h-4 text-[#E04840] shrink-0" />
                <span>{contact.workingHours}</span>
              </li>
              <li className="pt-1">
                <a
                  href={contact.whatsappUrl}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="inline-flex items-center gap-2 text-[13px] font-semibold text-white bg-white/10 hover:bg-[#9C2F2A] px-4 py-2 rounded-lg transition-colors"
                >
                  <WhatsAppIcon className="w-4 h-4" />
                  <span>WhatsApp Valuation Desk</span>
                </a>
              </li>
            </ul>
          </div>
        </div>

        <div className="pt-6 flex flex-col sm:flex-row items-center justify-between gap-3 text-[12.5px] text-white/50">
          <p>
            © 2026 {contact.legalName}. Licensed Car Buying Business (Est.{" "}
            {contact.established || "2015"}).
          </p>
          <div className="flex items-center gap-5">
            <Link
              href="/privacy-policy"
              className="hover:text-white/80 transition-colors"
            >
              Privacy Policy
            </Link>
            <Link
              href="/terms-conditions"
              className="hover:text-white/80 transition-colors"
            >
              Terms &amp; Conditions
            </Link>
          </div>
        </div>
      </div>
    </footer>
  );
}
