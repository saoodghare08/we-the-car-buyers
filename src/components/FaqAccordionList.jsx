"use client";

import { useState } from "react";
import { ChevronDown } from "lucide-react";

export default function FaqAccordionList({
  items = [],
  enableCategoryFilter = false,
}) {
  const categories = enableCategoryFilter
    ? ["All Questions", ...new Set(items.map((i) => i.category).filter(Boolean))]
    : [];

  const [selectedCategory, setSelectedCategory] = useState("All Questions");
  const [openIndex, setOpenIndex] = useState(0);

  const visibleItems =
    !enableCategoryFilter || selectedCategory === "All Questions"
      ? items
      : items.filter((i) => i.category === selectedCategory);

  return (
    <div className="space-y-6">
      {enableCategoryFilter && categories.length > 1 && (
        <div
          className="flex flex-wrap items-center gap-2 pb-2"
          role="tablist"
          aria-label="Filter FAQ categories"
        >
          {categories.map((cat) => {
            const active = selectedCategory === cat;
            return (
              <button
                key={cat}
                type="button"
                role="tab"
                aria-selected={active}
                onClick={() => {
                  setSelectedCategory(cat);
                  setOpenIndex(0);
                }}
                className={`px-4 py-2 rounded-lg text-[13px] font-semibold transition-colors cursor-pointer ${
                  active
                    ? "bg-[#111317] text-white"
                    : "bg-white text-[#374151] border border-[#DCDFE4] hover:border-[#9C2F2A]/50"
                }`}
              >
                {cat}
              </button>
            );
          })}
        </div>
      )}

      <div className="space-y-3">
        {visibleItems.map((faq, idx) => {
          const isOpen = openIndex === idx;
          return (
            <div
              key={faq.question}
              className={`rounded-xl bg-white border transition-colors duration-150 ${
                isOpen
                  ? "border-[#9C2F2A]/45 shadow-[0_6px_20px_-8px_rgba(17,19,23,0.08)]"
                  : "border-[#E4E3DE] hover:border-[#111317]/30"
              }`}
            >
              <button
                type="button"
                onClick={() => setOpenIndex(isOpen ? -1 : idx)}
                aria-expanded={isOpen}
                className="w-full text-left px-5 sm:px-6 py-4.5 flex items-center justify-between gap-4 cursor-pointer"
              >
                <div>
                  {faq.category && (
                    <span className="block text-[11px] font-mono font-semibold uppercase tracking-wider text-[#9C2F2A] mb-1">
                      {faq.category}
                    </span>
                  )}
                  <span className="text-[15px] sm:text-[16px] font-bold text-[#111317] leading-snug">
                    {faq.question}
                  </span>
                </div>
                <ChevronDown
                  className={`w-4.5 h-4.5 shrink-0 transition-transform duration-200 ${
                    isOpen ? "rotate-180 text-[#9C2F2A]" : "text-[#64748B]"
                  }`}
                />
              </button>

              {isOpen && (
                <div className="px-5 sm:px-6 pb-5 pt-0.5 text-[14px] sm:text-[14.5px] text-[#4B5563] leading-[1.7] border-t border-[#F2F1EE]">
                  <p className="pt-3">{faq.answer}</p>
                </div>
              )}
            </div>
          );
        })}
      </div>
    </div>
  );
}

