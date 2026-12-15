import { Suspense } from "react";
import { connection } from "next/server";
import Image from "next/image";
import Link from "next/link";
import { notFound } from "next/navigation";
import {
  Phone,
  Mail,
  MapPin,
  ShieldCheck,
  Gauge,
  Calendar,
  Globe2,
  CheckCircle2,
  ArrowRight,
  ArrowLeft,
} from "lucide-react";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import PageHero from "@/components/PageHero";
import MotorGallery from "@/components/MotorGallery";
import PageCtaStrip from "@/components/PageCtaStrip";
import { WhatsAppIcon } from "@/components/Icons";
import {
  getPublicCarBySlug,
  getSimilarPublicCars,
} from "@/lib/repositories/carsRepo";
import { getBusinessContactSettings } from "@/lib/repositories/settingsRepo";

export async function generateMetadata({ params }) {
  await connection();
  const { slug } = await params;
  const car = await getPublicCarBySlug(slug);
  if (!car) {
    return { title: "Vehicle Not Found | We The Car Buyers" };
  }
  return {
    title: `${car.year} ${car.title} ${car.spec} | ${car.mileage} - We The Car Buyers`,
    description: `${car.year} ${car.title} (${car.spec}, ${car.mileage}) available at We The Car Buyers, Al Quoz 3, Dubai. Inspected and ready for immediate RTA transfer.`,
  };
}

async function MotorDetailsBody({ params }) {
  await connection();
  const { slug } = await params;
  const car = await getPublicCarBySlug(slug);

  // Returns 404 if vehicle does not exist OR was marked 'sold' in /admin
  if (!car) {
    notFound();
  }

  const waMessage = encodeURIComponent(
    `Hi We The Car Buyers, I am interested in the ${car.year} ${car.title} (${car.spec}, ${car.mileage}) listed on your website. Is it available for viewing at Al Quoz 3?`
  );

  const [relatedVehicles, contact] = await Promise.all([
    getSimilarPublicCars(car.slug, car.category, 3),
    getBusinessContactSettings(),
  ]);

  return (
    <main className="flex-1">
      <PageHero
        eyebrow={`${car.spec}${car.badge ? ` • ${car.badge}` : ""}`}
        title={`${car.year} ${car.title}`}
        subtitle={
          car.subtitle || `${car.spec} | ${car.mileage} | ${car.location}`
        }
        breadcrumbs={[
          { label: "Motors", href: "/motors" },
          { label: `${car.year} ${car.title}` },
        ]}
      />

      {/* Primary Gallery + Sticky Showroom Action Card */}
      <section className="py-12 sm:py-16 bg-[#F8F7F5] border-b border-[#E6E5E1]">
        <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
          <div className="mb-6">
            <Link
              href="/motors"
              className="inline-flex items-center gap-1.5 text-[13.5px] font-semibold text-[#374151] hover:text-[#9C2F2A] transition-colors"
            >
              <ArrowLeft className="w-4 h-4" />
              <span>Back to Motors Inventory</span>
            </Link>
          </div>

          <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 lg:gap-10 items-start">
            {/* Left 7 Cols: Interactive Photo Gallery + About + Features */}
            <div className="lg:col-span-7 space-y-8">
              <MotorGallery
                images={car.gallery || [car.image]}
                title={car.title}
                year={car.year}
              />

              {/* About This Vehicle */}
              {Array.isArray(car.about) && car.about.length > 0 && (
                <div className="rounded-2xl bg-white border border-[#E4E3DE] p-6 sm:p-8">
                  <h2 className="text-[21px] sm:text-[23px] font-extrabold text-[#111317] tracking-tight pb-3 border-b border-[#ECEBE7]">
                    About This Vehicle
                  </h2>
                  <div className="mt-4 space-y-3 text-[14.5px] sm:text-[15px] text-[#374151] leading-relaxed">
                    {car.about.map((line, idx) => (
                      <p key={idx}>{line}</p>
                    ))}
                  </div>
                </div>
              )}

              {/* Premium Features Grid */}
              {Array.isArray(car.premiumFeatures) &&
                car.premiumFeatures.length > 0 && (
                  <div className="rounded-2xl bg-white border border-[#E4E3DE] p-6 sm:p-8">
                    <h2 className="text-[21px] sm:text-[23px] font-extrabold text-[#111317] tracking-tight pb-3 border-b border-[#ECEBE7]">
                      Premium Features &amp; Highlights
                    </h2>
                    <div className="mt-5 grid grid-cols-1 sm:grid-cols-2 gap-4">
                      {car.premiumFeatures.map((feat, idx) => (
                        <div
                          key={`${feat.title}-${idx}`}
                          className="rounded-xl bg-[#F8F7F5] border border-[#E5E4DF] p-4 flex items-start gap-3"
                        >
                          <CheckCircle2 className="w-4.5 h-4.5 text-[#9C2F2A] shrink-0 mt-0.5" />
                          <div>
                            <h3 className="text-[14.5px] font-bold text-[#111317]">
                              {feat.title}
                            </h3>
                            <p className="text-[12.5px] text-[#64748B] mt-0.5 leading-snug">
                              {feat.detail}
                            </p>
                          </div>
                        </div>
                      ))}
                    </div>
                  </div>
                )}
            </div>

            {/* Right 5 Cols: Pricing, Quick Key Metrics, Call/WhatsApp/Contact & Detailed Specs */}
            <div className="lg:col-span-5 space-y-6 lg:sticky lg:top-25">
              {/* Price & Direct Action Card */}
              <div className="rounded-2xl bg-white border border-[#E4E3DE] p-6 sm:p-7 shadow-[0_12px_34px_-12px_rgba(17,19,23,0.1)] space-y-6">
                <div className="flex items-baseline justify-between gap-4 pb-5 border-b border-[#ECEBE7]">
                  <div>
                    <span className="block text-[11.5px] font-mono uppercase tracking-wider text-[#64748B]">
                      Showroom Cash Price
                    </span>
                    <div className="text-[28px] sm:text-[32px] font-extrabold text-[#111317] tabular-nums tracking-tight mt-0.5">
                      {car.formattedPrice}
                    </div>
                  </div>
                  {car.monthlyEmi && (
                    <div className="text-right">
                      <span className="block text-[11px] font-mono uppercase tracking-wider text-[#64748B]">
                        Est. Finance
                      </span>
                      <span className="text-[14px] font-bold text-[#9C2F2A] tabular-nums">
                        {car.monthlyEmi}
                      </span>
                    </div>
                  )}
                </div>

                {/* 3 Key Stat Boxes */}
                <div className="grid grid-cols-3 gap-2.5 text-center">
                  <div className="rounded-xl bg-[#F8F7F5] border border-[#E5E4DF] p-3">
                    <Calendar className="w-4 h-4 text-[#9C2F2A] mx-auto mb-1" />
                    <div className="text-[11px] text-[#64748B]">Year</div>
                    <div className="text-[14px] font-extrabold text-[#111317] tabular-nums">
                      {car.year}
                    </div>
                  </div>
                  <div className="rounded-xl bg-[#F8F7F5] border border-[#E5E4DF] p-3">
                    <Gauge className="w-4 h-4 text-[#9C2F2A] mx-auto mb-1" />
                    <div className="text-[11px] text-[#64748B]">Mileage</div>
                    <div className="text-[13.5px] font-extrabold text-[#111317] tabular-nums">
                      {car.mileage}
                    </div>
                  </div>
                  <div className="rounded-xl bg-[#F8F7F5] border border-[#E5E4DF] p-3">
                    <Globe2 className="w-4 h-4 text-[#9C2F2A] mx-auto mb-1" />
                    <div className="text-[11px] text-[#64748B]">Region</div>
                    <div className="text-[13.5px] font-extrabold text-[#111317]">
                      {car.spec}
                    </div>
                  </div>
                </div>

                {/* Direct CTAs matching live motor listing */}
                <div className="space-y-2.5">
                  <a
                    href={`https://wa.me/${contact.whatsappNumber || "971525818404"}?text=${waMessage}`}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="w-full inline-flex items-center justify-center gap-2.5 bg-[#111317] hover:bg-[#22262E] active:scale-[0.99] text-white font-bold text-[14.5px] px-5 py-3.5 rounded-xl transition-all"
                  >
                    <WhatsAppIcon className="w-5 h-5" />
                    <span>WhatsApp Us About This Car</span>
                  </a>

                  <div className="grid grid-cols-2 gap-2.5">
                    <a
                      href={contact.primaryPhoneHref}
                      className="inline-flex items-center justify-center gap-2 bg-[#9C2F2A] hover:bg-[#822420] text-white font-bold text-[13.5px] px-4 py-3.25 rounded-xl transition-colors tabular-nums"
                    >
                      <Phone className="w-4 h-4" />
                      <span>Call Now</span>
                    </a>

                    <Link
                      href="/contact-us"
                      className="inline-flex items-center justify-center gap-2 bg-[#F8F7F5] hover:bg-[#ECEAE3] border border-[#DCDFE4] text-[#111317] font-bold text-[13.5px] px-4 py-3.25 rounded-xl transition-colors"
                    >
                      <Mail className="w-4 h-4 text-[#9C2F2A]" />
                      <span>Contact Us</span>
                    </Link>
                  </div>
                </div>

                <div className="pt-3 border-t border-[#ECEBE7] flex items-start gap-2.5 text-[12.5px] text-[#4B5563]">
                  <MapPin className="w-4 h-4 text-[#9C2F2A] shrink-0 mt-0.5" />
                  <span>
                    Available for viewing at{" "}
                    <a
                      href={contact.googleMapsUrl}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="font-bold text-[#111317] hover:text-[#9C2F2A] underline underline-offset-3 transition-colors"
                    >
                      We The Car Buyers,{" "}
                      {car.location || contact.addressShort || "Al Quoz, Dubai"}
                    </a>
                    .
                  </span>
                </div>
              </div>

              {/* Detailed Specifications Table */}
              {Array.isArray(car.detailedSpecs) &&
                car.detailedSpecs.length > 0 && (
                  <div className="rounded-2xl bg-white border border-[#E4E3DE] p-6 sm:p-7">
                    <h2 className="text-[18px] font-extrabold text-[#111317] pb-3 border-b border-[#ECEBE7]">
                      Detailed Specifications
                    </h2>
                    <dl className="divide-y divide-[#F0EFEA] text-[13.5px] mt-2">
                      {car.detailedSpecs.map((specRow, idx) => (
                        <div
                          key={`${specRow.label}-${idx}`}
                          className="py-2.75 flex items-center justify-between gap-4"
                        >
                          <dt className="text-[#64748B] font-medium">
                            {specRow.label}
                          </dt>
                          <dd className="text-[#111317] font-bold text-right tabular-nums">
                            {specRow.value}
                          </dd>
                        </div>
                      ))}
                    </dl>
                  </div>
                )}
            </div>
          </div>
        </div>
      </section>

      {/* Related Vehicles */}
      {relatedVehicles.length > 0 && (
        <section className="py-14 sm:py-18 bg-white">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
            <div className="flex items-end justify-between gap-4 mb-8">
              <div>
                <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A] mb-1.5">
                  More From Our Al Quoz Showroom
                </span>
                <h2 className="text-[24px] sm:text-[28px] font-extrabold text-[#111317] tracking-tight">
                  Related Vehicles
                </h2>
              </div>
              <Link
                href="/motors"
                className="inline-flex items-center gap-1.5 text-[13.5px] font-bold text-[#9C2F2A] hover:text-[#7A221E]"
              >
                <span>View all stock</span>
                <ArrowRight className="w-4 h-4" />
              </Link>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
              {relatedVehicles.map((rel) => (
                <Link
                  key={rel.id}
                  href={`/motors/${rel.slug}`}
                  className="group rounded-2xl bg-white border border-[#E4E3DE] overflow-hidden hover:border-[#9C2F2A]/45 hover:-translate-y-0.5 transition-all flex flex-col"
                >
                  <div className="relative aspect-16/10 bg-[#E7E6E2] overflow-hidden">
                    <Image
                      src={rel.image}
                      alt={`${rel.year} ${rel.title}`}
                      fill
                      sizes="(max-width: 768px) 100vw, 33vw"
                      className="object-cover group-hover:scale-[1.03] transition-transform duration-300"
                    />
                    <span className="absolute top-3 left-3 px-2.5 py-1 rounded-md bg-[#111317]/88 text-white text-[11px] font-bold tabular-nums">
                      {rel.year}
                    </span>
                  </div>
                  <div className="p-5 flex-1 flex flex-col justify-between">
                    <div>
                      <div className="flex items-center gap-1 text-[11.5px] font-medium text-[#9C2F2A] mb-1">
                        <ShieldCheck className="w-3.5 h-3.5" />
                        <span>{rel.badge}</span>
                      </div>
                      <h3 className="text-[16.5px] font-bold text-[#111317] group-hover:text-[#9C2F2A] transition-colors">
                        {rel.title}
                      </h3>
                      <p className="text-[12.5px] text-[#64748B] mt-1 tabular-nums">
                        {rel.mileage} • {rel.spec}
                      </p>
                    </div>
                    <div className="mt-4 pt-3 border-t border-[#F0EFEA] flex items-center justify-between">
                      <span className="text-[16.5px] font-extrabold text-[#111317] tabular-nums">
                        {rel.formattedPrice}
                      </span>
                      <span className="inline-flex items-center gap-1 text-[12.5px] font-semibold text-[#9C2F2A]">
                        <span>View Details</span>
                        <ArrowRight className="w-3.5 h-3.5" />
                      </span>
                    </div>
                  </div>
                </Link>
              ))}
            </div>
          </div>
        </section>
      )}

      <PageCtaStrip
        heading="Have a car to trade in or sell for instant cash?"
        subheading="Get a free 20-minute valuation at our Al Quoz 3 facility and apply the amount toward your next car—or walk out with cash on the spot."
      />
    </main>
  );
}

export default function MotorDetailsPage({ params }) {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />
      <Suspense
        fallback={
          <main className="flex-1 bg-[#F8F7F5] py-24 text-center text-[14px] text-[#64748B]">
            Loading showroom vehicle specification...
          </main>
        }
      >
        <MotorDetailsBody params={params} />
      </Suspense>
      <Footer />
    </div>
  );
}
