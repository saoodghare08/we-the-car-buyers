"use client";

import { useState } from "react";
import Link from "next/link";
import { ChevronDown, Check, FileCheck2, ArrowRight } from "lucide-react";
import { HOME_FAQS, REQUIRED_DOCUMENTS } from "@/data/carsData";

export default function FaqSection({
  faqs = HOME_FAQS,
  requiredDocuments = REQUIRED_DOCUMENTS,
}) {
  const [openIndex, setOpenIndex] = useState(0);

  const displayFaqs =
    Array.isArray(faqs) && faqs.length > 0 ? faqs : HOME_FAQS;
  const displayDocs =
    Array.isArray(requiredDocuments) && requiredDocuments.length > 0
      ? requiredDocuments
      : REQUIRED_DOCUMENTS;

  return (
    <section
      id="faqs"
      className="bg-[#F8F7F5] py-18 sm:py-22 border-b border-[#E6E5E1] scroll-mt-28"
    >
      <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-10 lg:gap-14 items-start">
          {/* Left Column: Intro + Required RTA Documents Checklist */}
          <div className="lg:col-span-5 space-y-6">
            <div>
              <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A] mb-2">
                Paperwork &amp; Process Guide
              </span>
              <h2 className="text-[27px] sm:text-[32px] font-extrabold text-[#111317] tracking-[-0.02em] leading-[1.18]">
                Questions before selling your car?
              </h2>
              <p className="mt-2.5 text-[14.5px] text-[#4B5563] leading-relaxed">
                Everything you need to know about our 20-minute Al Quoz
                inspection, bank loan settlements, and instant RTA transfer.
              </p>
            </div>

            {/* Practical Seller Document Checklist Card */}
            <div className="bg-white rounded-[14px] border border-[#E4E3DE] p-6 shadow-[0_6px_22px_-8px_rgba(17,19,23,0.07)]">
              <div className="flex items-center gap-2.5 pb-4 border-b border-[#ECEBE7]">
                <FileCheck2 className="w-5 h-5 text-[#9C2F2A] shrink-0" />
                <h3 className="text-[15.5px] font-bold text-[#111317]">
                  What to bring for an on-the-spot sale
                </h3>
              </div>

              <ul className="mt-4 space-y-3">
                {displayDocs.map((doc) => (
                  <li
                    key={doc}
                    className="flex items-start gap-3 text-[13.5px] text-[#374151]"
                  >
                    <span className="w-5 h-5 rounded-full bg-[#FDF6F5] border border-[#9C2F2A]/30 text-[#9C2F2A] inline-flex items-center justify-center shrink-0 mt-0.5">
                      <Check className="w-3 h-3 stroke-[2.5]" />
                    </span>
                    <span>{doc}</span>
                  </li>
                ))}
              </ul>

              <div className="mt-5 pt-4 border-t border-[#ECEBE7] space-y-3">
                <p className="text-[12px] text-[#64748B]">
                  Missing a spare key or have expired Mulkiya registration? Let
                  our team know—we handle RTA renewal and transfer guidance
                  on-site.
                </p>
                <Link
                  href="/frequently-asked-questions"
                  className="inline-flex items-center gap-1.5 text-[13.5px] font-bold text-[#9C2F2A] hover:text-[#7A221E] transition-colors group"
                >
                  <span className="underline underline-offset-4 decoration-[#9C2F2A]/70">
                    View all frequently asked questions
                  </span>
                  <ArrowRight className="w-4 h-4 transition-transform duration-150 group-hover:translate-x-0.5" />
                </Link>
              </div>
            </div>
          </div>

          {/* Right Column: Interactive 6-Question FAQ Accordion */}
          <div className="lg:col-span-7 space-y-3">
            {displayFaqs.map((faq, idx) => {
              const isOpen = openIndex === idx;

              return (
                <div
                  key={faq.question}
                  className={`rounded-xl bg-white border transition-colors duration-150 ${isOpen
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
                    <span className="text-[15px] sm:text-[15.5px] font-bold text-[#111317] leading-snug">
                      {faq.question}
                    </span>
                    <ChevronDown
                      className={`w-4.5 h-4.5 shrink-0 transition-transform duration-200 ${isOpen
                        ? "rotate-180 text-[#9C2F2A]"
                        : "text-[#64748B]"
                        }`}
                    />
                  </button>

                  {isOpen && (
                    <div className="px-5 sm:px-6 pb-5 pt-0.5 text-[14px] text-[#4B5563] leading-[1.68] border-t border-[#F2F1EE]">
                      <p className="pt-3">{faq.answer}</p>
                    </div>
                  )}
                </div>
              );
            })}
          </div>
        </div>
      </div>
    </section>
  );
}

