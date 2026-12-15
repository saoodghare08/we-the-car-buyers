"use client";

import { useState, useEffect, useCallback } from "react";
import Image from "next/image";
import { X, ChevronLeft, ChevronRight, ZoomIn, Trash2 } from "lucide-react";

export default function ReviewPhotoGallery({
  images = [],
  customerName = "Customer",
  vehicle = "",
  variant = "light",
  onRemoveImage = null,
}) {
  const validImages = Array.isArray(images) ? images.filter(Boolean) : [];
  const [activeIndex, setActiveIndex] = useState(null);

  const isOpen =
    activeIndex !== null &&
    activeIndex >= 0 &&
    activeIndex < validImages.length;

  const closeLightbox = useCallback(() => {
    setActiveIndex(null);
  }, []);

  const showPrev = useCallback(() => {
    setActiveIndex((prev) =>
      prev === null
        ? null
        : (prev - 1 + validImages.length) % validImages.length
    );
  }, [validImages.length]);

  const showNext = useCallback(() => {
    setActiveIndex((prev) =>
      prev === null ? null : (prev + 1) % validImages.length
    );
  }, [validImages.length]);

  useEffect(() => {
    if (!isOpen) return undefined;

    const handleKeyDown = (e) => {
      if (e.key === "Escape") closeLightbox();
      if (e.key === "ArrowLeft" && validImages.length > 1) showPrev();
      if (e.key === "ArrowRight" && validImages.length > 1) showNext();
    };

    window.addEventListener("keydown", handleKeyDown);
    return () => window.removeEventListener("keydown", handleKeyDown);
  }, [isOpen, validImages.length, closeLightbox, showPrev, showNext]);

  if (validImages.length === 0) return null;

  const isDark = variant === "dark";

  return (
    <>
      <div className="mt-3.5 flex flex-wrap items-center gap-2.5">
        {validImages.map((url, idx) => (
          <div
            key={`${url}-${idx}`}
            className={`group relative w-22 h-22 sm:w-24 sm:h-24 rounded-xl overflow-hidden border transition-colors ${
              isDark
                ? "border-white/15 hover:border-[#E04840] bg-[#111317]"
                : "border-[#E4E3DE] hover:border-[#9C2F2A] bg-[#F8F7F5]"
            }`}
          >
            <button
              type="button"
              onClick={() => setActiveIndex(idx)}
              aria-label={`View photo ${idx + 1} from ${customerName}`}
              className="relative w-full h-full block cursor-pointer focus:outline-none"
            >
              <Image
                src={url}
                alt={`${customerName}${vehicle ? ` — ${vehicle}` : ""} photo ${idx + 1}`}
                fill
                sizes="96px"
                unoptimized
                className="object-cover transition-transform duration-200 group-hover:scale-105"
              />
              <span className="absolute inset-0 bg-black/0 group-hover:bg-black/28 transition-colors flex items-center justify-center">
                <ZoomIn className="w-4 h-4 text-white opacity-0 group-hover:opacity-100 transition-opacity drop-shadow-sm" />
              </span>
            </button>

            {typeof onRemoveImage === "function" && (
              <button
                type="button"
                onClick={(e) => {
                  e.stopPropagation();
                  onRemoveImage(url);
                }}
                title="Remove photo from review"
                aria-label="Remove photo from review"
                className="absolute top-1 right-1 z-10 w-6 h-6 rounded-md bg-[#111317]/85 hover:bg-[#9C2F2A] text-white flex items-center justify-center transition-colors cursor-pointer"
              >
                <Trash2 className="w-3.25 h-3.25" />
              </button>
            )}
          </div>
        ))}
      </div>

      {isOpen && (
        <div
          className="fixed inset-0 z-50 bg-[#0B0D10]/92 flex items-center justify-center p-4 sm:p-6"
          role="dialog"
          aria-modal="true"
          aria-label={`Review photo from ${customerName}`}
          onClick={closeLightbox}
        >
          {/* Top Bar */}
          <div
            className="absolute top-4 left-4 right-4 flex items-center justify-between gap-4 z-10"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="px-3.5 py-1.5 rounded-lg bg-white/10 border border-white/15 text-white text-[12.5px]">
              <span className="font-bold">{customerName}</span>
              {vehicle && (
                <span className="text-white/70"> • {vehicle}</span>
              )}
              {validImages.length > 1 && (
                <span className="ml-2 font-mono text-[#F26B64] tabular-nums">
                  {activeIndex + 1} / {validImages.length}
                </span>
              )}
            </div>

            <button
              type="button"
              onClick={closeLightbox}
              aria-label="Close photo preview"
              className="w-10 h-10 rounded-xl bg-white/10 hover:bg-[#9C2F2A] border border-white/15 text-white flex items-center justify-center transition-colors cursor-pointer"
            >
              <X className="w-5 h-5" />
            </button>
          </div>

          {/* Previous Arrow */}
          {validImages.length > 1 && (
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                showPrev();
              }}
              aria-label="Previous photo"
              className="absolute left-3 sm:left-6 z-10 w-10 h-10 sm:w-11 sm:h-11 rounded-xl bg-white/10 hover:bg-[#9C2F2A] border border-white/15 text-white flex items-center justify-center transition-colors cursor-pointer"
            >
              <ChevronLeft className="w-5 h-5" />
            </button>
          )}

          {/* Enlarged Image Frame */}
          <div
            className="relative w-full max-w-4xl h-[72vh] sm:h-[80vh]"
            onClick={(e) => e.stopPropagation()}
          >
            <Image
              src={validImages[activeIndex]}
              alt={`${customerName} review photo ${activeIndex + 1}`}
              fill
              sizes="(max-width: 1024px) 95vw, 900px"
              unoptimized
              className="object-contain rounded-xl"
            />
          </div>

          {/* Next Arrow */}
          {validImages.length > 1 && (
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                showNext();
              }}
              aria-label="Next photo"
              className="absolute right-3 sm:right-6 z-10 w-10 h-10 sm:w-11 sm:h-11 rounded-xl bg-white/10 hover:bg-[#9C2F2A] border border-white/15 text-white flex items-center justify-center transition-colors cursor-pointer"
            >
              <ChevronRight className="w-5 h-5" />
            </button>
          )}
        </div>
      )}
    </>
  );
}
