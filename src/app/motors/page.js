import { Suspense } from "react";
import { connection } from "next/server";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import PageHero from "@/components/PageHero";
import MotorsCatalogClient from "@/components/MotorsCatalogClient";
import PageCtaStrip from "@/components/PageCtaStrip";
import { getPublicCars } from "@/lib/repositories/carsRepo";

export const metadata = {
  title:
    "Inspected Pre-Owned Cars in Dubai | Motors Showroom | We The Car Buyers",
  description:
    "Browse RTA-inspected GCC-spec SUVs, luxury sedans, and warrantied vehicles available for immediate viewing and transfer at We The Car Buyers Al Quoz 3, Dubai.",
};

async function LiveMotorsCatalog() {
  await connection();
  const cars = await getPublicCars();
  return <MotorsCatalogClient cars={cars} />;
}

export default function MotorsArchivePage() {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />

      <main className="flex-1">
        <PageHero
          eyebrow="RTA-Inspected Pre-Owned Showroom • Al Quoz 3, Dubai"
          title="Available Motors Inventory"
          subtitle="Every pre-owned SUV and executive sedan in our Dubai showroom is physically inspected, verified for RTA history, and ready for same-day ownership transfer."
          breadcrumbs={[{ label: "Motors" }]}
        />

        <section className="py-14 sm:py-18 bg-[#F2F1EE]">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
            <Suspense
              fallback={
                <div className="rounded-2xl bg-white border border-[#E4E3DE] py-16 text-center text-[14px] text-[#64748B]">
                  Loading available showroom inventory...
                </div>
              }
            >
              <LiveMotorsCatalog />
            </Suspense>
          </div>
        </section>

        <PageCtaStrip
          heading="Want to trade in or sell your current car first?"
          subheading="Get an instant 20-minute cash offer at our Al Quoz showroom or apply your car's equity directly toward any vehicle in stock."
        />
      </main>

      <Footer />
    </div>
  );
}
