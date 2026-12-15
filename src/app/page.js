import { Suspense } from "react";
import { connection } from "next/server";
import Navbar from "@/components/Navbar";
import HeroSection from "@/components/HeroSection";
import ValuationBar from "@/components/ValuationBar";
import TrustBar from "@/components/TrustBar";
import ProcessSteps from "@/components/ProcessSteps";
import BuyCarsSection from "@/components/BuyCarsSection";
import WhyChooseSection from "@/components/WhyChooseSection";
import TestimonialsSection from "@/components/TestimonialsSection";
import FaqSection from "@/components/FaqSection";
import Footer from "@/components/Footer";
import { getFeaturedHomeCars } from "@/lib/repositories/carsRepo";
import { getApprovedReviews } from "@/lib/repositories/reviewsRepo";
import { getHomeFaqs } from "@/lib/repositories/faqsRepo";
import { getBusinessContactSettings } from "@/lib/repositories/settingsRepo";

async function DynamicHomeBuyCars() {
  await connection();
  const cars = await getFeaturedHomeCars(8);
  return <BuyCarsSection cars={cars} />;
}

async function DynamicHomeTestimonials() {
  await connection();
  const approved = await getApprovedReviews(3);
  const mapped = approved.map((rev) => ({
    id: rev.id,
    name: rev.name,
    location: rev.date || "Dubai, UAE",
    carSold: rev.vehicle || "UAE Vehicle",
    tag: rev.verified ? "Verified Seller" : "Customer Review",
    quote: rev.review,
    images: Array.isArray(rev.images) ? rev.images : [],
  }));
  return <TestimonialsSection items={mapped} />;
}

async function DynamicHomeFaqSection() {
  await connection();
  const [faqs, contact] = await Promise.all([
    getHomeFaqs(6),
    getBusinessContactSettings(),
  ]);
  return (
    <FaqSection
      faqs={faqs}
      requiredDocuments={contact.requiredDocuments}
    />
  );
}

export default function HomePage() {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />

      <main className="flex-1">
        {/* Hero Banner */}
        <HeroSection />

        {/* Overlapping Valuation Bar + 4-Pillar Trust Strip */}
        <section
          aria-label="Car Valuation and Trust Credentials"
          className="bg-[#F8F7F5] border-b border-[#E6E5E1]"
        >
          <ValuationBar />
          <TrustBar />
        </section>

        {/* 3-Step Selling Process */}
        <ProcessSteps />

        {/* Live Pre-Owned Cars Showcase (Excludes Sold Vehicles) */}
        <Suspense fallback={<BuyCarsSection />}>
          <DynamicHomeBuyCars />
        </Suspense>

        {/* Section 1 Below: What We Buy & Why UAE Sellers Choose Us */}
        <WhyChooseSection />

        {/* Section 2 Below: Live Approved Seller Reviews */}
        <Suspense fallback={<TestimonialsSection />}>
          <DynamicHomeTestimonials />
        </Suspense>

        {/* Section 3 Below: Required Documents Checklist & Interactive FAQs */}
        <Suspense fallback={<FaqSection />}>
          <DynamicHomeFaqSection />
        </Suspense>
      </main>

      <Footer />
    </div>
  );
}
