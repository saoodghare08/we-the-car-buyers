"use client";

import { useState, useEffect, useRef, useMemo } from "react";
import Image from "next/image";
import {
  Star,
  CheckCircle2,
  MessageSquarePlus,
  ImagePlus,
  X,
  ArrowUpDown,
  ChevronLeft,
  ChevronRight,
} from "lucide-react";
import { INITIAL_CUSTOMER_REVIEWS } from "@/data/sitePagesData";
import { compressImageToWebp } from "@/utils/imageCompressor";
import ReviewPhotoGallery from "./ReviewPhotoGallery";

const MAX_PHOTOS = 3;
const REVIEWS_PER_PAGE = 8;
const ACCEPTED_TYPES = ["image/jpeg", "image/jpg", "image/png", "image/webp", "image/avif"];

const SORT_OPTIONS = [
  { value: "newest", label: "Newest First" },
  { value: "oldest", label: "Oldest First" },
  { value: "rating-high", label: "Highest Rated" },
  { value: "rating-low", label: "Lowest Rated" },
  { value: "photos-first", label: "With Photos First" },
];

function getReviewTimestamp(item) {
  if (item?.createdAt) {
    const ts = new Date(item.createdAt).getTime();
    if (!Number.isNaN(ts)) return ts;
  }
  if (item?.date) {
    const ts = new Date(item.date).getTime();
    if (!Number.isNaN(ts)) return ts;
  }
  return 0;
}

function buildPaginationItems(currentPage, totalPages) {
  if (totalPages <= 7) {
    return Array.from({ length: totalPages }, (_, idx) => idx + 1);
  }
  const pages = [1];
  const start = Math.max(2, currentPage - 1);
  const end = Math.min(totalPages - 1, currentPage + 1);

  if (start > 2) pages.push("ellipsis-start");
  for (let p = start; p <= end; p += 1) {
    pages.push(p);
  }
  if (end < totalPages - 1) pages.push("ellipsis-end");
  pages.push(totalPages);
  return pages;
}

export default function ReviewsBoard({
  initialReviews = INITIAL_CUSTOMER_REVIEWS,
}) {
  const reviews = useMemo(
    () =>
      Array.isArray(initialReviews) && initialReviews.length > 0
        ? initialReviews
        : INITIAL_CUSTOMER_REVIEWS,
    [initialReviews]
  );

  const [sortBy, setSortBy] = useState("newest");
  const [currentPage, setCurrentPage] = useState(1);
  const feedTopRef = useRef(null);

  const sortedReviews = useMemo(() => {
    const list = [...reviews];
    list.sort((a, b) => {
      const timeA = getReviewTimestamp(a);
      const timeB = getReviewTimestamp(b);
      const idA = Number(a.dbId) || 0;
      const idB = Number(b.dbId) || 0;

      if (sortBy === "oldest") {
        return timeA - timeB || idA - idB;
      }
      if (sortBy === "rating-high") {
        return (b.rating || 5) - (a.rating || 5) || timeB - timeA || idB - idA;
      }
      if (sortBy === "rating-low") {
        return (a.rating || 5) - (b.rating || 5) || timeB - timeA || idB - idA;
      }
      if (sortBy === "photos-first") {
        const photosA = Array.isArray(a.images) ? a.images.length : 0;
        const photosB = Array.isArray(b.images) ? b.images.length : 0;
        if ((photosB > 0) !== (photosA > 0)) {
          return photosB > 0 ? 1 : -1;
        }
        return photosB - photosA || timeB - timeA || idB - idA;
      }
      // Default: newest
      return timeB - timeA || idB - idA;
    });
    return list;
  }, [reviews, sortBy]);

  const totalPages = Math.max(
    1,
    Math.ceil(sortedReviews.length / REVIEWS_PER_PAGE)
  );
  const safePage = Math.min(currentPage, totalPages);
  const startIndex = (safePage - 1) * REVIEWS_PER_PAGE;
  const paginatedReviews = sortedReviews.slice(
    startIndex,
    startIndex + REVIEWS_PER_PAGE
  );
  const pageItems = buildPaginationItems(safePage, totalPages);

  const handlePageChange = (nextPage) => {
    const clamped = Math.max(1, Math.min(totalPages, nextPage));
    setCurrentPage(clamped);
    if (feedTopRef.current) {
      feedTopRef.current.scrollIntoView({ behavior: "smooth", block: "start" });
    }
  };

  const [rating, setRating] = useState(5);
  const [title, setTitle] = useState("");
  const [reviewText, setReviewText] = useState("");
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [vehicle, setVehicle] = useState("");
  const [website, setWebsite] = useState("");
  const [selectedPhotos, setSelectedPhotos] = useState([]);
  const [errors, setErrors] = useState({});
  const [submitting, setSubmitting] = useState(false);
  const [submitError, setSubmitError] = useState("");
  const [justSubmitted, setJustSubmitted] = useState(false);

  const fileInputRef = useRef(null);
  const photosRef = useRef([]);

  useEffect(() => {
    photosRef.current = selectedPhotos;
  }, [selectedPhotos]);

  useEffect(() => {
    return () => {
      for (const item of photosRef.current) {
        if (item.previewUrl) URL.revokeObjectURL(item.previewUrl);
      }
    };
  }, []);

  const handlePhotoSelect = (e) => {
    const incoming = Array.from(e.target.files || []);
    e.target.value = "";
    if (incoming.length === 0) return;

    setErrors((prev) => ({ ...prev, photos: "" }));

    const validIncoming = [];
    for (const file of incoming) {
      if (!ACCEPTED_TYPES.includes(file.type)) {
        setErrors((prev) => ({
          ...prev,
          photos: "Only JPG, PNG, WebP, or AVIF photos are supported.",
        }));
        continue;
      }
      if (file.size > 12 * 1024 * 1024) {
        setErrors((prev) => ({
          ...prev,
          photos: "Please select photos under 12 MB each.",
        }));
        continue;
      }
      validIncoming.push(file);
    }

    if (validIncoming.length === 0) return;

    setSelectedPhotos((prev) => {
      const slotsLeft = MAX_PHOTOS - prev.length;
      if (slotsLeft <= 0) {
        setErrors((ePrev) => ({
          ...ePrev,
          photos: `You can attach up to ${MAX_PHOTOS} photos per review.`,
        }));
        return prev;
      }

      const toAdd = validIncoming.slice(0, slotsLeft).map((file) => ({
        id: `${Date.now()}-${Math.random().toString(36).slice(2, 8)}`,
        file,
        previewUrl: URL.createObjectURL(file),
      }));

      if (validIncoming.length > slotsLeft) {
        setErrors((ePrev) => ({
          ...ePrev,
          photos: `Maximum ${MAX_PHOTOS} photos allowed — kept the first ${MAX_PHOTOS}.`,
        }));
      }

      return [...prev, ...toAdd];
    });
  };

  const handleRemoveSelectedPhoto = (photoId) => {
    setSelectedPhotos((prev) => {
      const target = prev.find((p) => p.id === photoId);
      if (target?.previewUrl) URL.revokeObjectURL(target.previewUrl);
      return prev.filter((p) => p.id !== photoId);
    });
    setErrors((prev) => ({ ...prev, photos: "" }));
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setSubmitError("");
    const nextErrors = {};
    if (!title.trim()) nextErrors.title = "Please add a short review title.";
    if (reviewText.trim().length < 12) {
      nextErrors.reviewText =
        "Please share at least a sentence about your experience.";
    }
    if (!name.trim()) nextErrors.name = "Please enter your name.";
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email.trim())) {
      nextErrors.email =
        "Please enter a valid email (not displayed publicly).";
    }

    setErrors(nextErrors);
    if (Object.keys(nextErrors).length > 0) return;

    setSubmitting(true);
    try {
      let res;
      if (selectedPhotos.length > 0) {
        const compressedFiles = await Promise.all(
          selectedPhotos.map((p) =>
            compressImageToWebp(p.file, {
              maxWidth: 1400,
              maxHeight: 1400,
              quality: 0.82,
            })
          )
        );

        const formData = new FormData();
        formData.append("name", name.trim());
        formData.append("email", email.trim());
        formData.append("vehicle", vehicle.trim() || "UAE Customer");
        formData.append("rating", String(rating));
        formData.append("title", title.trim());
        formData.append("review", reviewText.trim());
        formData.append("website", website);
        for (const imgFile of compressedFiles) {
          formData.append("images", imgFile);
        }

        res = await fetch("/api/reviews", {
          method: "POST",
          body: formData,
        });
      } else {
        res = await fetch("/api/reviews", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({
            name: name.trim(),
            email: email.trim(),
            vehicle: vehicle.trim() || "UAE Customer",
            rating,
            title: title.trim(),
            review: reviewText.trim(),
            website,
          }),
        });
      }

      const data = await res.json().catch(() => ({}));
      if (!res.ok) {
        throw new Error(data.error || "Unable to submit review right now.");
      }

      for (const item of selectedPhotos) {
        if (item.previewUrl) URL.revokeObjectURL(item.previewUrl);
      }
      setSelectedPhotos([]);
      setTitle("");
      setReviewText("");
      setName("");
      setEmail("");
      setVehicle("");
      setRating(5);
      setJustSubmitted(true);
    } catch (err) {
      setSubmitError(err.message);
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div className="grid grid-cols-1 lg:grid-cols-12 gap-10 lg:gap-12 items-start">
      {/* Left: Verified Reviews Feed */}
      <div ref={feedTopRef} className="lg:col-span-7 space-y-5 scroll-mt-28">
        <div className="flex flex-wrap items-center justify-between gap-4 pb-4 border-b border-[#E5E4DF]">
          <div>
            <h2 className="text-[22px] sm:text-[26px] font-extrabold text-[#111317] tracking-tight tabular-nums">
              Verified Customer Reviews ({reviews.length})
            </h2>
            <p className="text-[13.5px] text-[#64748B] mt-0.5">
              First-hand experiences from UAE car sellers and buyers at our Al
              Quoz centre.
            </p>
          </div>
          <div className="inline-flex items-center gap-2 px-3.5 py-2 rounded-lg bg-white border border-[#E4E3DE]">
            <div className="flex items-center gap-0.5 text-[#9C2F2A]">
              {Array.from({ length: 5 }).map((_, idx) => (
                <Star
                  key={idx}
                  className="w-4 h-4 fill-[#9C2F2A] text-[#9C2F2A]"
                />
              ))}
            </div>
            <span className="text-[14px] font-extrabold text-[#111317] tabular-nums">
              4.9/5
            </span>
          </div>
        </div>

        {/* Sort & Range Toolbar */}
        <div className="flex flex-wrap items-center justify-between gap-3 rounded-xl bg-white border border-[#E4E3DE] px-4 py-2.75">
          <span className="text-[12.5px] font-semibold text-[#4B5563] tabular-nums">
            Showing{" "}
            <strong className="text-[#111317]">
              {sortedReviews.length === 0 ? 0 : startIndex + 1}–
              {Math.min(startIndex + REVIEWS_PER_PAGE, sortedReviews.length)}
            </strong>{" "}
            of <strong className="text-[#111317]">{sortedReviews.length}</strong>{" "}
            reviews
          </span>

          <div className="flex items-center gap-2">
            <label
              htmlFor="reviews-sort-select"
              className="inline-flex items-center gap-1.5 text-[12px] font-bold uppercase tracking-wider text-[#64748B]"
            >
              <ArrowUpDown className="w-3.5 h-3.5 text-[#9C2F2A]" />
              <span>Sort</span>
            </label>
            <select
              id="reviews-sort-select"
              value={sortBy}
              onChange={(e) => {
                setSortBy(e.target.value);
                setCurrentPage(1);
              }}
              className="rounded-lg border border-[#DCDFE4] bg-[#F8F7F5] hover:border-[#111317] focus:border-[#111317] focus:outline-none px-3 py-1.5 text-[13px] font-bold text-[#111317] cursor-pointer transition-colors"
            >
              {SORT_OPTIONS.map((opt) => (
                <option key={opt.value} value={opt.value}>
                  {opt.label}
                </option>
              ))}
            </select>
          </div>
        </div>

        <div className="space-y-4">
          {paginatedReviews.map((item) => (
            <article
              key={item.id}
              className="rounded-2xl bg-white border border-[#E4E3DE] p-6 shadow-[0_6px_20px_-10px_rgba(17,19,23,0.06)]"
            >
              <div className="flex flex-wrap items-center justify-between gap-2 pb-3 border-b border-[#F2F1EE]">
                <div className="flex items-center gap-1">
                  {Array.from({ length: 5 }).map((_, idx) => (
                    <Star
                      key={idx}
                      className={`w-4 h-4 ${
                        idx < item.rating
                          ? "fill-[#9C2F2A] text-[#9C2F2A]"
                          : "text-[#DCDFE4]"
                      }`}
                    />
                  ))}
                  <span className="ml-2 text-[12px] font-semibold text-[#64748B]">
                    {item.vehicle}
                  </span>
                </div>
                <span className="text-[12px] font-mono text-[#64748B]">
                  {item.date}
                </span>
              </div>

              <h3 className="mt-3.5 text-[16.5px] font-bold text-[#111317]">
                {item.title}
              </h3>

              <p className="mt-2 text-[14.5px] text-[#4B5563] leading-relaxed whitespace-pre-line">
                &ldquo;{item.review}&rdquo;
              </p>

              {Array.isArray(item.images) && item.images.length > 0 && (
                <ReviewPhotoGallery
                  images={item.images}
                  customerName={item.name}
                  vehicle={item.vehicle}
                  variant="light"
                />
              )}

              <div className="mt-4 pt-3 border-t border-[#F2F1EE] flex items-center justify-between text-[13px]">
                <span className="font-bold text-[#111317]">{item.name}</span>
                {item.verified && (
                  <span className="inline-flex items-center gap-1 text-[12px] font-semibold text-emerald-600">
                    <CheckCircle2 className="w-3.75 h-3.75" />
                    Verified Submission
                  </span>
                )}
              </div>
            </article>
          ))}
        </div>

        {/* Pagination Controls */}
        {totalPages > 1 && (
          <nav
            aria-label="Customer reviews pagination"
            className="pt-2 flex flex-wrap items-center justify-between gap-3 rounded-xl bg-white border border-[#E4E3DE] px-4 py-3"
          >
            <button
              type="button"
              onClick={() => handlePageChange(safePage - 1)}
              disabled={safePage <= 1}
              className="inline-flex items-center gap-1.5 rounded-lg border border-[#DCDFE4] bg-[#F8F7F5] hover:border-[#111317] hover:text-[#111317] px-3 py-2 text-[13px] font-bold text-[#374151] transition-colors cursor-pointer disabled:opacity-40 disabled:pointer-events-none"
            >
              <ChevronLeft className="w-4 h-4" />
              <span>Previous</span>
            </button>

            <div className="flex flex-wrap items-center gap-1.5 tabular-nums">
              {pageItems.map((pageItem) =>
                typeof pageItem === "string" ? (
                  <span
                    key={pageItem}
                    className="px-2 py-1.5 text-[13px] font-bold text-[#94A3B8] select-none"
                  >
                    …
                  </span>
                ) : (
                  <button
                    key={pageItem}
                    type="button"
                    onClick={() => handlePageChange(pageItem)}
                    aria-current={pageItem === safePage ? "page" : undefined}
                    className={`min-w-9 h-9 px-2.5 rounded-lg text-[13px] font-bold transition-colors cursor-pointer ${
                      pageItem === safePage
                        ? "bg-[#9C2F2A] text-white border border-[#9C2F2A]"
                        : "bg-[#F8F7F5] text-[#374151] border border-[#E4E3DE] hover:border-[#111317] hover:text-[#111317]"
                    }`}
                  >
                    {pageItem}
                  </button>
                )
              )}
            </div>

            <button
              type="button"
              onClick={() => handlePageChange(safePage + 1)}
              disabled={safePage >= totalPages}
              className="inline-flex items-center gap-1.5 rounded-lg border border-[#DCDFE4] bg-[#F8F7F5] hover:border-[#111317] hover:text-[#111317] px-3 py-2 text-[13px] font-bold text-[#374151] transition-colors cursor-pointer disabled:opacity-40 disabled:pointer-events-none"
            >
              <span>Next</span>
              <ChevronRight className="w-4 h-4" />
            </button>
          </nav>
        )}
      </div>

      {/* Right: Interactive Add Review Form */}
      <div className="lg:col-span-5 lg:sticky lg:top-26">
        <form
          onSubmit={handleSubmit}
          noValidate
          className="rounded-2xl bg-white border border-[#E4E3DE] p-6 sm:p-7 shadow-[0_12px_32px_-10px_rgba(17,19,23,0.09)] space-y-4"
        >
          <div className="flex items-center gap-2.5 pb-3 border-b border-[#ECEBE7]">
            <MessageSquarePlus className="w-5 h-5 text-[#9C2F2A]" />
            <div>
              <h3 className="text-[18px] font-extrabold text-[#111317]">
                Add Your Review
              </h3>
              <p className="text-[12.5px] text-[#64748B]">
                Share your experience selling or buying with We The Car Buyers
              </p>
            </div>
          </div>

          {justSubmitted && (
            <div className="rounded-lg bg-emerald-50 border border-emerald-200 px-3.5 py-2.5 text-[13px] font-medium text-emerald-800 flex items-center gap-2">
              <CheckCircle2 className="w-4 h-4 shrink-0 text-emerald-600" />
              <span>
                Thank you! Your review has been received and will appear on this
                page once verified by our Dubai team.
              </span>
            </div>
          )}

          {submitError && (
            <div className="rounded-lg bg-[#FEF2F2] border border-[#FECACA] px-3.5 py-2.5 text-[13px] font-medium text-[#991B1B]">
              {submitError}
            </div>
          )}

          {/* Anti-spam Honeypot */}
          <input
            type="text"
            tabIndex={-1}
            autoComplete="off"
            value={website}
            onChange={(e) => setWebsite(e.target.value)}
            className="hidden"
            aria-hidden="true"
          />

          {/* Star Selector */}
          <div>
            <span className="block text-[12.5px] font-bold text-[#111317] mb-1.5">
              Your overall rating
            </span>
            <div className="flex items-center gap-1.5">
              {[1, 2, 3, 4, 5].map((starVal) => (
                <button
                  key={starVal}
                  type="button"
                  onClick={() => setRating(starVal)}
                  aria-label={`Rate ${starVal} out of 5 stars`}
                  className="p-1.5 rounded-md border border-[#E5E4DF] hover:border-[#9C2F2A] transition-colors cursor-pointer"
                >
                  <Star
                    className={`w-5 h-5 ${
                      starVal <= rating
                        ? "fill-[#9C2F2A] text-[#9C2F2A]"
                        : "text-[#CBD5E1]"
                    }`}
                  />
                </button>
              ))}
              <span className="ml-2 text-[13px] font-semibold text-[#374151] tabular-nums">
                {rating} {rating === 1 ? "Star" : "Stars"}
              </span>
            </div>
          </div>

          <div>
            <label
              htmlFor="rev-title"
              className="block text-[12.5px] font-bold text-[#111317] mb-1"
            >
              Title of your review <span className="text-[#9C2F2A]">*</span>
            </label>
            <input
              id="rev-title"
              type="text"
              value={title}
              onChange={(e) => {
                setTitle(e.target.value);
                if (errors.title) setErrors((p) => ({ ...p, title: "" }));
              }}
              placeholder="Summarize your visit in a few words"
              className={`w-full rounded-lg border px-3.5 py-2.5 text-[13.5px] text-[#111317] focus:outline-none ${
                errors.title
                  ? "border-[#9C2F2A] bg-[#FDF6F5]"
                  : "border-[#DCDFE4] focus:border-[#111317]"
              }`}
            />
            {errors.title && (
              <p className="mt-1 text-[11.5px] text-[#9C2F2A] font-medium">
                {errors.title}
              </p>
            )}
          </div>

          <div>
            <label
              htmlFor="rev-vehicle"
              className="block text-[12.5px] font-bold text-[#111317] mb-1"
            >
              Car Sold or Purchased (Optional)
            </label>
            <input
              id="rev-vehicle"
              type="text"
              value={vehicle}
              onChange={(e) => setVehicle(e.target.value)}
              placeholder="e.g. 2022 Toyota Prado GXR"
              className="w-full rounded-lg border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] text-[#111317] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label
              htmlFor="rev-body"
              className="block text-[12.5px] font-bold text-[#111317] mb-1"
            >
              Your review <span className="text-[#9C2F2A]">*</span>
            </label>
            <textarea
              id="rev-body"
              rows={3}
              value={reviewText}
              onChange={(e) => {
                setReviewText(e.target.value);
                if (errors.reviewText)
                  setErrors((p) => ({ ...p, reviewText: "" }));
              }}
              placeholder="Tell others about the inspection speed, valuation fairness, and RTA transfer..."
              className={`w-full rounded-lg border px-3.5 py-2.5 text-[13.5px] text-[#111317] focus:outline-none ${
                errors.reviewText
                  ? "border-[#9C2F2A] bg-[#FDF6F5]"
                  : "border-[#DCDFE4] focus:border-[#111317]"
              }`}
            />
            {errors.reviewText && (
              <p className="mt-1 text-[11.5px] text-[#9C2F2A] font-medium">
                {errors.reviewText}
              </p>
            )}
          </div>

          {/* Photo Attachment Picker (Optional — Up to 3) */}
          <div>
            <div className="flex items-center justify-between mb-1.5">
              <label
                htmlFor="rev-photos-input"
                className="text-[12.5px] font-bold text-[#111317]"
              >
                Photos{" "}
                <span className="font-normal text-[#64748B]">
                  (Optional — up to {MAX_PHOTOS})
                </span>
              </label>
              <span className="text-[11.5px] font-mono text-[#64748B] tabular-nums">
                {selectedPhotos.length}/{MAX_PHOTOS}
              </span>
            </div>

            <input
              ref={fileInputRef}
              id="rev-photos-input"
              type="file"
              accept="image/jpeg,image/png,image/webp,image/avif"
              multiple
              onChange={handlePhotoSelect}
              className="hidden"
            />

            <div className="flex flex-wrap items-center gap-2.5">
              {selectedPhotos.map((photo, idx) => (
                <div
                  key={photo.id}
                  className="relative w-18 h-18 rounded-xl overflow-hidden border border-[#DCDFE4] bg-[#F8F7F5]"
                >
                  <Image
                    src={photo.previewUrl}
                    alt={`Selected review photo ${idx + 1}`}
                    fill
                    sizes="72px"
                    unoptimized
                    className="object-cover"
                  />
                  <button
                    type="button"
                    onClick={() => handleRemoveSelectedPhoto(photo.id)}
                    aria-label={`Remove selected photo ${idx + 1}`}
                    className="absolute top-1 right-1 w-5.5 h-5.5 rounded-md bg-[#111317]/85 hover:bg-[#9C2F2A] text-white flex items-center justify-center transition-colors cursor-pointer"
                  >
                    <X className="w-3.25 h-3.25" />
                  </button>
                </div>
              ))}

              {selectedPhotos.length < MAX_PHOTOS && (
                <button
                  type="button"
                  onClick={() => fileInputRef.current?.click()}
                  className="inline-flex items-center gap-2 rounded-xl border border-dashed border-[#CBD5E1] hover:border-[#9C2F2A] bg-[#F8F7F5] hover:bg-[#FDF6F5] px-3.5 py-3 text-[12.5px] font-semibold text-[#374151] hover:text-[#9C2F2A] transition-colors cursor-pointer"
                >
                  <ImagePlus className="w-4 h-4 text-[#9C2F2A]" />
                  <span>
                    {selectedPhotos.length === 0
                      ? "Attach Car / Handover Photos"
                      : "Add Another"}
                  </span>
                </button>
              )}
            </div>

            {errors.photos && (
              <p className="mt-1 text-[11.5px] text-[#9C2F2A] font-medium">
                {errors.photos}
              </p>
            )}
          </div>

          <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
            <div>
              <label
                htmlFor="rev-name"
                className="block text-[12.5px] font-bold text-[#111317] mb-1"
              >
                Your name <span className="text-[#9C2F2A]">*</span>
              </label>
              <input
                id="rev-name"
                type="text"
                value={name}
                onChange={(e) => {
                  setName(e.target.value);
                  if (errors.name) setErrors((p) => ({ ...p, name: "" }));
                }}
                placeholder="Full name"
                className={`w-full rounded-lg border px-3 py-2.5 text-[13.5px] text-[#111317] focus:outline-none ${
                  errors.name
                    ? "border-[#9C2F2A] bg-[#FDF6F5]"
                    : "border-[#DCDFE4] focus:border-[#111317]"
                }`}
              />
              {errors.name && (
                <p className="mt-1 text-[11.5px] text-[#9C2F2A] font-medium">
                  {errors.name}
                </p>
              )}
            </div>

            <div>
              <label
                htmlFor="rev-email"
                className="block text-[12.5px] font-bold text-[#111317] mb-1"
              >
                Your email <span className="text-[#9C2F2A]">*</span>
              </label>
              <input
                id="rev-email"
                type="email"
                value={email}
                onChange={(e) => {
                  setEmail(e.target.value);
                  if (errors.email) setErrors((p) => ({ ...p, email: "" }));
                }}
                placeholder="you@example.com"
                className={`w-full rounded-lg border px-3 py-2.5 text-[13.5px] text-[#111317] focus:outline-none ${
                  errors.email
                    ? "border-[#9C2F2A] bg-[#FDF6F5]"
                    : "border-[#DCDFE4] focus:border-[#111317]"
                }`}
              />
              {errors.email && (
                <p className="mt-1 text-[11.5px] text-[#9C2F2A] font-medium">
                  {errors.email}
                </p>
              )}
            </div>
          </div>

          <button
            type="submit"
            disabled={submitting}
            className="w-full bg-[#9C2F2A] hover:bg-[#822420] active:scale-[0.98] text-white font-bold text-[14px] py-3.25 rounded-lg transition-all duration-150 cursor-pointer disabled:opacity-60"
          >
            {submitting
              ? selectedPhotos.length > 0
                ? "Optimizing Photos & Submitting..."
                : "Submitting Review..."
              : "Submit Review"}
          </button>
        </form>
      </div>
    </div>
  );
}
