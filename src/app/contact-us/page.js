import { Suspense } from "react";
import { connection } from "next/server";
import { MapPin, Phone, Mail, Clock, CheckCircle2 } from "lucide-react";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import PageHero from "@/components/PageHero";
import ContactForm from "@/components/ContactForm";
import PageCtaStrip from "@/components/PageCtaStrip";
import { WhatsAppIcon } from "@/components/Icons";
import { getBusinessContactSettings } from "@/lib/repositories/settingsRepo";

export const metadata = {
  title: "Contact Us | We The Car Buyers Dubai",
  description:
    "Have questions about selling or buying a car in Dubai? Contact our licensed Al Quoz Car Buying Centre in Dubai by phone, WhatsApp, or email.",
};

async function LiveContactContent() {
  await connection();
  const contact = await getBusinessContactSettings();

  return (
    <>
      {/* Service Pillars Strip */}
      <section className="bg-[#F8F7F5] border-b border-[#E6E5E1] py-6">
        <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
          <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-3">
            {(contact.contactPillars || []).map((pillar) => (
              <div
                key={pillar}
                className="rounded-lg bg-white border border-[#E4E3DE] px-3.5 py-2.5 flex items-center gap-2 text-[12.5px] font-semibold text-[#111317]"
              >
                <CheckCircle2 className="w-3.75 h-3.75 text-[#9C2F2A] shrink-0" />
                <span>{pillar}</span>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* Contact Details + Interactive Form */}
      <section className="py-16 sm:py-20 bg-[#F2F1EE]">
        <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8 grid grid-cols-1 lg:grid-cols-12 gap-10 items-start">
          {/* Left: Al Quoz Facility Details + Embedded Google Map */}
          <div className="lg:col-span-5 space-y-5">
            <div className="rounded-2xl bg-white border border-[#E4E3DE] p-6 sm:p-8 space-y-6">
              <div>
                <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A] mb-1.5">
                  Main Inspection &amp; Showroom Desk
                </span>
                <h2 className="text-[22px] font-extrabold text-[#111317]">
                  {contact.addressShort || "Al Quoz 3, Dubai"}
                </h2>
              </div>

              <ul className="space-y-4 text-[14px] text-[#374151]">
                <li className="flex items-start gap-3">
                  <MapPin className="w-5 h-5 text-[#9C2F2A] shrink-0 mt-0.5" />
                  <div>
                    <div className="font-bold text-[#111317]">
                      Office &amp; Inspection Centre
                    </div>
                    <a
                      href={contact.googleMapsUrl}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="mt-0.5 block whitespace-pre-line text-[#4B5563] hover:text-[#9C2F2A] underline-offset-4 hover:underline transition-colors leading-relaxed"
                    >
                      {contact.addressFull}
                    </a>
                    <a
                      href={contact.googleMapsUrl}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="mt-1.5 inline-flex items-center gap-1 text-[12.5px] font-semibold text-[#9C2F2A] hover:text-[#822420]"
                    >
                      <span>Open in Google Maps ↗</span>
                    </a>
                  </div>
                </li>

                <li className="flex items-start gap-3">
                  <Phone className="w-5 h-5 text-[#9C2F2A] shrink-0 mt-0.5" />
                  <div>
                    <div className="font-bold text-[#111317]">
                      Direct Valuation &amp; Support Lines
                    </div>
                    <div className="mt-1 flex flex-col gap-1 tabular-nums">
                      <a
                        href={contact.primaryPhoneHref}
                        className="font-semibold text-[#111317] hover:text-[#9C2F2A]"
                      >
                        {contact.primaryPhone} (Primary Desk)
                      </a>
                      {contact.supportPhone && (
                        <a
                          href={contact.supportPhoneHref}
                          className="text-[#4B5563] hover:text-[#9C2F2A]"
                        >
                          {contact.supportPhone} (Customer Care)
                        </a>
                      )}
                    </div>
                  </div>
                </li>

                <li className="flex items-start gap-3">
                  <Mail className="w-5 h-5 text-[#9C2F2A] shrink-0 mt-0.5" />
                  <div>
                    <div className="font-bold text-[#111317]">Email</div>
                    <a
                      href={`mailto:${contact.email}`}
                      className="mt-0.5 inline-block text-[#4B5563] hover:text-[#9C2F2A]"
                    >
                      {contact.email}
                    </a>
                  </div>
                </li>

                <li className="flex items-start gap-3">
                  <Clock className="w-5 h-5 text-[#9C2F2A] shrink-0 mt-0.5" />
                  <div>
                    <div className="font-bold text-[#111317]">
                      Inspection &amp; Showroom Hours
                    </div>
                    <p className="mt-0.5 text-[#4B5563]">
                      {contact.workingHours}
                    </p>
                  </div>
                </li>
              </ul>

              <div className="pt-4 border-t border-[#ECEBE7]">
                <a
                  href={contact.whatsappUrl}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="w-full inline-flex items-center justify-center gap-2.5 bg-[#111317] hover:bg-[#9C2F2A] text-white font-bold text-[14px] px-5 py-3.5 rounded-lg transition-colors"
                >
                  <WhatsAppIcon className="w-5 h-5" />
                  <span>Message Us on WhatsApp</span>
                </a>
              </div>
            </div>

            {contact.googleMapEmbedUrl && (
              <div className="rounded-2xl bg-white border border-[#E4E3DE] overflow-hidden shadow-xs">
                <iframe
                  src={contact.googleMapEmbedUrl}
                  title="We The Car Buyers Al Quoz 3 Location Map"
                  loading="lazy"
                  referrerPolicy="no-referrer-when-downgrade"
                  className="w-full h-64 border-0"
                />
              </div>
            )}
          </div>

          {/* Right: Validated Message Form */}
          <div className="lg:col-span-7">
            <ContactForm />
          </div>
        </div>
      </section>
    </>
  );
}

export default function ContactUsPage() {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />

      <main className="flex-1">
        <PageHero
          eyebrow="Have Any Questions? • Licensed UAE Business"
          title="Contact We The Car Buyers"
          subtitle="As a licensed business in the UAE since 2015, we make buying and selling cars hassle-free, transparent, and safe—with zero hidden charges."
          breadcrumbs={[{ label: "Contact Us" }]}
        />

        <Suspense
          fallback={
            <div className="py-20 bg-[#F2F1EE] text-center text-[14px] text-[#64748B]">
              Loading showroom contact details...
            </div>
          }
        >
          <LiveContactContent />
        </Suspense>

        <PageCtaStrip />
      </main>

      <Footer />
    </div>
  );
}
