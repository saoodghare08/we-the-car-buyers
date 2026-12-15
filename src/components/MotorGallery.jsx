"use client";

import { useState } from "react";
import Image from "next/image";

export default function MotorGallery({ images = [], title = "", year = "" }) {
  const safeImages = images.length > 0 ? images : ["/images/car-porsche-macan.webp"];
  const [activeIndex, setActiveIndex] = useState(0);

  return (
    <div className="space-y-3">
      {/* Main Showroom Stage */}
      <div className="relative aspect-16/10 w-full rounded-2xl overflow-hidden bg-[#111317] border border-[#E4E3DE] shadow-[0_14px_34px_-12px_rgba(17,19,23,0.14)]">
        <Image
          src={safeImages[activeIndex]}
          alt={`${year} ${title} — Photo ${activeIndex + 1}`}
          fill
          preload
          sizes="(max-width: 1024px) 100vw, 60vw"
          className="object-cover"
        />

        {safeImages.length > 1 && (
          <div className="absolute bottom-3 right-3 px-3 py-1 rounded-full bg-[#111317]/80 backdrop-blur-xs text-white text-[11.5px] font-mono font-semibold tabular-nums">
            {activeIndex + 1} / {safeImages.length}
          </div>
        )}
      </div>

      {/* Thumbnail Strip (when multiple gallery photos exist) */}
      {safeImages.length > 1 && (
        <div className="grid grid-cols-3 sm:grid-cols-4 gap-3">
          {safeImages.map((imgSrc, idx) => {
            const isSelected = idx === activeIndex;
            return (
              <button
                key={imgSrc}
                type="button"
                onClick={() => setActiveIndex(idx)}
                aria-label={`View vehicle photo ${idx + 1}`}
                className={`relative aspect-16/10 rounded-xl overflow-hidden border-2 transition-all cursor-pointer ${
                  isSelected
                    ? "border-[#9C2F2A] ring-2 ring-[#9C2F2A]/20"
                    : "border-[#E4E3DE] opacity-75 hover:opacity-100"
                }`}
              >
                <Image
                  src={imgSrc}
                  alt={`${title} thumbnail ${idx + 1}`}
                  fill
                  sizes="180px"
                  className="object-cover"
                />
              </button>
            );
          })}
        </div>
      )}
    </div>
  );
}

