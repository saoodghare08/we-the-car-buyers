"use client";

import { useState } from "react";
import Image from "next/image";
import Link from "next/link";
import { ArrowRight, Gauge, ShieldCheck, MapPin } from "lucide-react";
import { FEATURED_BUY_CARS, BUY_CAR_CATEGORIES } from "@/data/carsData";

export default function BuyCarsSection({ cars = FEATURED_BUY_CARS }) {
  const [activeCategory, setActiveCategory] = useState("all");

  const sourceCars = Array.isArray(cars) ? cars : FEATURED_BUY_CARS;

  const filteredCars = sourceCars.filter((car) => {
    if (activeCategory === "all") return true;
    if (activeCategory === "recent") return car.year >= 2023;
    return car.category === activeCategory;
  });

  return (
    <section
      id="buy-a-car"
      className="bg-[#F2F1EE] py-16 sm:py-20 border-b border-[#E5E4DF] scroll-mt-28"
    >
      <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
        {/* Top Header & Category Filter Bar */}
        <div className="flex flex-col lg:flex-row lg:items-end justify-between gap-6 pb-9 border-b border-[#E0DFDA]">
          <div className="max-w-xl">
            <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A] mb-2">
              RTA-Inspected UAE Inventory
            </span>
            <h2 className="text-[27px] sm:text-[32px] font-extrabold text-[#111317] tracking-[-0.02em] leading-[1.18]">
              Looking to buy instead?
            </h2>
            <p className="mt-2.5 text-[14.5px] text-[#4B5563] leading-relaxed">
              Every pre-owned vehicle in our Al Quoz showroom passes a 140-point
              mechanical, chassis, and RTA history inspection—ready for
              same-day ownership transfer.
            </p>
          </div>

          {/* Engineered Filter Pills */}
          <div
            className="flex flex-wrap items-center gap-2"
            role="tablist"
            aria-label="Filter available vehicles"
          >
            {BUY_CAR_CATEGORIES.map((cat) => {
              const isSelected = activeCategory === cat.id;
              return (
                <button
                  key={cat.id}
                  type="button"
                  role="tab"
                  aria-selected={isSelected}
                  onClick={() => setActiveCategory(cat.id)}
                  className={`px-4 py-2 rounded-lg text-[13px] font-semibold transition-all duration-150 cursor-pointer ${
                    isSelected
                      ? "bg-[#111317] text-white shadow-xs"
                      : "bg-white text-[#374151] border border-[#DCDFE4] hover:border-[#9C2F2A]/50 hover:text-[#111317]"
                  }`}
                >
                  {cat.label}
                </button>
              );
            })}
          </div>
        </div>

        {/* 8-Card Expanded Showroom Grid */}
        <div className="mt-9 grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5 sm:gap-6">
          {filteredCars.map((car) => (
            <Link
              key={car.id}
              href={`/motors/${car.slug}`}
              className="group bg-white rounded-[14px] overflow-hidden border border-[#E4E3DE] shadow-[0_4px_18px_-4px_rgba(17,19,23,0.06)] hover:shadow-[0_14px_30px_-8px_rgba(17,19,23,0.14)] hover:border-[#9C2F2A]/40 hover:-translate-y-0.5 transition-all duration-200 flex flex-col"
            >
              {/* Vehicle Photo + Spec Badges */}
              <div className="relative aspect-16/10 w-full overflow-hidden bg-[#E7E6E2]">
                <Image
                  src={car.image}
                  alt={`${car.year} ${car.title} — ${car.spec}`}
                  fill
                  sizes="(max-width: 640px) 100vw, (max-width: 1024px) 50vw, 25vw"
                  className="object-cover group-hover:scale-[1.03] transition-transform duration-300"
                />

                {/* Top-left Year & Spec Pill */}
                <div className="absolute top-3 left-3 flex items-center gap-1.5">
                  <span className="px-2.5 py-1 rounded-md bg-[#111317]/88 backdrop-blur-xs text-white text-[11px] font-bold tabular-nums tracking-tight">
                    {car.year}
                  </span>
                  <span className="px-2.5 py-1 rounded-md bg-white/92 backdrop-blur-xs text-[#111317] text-[11px] font-semibold">
                    {car.spec}
                  </span>
                </div>
              </div>

              {/* Structured Vehicle Data Body */}
              <div className="p-4 sm:p-5 flex-1 flex flex-col justify-between">
                <div>
                  <div className="flex items-center justify-between gap-2 text-[11.5px] font-medium text-[#9C2F2A] mb-1">
                    <span className="inline-flex items-center gap-1">
                      <ShieldCheck className="w-3.5 h-3.5 shrink-0" />
                      {car.badge}
                    </span>
                    <span className="inline-flex items-center gap-1 text-[#64748B]">
                      <MapPin className="w-3 h-3 shrink-0" />
                      Dubai
                    </span>
                  </div>

                  <h3 className="text-[15.5px] font-bold text-[#111317] group-hover:text-[#9C2F2A] transition-colors leading-snug">
                    {car.title}
                  </h3>

                  <p className="text-[12.5px] text-[#64748B] mt-1">
                    {car.trim} • {car.transmission}
                  </p>

                  {/* Mileage & Condition Strip */}
                  <div className="mt-3 pt-3 border-t border-[#F0EFEA] flex items-center justify-between text-[12px] text-[#4B5563]">
                    <span className="inline-flex items-center gap-1.5 font-medium tabular-nums">
                      <Gauge className="w-3.5 h-3.5 text-[#64748B]" />
                      {car.mileage}
                    </span>
                    <span className="text-[#64748B] tabular-nums">
                      Est. {car.monthlyEmi}
                    </span>
                  </div>
                </div>

                {/* Price & Action Footer */}
                <div className="mt-4 pt-3 border-t border-[#EAE9E4] flex items-center justify-between">
                  <span className="text-[17px] font-extrabold text-[#111317] tabular-nums tracking-[-0.015em]">
                    {car.formattedPrice}
                  </span>
                  <span className="inline-flex items-center gap-1 text-[12.5px] font-semibold text-[#111317] group-hover:text-[#9C2F2A] transition-colors">
                    <span>View Details</span>
                    <ArrowRight className="w-3.5 h-3.5 group-hover:translate-x-0.5 transition-transform duration-150" />
                  </span>
                </div>
              </div>
            </Link>
          ))}
        </div>

        {/* Bottom Showroom Bar */}
        <div className="mt-9 flex flex-col sm:flex-row sm:items-center justify-between gap-4 pt-6 border-t border-[#E0DFDA]">
          <p className="text-[13.5px] text-[#4B5563]">
            Explore full vehicle specifications, inspection history, and
            auto-finance options across our Al Quoz inventory.
          </p>
          <div className="flex flex-wrap items-center gap-4 shrink-0">
            <Link
              href="/motors"
              className="inline-flex items-center gap-2 bg-[#111317] hover:bg-[#9C2F2A] text-white text-[13.5px] font-semibold px-5 py-2.5 rounded-lg transition-colors"
            >
              <span>Browse All Showroom Cars</span>
              <ArrowRight className="w-4 h-4" />
            </Link>
          </div>
        </div>
      </div>
    </section>
  );
}
