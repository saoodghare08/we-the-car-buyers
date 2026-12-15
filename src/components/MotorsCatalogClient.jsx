"use client";

import { useState } from "react";
import Image from "next/image";
import Link from "next/link";
import { ArrowRight, Gauge, ShieldCheck, MapPin, Search } from "lucide-react";
import { MOTORS_INVENTORY, BUY_CAR_CATEGORIES } from "@/data/carsData";

export default function MotorsCatalogClient({ cars = MOTORS_INVENTORY }) {
  const [activeCategory, setActiveCategory] = useState("all");
  const [query, setQuery] = useState("");

  const sourceCars = Array.isArray(cars) ? cars : MOTORS_INVENTORY;

  const filtered = sourceCars.filter((car) => {
    const matchesCategory =
      activeCategory === "all"
        ? true
        : activeCategory === "recent"
        ? car.year >= 2023
        : car.category === activeCategory;

    const q = query.trim().toLowerCase();
    const matchesQuery =
      !q ||
      car.title.toLowerCase().includes(q) ||
      String(car.year).includes(q) ||
      car.trim.toLowerCase().includes(q);

    return matchesCategory && matchesQuery;
  });

  return (
    <div className="space-y-8">
      {/* Filter & Search Bar */}
      <div className="rounded-2xl bg-white border border-[#E4E3DE] p-4 sm:p-5 flex flex-col lg:flex-row lg:items-center justify-between gap-4 shadow-[0_4px_18px_-6px_rgba(17,19,23,0.05)]">
        <div className="flex flex-wrap items-center gap-2">
          {BUY_CAR_CATEGORIES.map((cat) => {
            const selected = activeCategory === cat.id;
            return (
              <button
                key={cat.id}
                type="button"
                onClick={() => setActiveCategory(cat.id)}
                className={`px-4 py-2 rounded-lg text-[13px] font-semibold transition-colors cursor-pointer ${
                  selected
                    ? "bg-[#111317] text-white"
                    : "bg-[#F8F7F5] text-[#374151] hover:bg-[#EFECE6]"
                }`}
              >
                {cat.label}
              </button>
            );
          })}
        </div>

        <div className="relative w-full lg:w-76">
          <Search className="w-4 h-4 text-[#64748B] absolute left-3.5 top-1/2 -translate-y-1/2 pointer-events-none" />
          <input
            type="search"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            placeholder="Search make, model, or year..."
            aria-label="Search vehicles"
            className="w-full rounded-lg border border-[#DCDFE4] bg-white pl-9.5 pr-3.5 py-2 text-[13.5px] text-[#111317] placeholder:text-[#94A3B8] focus:outline-none focus:border-[#111317]"
          />
        </div>
      </div>

      {/* Results Grid */}
      {filtered.length === 0 ? (
        <div className="rounded-2xl bg-white border border-[#E4E3DE] p-12 text-center">
          <p className="text-[16px] font-bold text-[#111317]">
            No vehicles match &ldquo;{query}&rdquo;
          </p>
          <p className="text-[13.5px] text-[#64748B] mt-1">
            Reset filters or contact our Al Quoz showroom desk to source a
            specific model.
          </p>
          <button
            type="button"
            onClick={() => {
              setActiveCategory("all");
              setQuery("");
            }}
            className="mt-4 px-4 py-2 rounded-lg bg-[#111317] text-white text-[13px] font-semibold cursor-pointer"
          >
            Show All Vehicles
          </button>
        </div>
      ) : (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
          {filtered.map((car) => (
            <Link
              key={car.id}
              href={`/motors/${car.slug}`}
              className="group bg-white rounded-2xl overflow-hidden border border-[#E4E3DE] shadow-[0_6px_22px_-6px_rgba(17,19,23,0.06)] hover:shadow-[0_16px_34px_-8px_rgba(17,19,23,0.14)] hover:border-[#9C2F2A]/45 hover:-translate-y-0.5 transition-all duration-200 flex flex-col"
            >
              <div className="relative aspect-16/10 w-full overflow-hidden bg-[#E7E6E2]">
                <Image
                  src={car.image}
                  alt={`${car.year} ${car.title} — ${car.spec}`}
                  fill
                  sizes="(max-width: 640px) 100vw, (max-width: 1024px) 50vw, 33vw"
                  className="object-cover group-hover:scale-[1.03] transition-transform duration-300"
                />
                <div className="absolute top-3 left-3 flex items-center gap-1.5">
                  <span className="px-2.5 py-1 rounded-md bg-[#111317]/88 text-white text-[11px] font-bold tabular-nums">
                    {car.year}
                  </span>
                  <span className="px-2.5 py-1 rounded-md bg-white/94 text-[#111317] text-[11px] font-semibold">
                    {car.spec}
                  </span>
                </div>
              </div>

              <div className="p-5 flex-1 flex flex-col justify-between">
                <div>
                  <div className="flex items-center justify-between gap-2 text-[11.5px] font-medium text-[#9C2F2A] mb-1.5">
                    <span className="inline-flex items-center gap-1">
                      <ShieldCheck className="w-3.5 h-3.5 shrink-0" />
                      {car.badge}
                    </span>
                    <span className="inline-flex items-center gap-1 text-[#64748B]">
                      <MapPin className="w-3 h-3 shrink-0" />
                      {car.location}
                    </span>
                  </div>

                  <h2 className="text-[17px] font-bold text-[#111317] group-hover:text-[#9C2F2A] transition-colors leading-snug">
                    {car.year} {car.title}
                  </h2>

                  <p className="text-[13px] text-[#64748B] mt-1">
                    {car.trim} • {car.transmission}
                  </p>

                  <div className="mt-3.5 pt-3 border-t border-[#F0EFEA] flex items-center justify-between text-[12.5px] text-[#4B5563]">
                    <span className="inline-flex items-center gap-1.5 font-medium tabular-nums">
                      <Gauge className="w-3.75 h-3.75 text-[#64748B]" />
                      {car.mileage}
                    </span>
                    <span className="text-[#64748B] tabular-nums">
                      Est. {car.monthlyEmi}
                    </span>
                  </div>
                </div>

                <div className="mt-4 pt-3.5 border-t border-[#EAE9E4] flex items-center justify-between">
                  <span className="text-[18px] font-extrabold text-[#111317] tabular-nums tracking-tight">
                    {car.formattedPrice}
                  </span>
                  <span className="inline-flex items-center gap-1 text-[13px] font-semibold text-[#111317] group-hover:text-[#9C2F2A] transition-colors">
                    <span>View Details</span>
                    <ArrowRight className="w-3.75 h-3.75 group-hover:translate-x-0.5 transition-transform duration-150" />
                  </span>
                </div>
              </div>
            </Link>
          ))}
        </div>
      )}
    </div>
  );
}

