import Link from "next/link";
import { Star, CheckCircle2, ArrowRight } from "lucide-react";
import { SELLER_TESTIMONIALS } from "@/data/carsData";
import ReviewPhotoGallery from "./ReviewPhotoGallery";

export default function TestimonialsSection({ items = SELLER_TESTIMONIALS }) {
  const displayItems =
    Array.isArray(items) && items.length > 0 ? items : SELLER_TESTIMONIALS;

  return (
    <section className="bg-[#111317] text-white py-18 sm:py-22 border-b border-white/10">
      <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
        {/* Section Header + Aggregate Trust Score */}
        <div className="flex flex-col md:flex-row md:items-end justify-between gap-6 pb-10 border-b border-white/10">
          <div className="max-w-xl">
            <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.14em] text-[#E04840] mb-2">
              Verified Seller Transactions
            </span>
            <h2 className="text-[27px] sm:text-[33px] font-extrabold text-white tracking-[-0.02em] leading-[1.18]">
              Trusted by thousands of car owners across the UAE
            </h2>
          </div>

          {/* Engineered Rating Pill */}
          <div className="inline-flex items-center gap-4 px-5 py-3.5 rounded-xl bg-white/4 border border-white/10 self-start md:self-auto">
            <div>
              <div className="flex items-center gap-1 text-[#E04840]">
                {Array.from({ length: 5 }).map((_, i) => (
                  <Star
                    key={i}
                    className="w-4 h-4 fill-[#E04840] text-[#E04840]"
                  />
                ))}
              </div>
              <div className="text-[12px] text-white/65 mt-1">
                Verified Google &amp; Seller Reviews
              </div>
            </div>
            <div className="h-9 w-px bg-white/15" aria-hidden="true" />
            <div className="text-right">
              <div className="text-[22px] font-extrabold text-white tabular-nums leading-none">
                4.9<span className="text-[14px] text-white/50">/5</span>
              </div>
              <div className="text-[11px] font-mono uppercase tracking-wider text-emerald-400 mt-1">
                Same-Day Payout
              </div>
            </div>
          </div>
        </div>

        {/* 3 Seller Case Study Cards */}
        <div className="mt-10 grid grid-cols-1 lg:grid-cols-3 gap-6">
          {displayItems.map((item, idx) => (
            <article
              key={item.id || `${item.name}-${idx}`}
              className="rounded-[14px] bg-[#181B21] border border-white/10 p-6 sm:p-7 flex flex-col justify-between"
            >
              <div>
                {/* Vehicle Sold Header Tag */}
                <div className="flex flex-wrap items-center justify-between gap-2 pb-4 mb-5 border-b border-white/10">
                  <span className="text-[12.5px] font-bold text-white tracking-tight">
                    Sold: {item.carSold}
                  </span>
                  <span className="inline-flex items-center gap-1 text-[11px] font-semibold text-[#F26B64] bg-[#9C2F2A]/20 border border-[#9C2F2A]/35 px-2.5 py-0.5 rounded-full">
                    {item.tag}
                  </span>
                </div>

                <p className="text-[14.5px] text-white/85 leading-[1.68]">
                  &ldquo;{item.quote}&rdquo;
                </p>

                {Array.isArray(item.images) && item.images.length > 0 && (
                  <ReviewPhotoGallery
                    images={item.images}
                    customerName={item.name}
                    vehicle={item.carSold}
                    variant="dark"
                  />
                )}
              </div>

              <div className="mt-6 pt-4 border-t border-white/8 flex items-center justify-between">
                <div>
                  <div className="text-[14px] font-bold text-white">
                    {item.name}
                  </div>
                  <div className="text-[12px] text-white/55">
                    {item.location}
                  </div>
                </div>
                <span className="inline-flex items-center gap-1 text-[11.5px] font-medium text-emerald-400">
                  <CheckCircle2 className="w-3.5 h-3.5" />
                  Verified Seller
                </span>
              </div>
            </article>
          ))}
        </div>

        <div className="mt-9 pt-6 border-t border-white/10 flex flex-col sm:flex-row sm:items-center justify-between gap-4">
          <p className="text-[13.5px] text-white/65">
            Sold or bought a vehicle with us recently? Read verified customer
            stories or share your own review.
          </p>
          <Link
            href="/see-and-add-reviews"
            className="inline-flex items-center gap-2 text-[14px] font-bold text-[#F26B64] hover:text-white transition-colors group shrink-0"
          >
            <span className="underline underline-offset-4 decoration-[#F26B64]/70">
              See all reviews &amp; add yours
            </span>
            <ArrowRight className="w-4 h-4 transition-transform duration-150 group-hover:translate-x-0.5" />
          </Link>
        </div>
      </div>
    </section>
  );
}
