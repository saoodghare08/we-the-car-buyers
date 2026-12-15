"use client";

import { useState, useEffect, useCallback, useRef, useMemo } from "react";
import Image from "next/image";
import {
  CheckCircle2,
  XCircle,
  Trash2,
  Plus,
  Star,
  ShieldCheck,
  X,
  MessageSquareQuote,
  ImagePlus,
  ArrowUpDown,
  ChevronLeft,
  ChevronRight,
} from "lucide-react";
import { useAdminContext } from "@/components/admin/AdminShell";
import { uploadCompressedImages } from "@/utils/imageCompressor";
import ReviewPhotoGallery from "@/components/ReviewPhotoGallery";

const MAX_REVIEW_PHOTOS = 3;
const ADMIN_REVIEWS_PER_PAGE = 10;

function getAdminReviewTimestamp(item) {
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

export default function AdminReviewsPage() {
  const { refreshOverview, showToast } = useAdminContext();
  const [reviews, setReviews] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const [statusFilter, setStatusFilter] = useState("all");
  const [sortBy, setSortBy] = useState("pending-first");
  const [currentPage, setCurrentPage] = useState(1);
  const [uploadingForId, setUploadingForId] = useState(null);

  const [modalOpen, setModalOpen] = useState(false);
  const [newName, setNewName] = useState("");
  const [newVehicle, setNewVehicle] = useState("");
  const [newRating, setNewRating] = useState("5");
  const [newTitle, setNewTitle] = useState("");
  const [newReviewText, setNewReviewText] = useState("");
  const [newPhotos, setNewPhotos] = useState([]);
  const [submittingNew, setSubmittingNew] = useState(false);

  const modalFileInputRef = useRef(null);
  const newPhotosRef = useRef([]);

  useEffect(() => {
    newPhotosRef.current = newPhotos;
  }, [newPhotos]);

  useEffect(() => {
    return () => {
      for (const item of newPhotosRef.current) {
        if (item.previewUrl) URL.revokeObjectURL(item.previewUrl);
      }
    };
  }, []);

  const clearModalPhotos = () => {
    for (const item of newPhotos) {
      if (item.previewUrl) URL.revokeObjectURL(item.previewUrl);
    }
    setNewPhotos([]);
  };

  const closeModal = () => {
    clearModalPhotos();
    setModalOpen(false);
  };

  const reloadReviews = useCallback(async () => {
    try {
      const res = await fetch(`/api/admin/reviews?status=${statusFilter}`, {
        credentials: "include",
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Unable to load reviews.");
      setReviews(data.reviews || []);
      setError("");
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  }, [statusFilter]);

  useEffect(() => {
    let cancelled = false;
    (async () => {
      try {
        const res = await fetch(`/api/admin/reviews?status=${statusFilter}`, {
          credentials: "include",
        });
        const data = await res.json().catch(() => ({}));
        if (!res.ok) throw new Error(data.error || "Unable to load reviews.");
        if (!cancelled) {
          setReviews(data.reviews || []);
          setError("");
        }
      } catch (err) {
        if (!cancelled) setError(err.message);
      } finally {
        if (!cancelled) setLoading(false);
      }
    })();
    return () => {
      cancelled = true;
    };
  }, [statusFilter]);

  const handlePatch = async (dbId, patch, toastMessage) => {
    try {
      const res = await fetch(`/api/admin/reviews/${dbId}`, {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify(patch),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Update failed.");

      setReviews((prev) =>
        prev.map((r) => (r.dbId === dbId ? data.review : r))
      );
      await refreshOverview();
      showToast(toastMessage);
    } catch (err) {
      showToast(err.message, "error");
    }
  };

  const handleAttachPhotosToExisting = async (rev, fileList) => {
    const incoming = Array.from(fileList || []);
    if (incoming.length === 0) return;

    const currentImages = Array.isArray(rev.images) ? rev.images : [];
    const slotsLeft = MAX_REVIEW_PHOTOS - currentImages.length;
    if (slotsLeft <= 0) {
      showToast(`Maximum ${MAX_REVIEW_PHOTOS} photos per review.`, "error");
      return;
    }

    setUploadingForId(rev.dbId);
    try {
      const toUpload = incoming.slice(0, slotsLeft);
      const uploaded = await uploadCompressedImages(toUpload, "reviews");
      const uploadedUrls = uploaded.map((f) => f.url).filter(Boolean);
      if (uploadedUrls.length > 0) {
        await handlePatch(
          rev.dbId,
          { images: [...currentImages, ...uploadedUrls].slice(0, MAX_REVIEW_PHOTOS) },
          `Attached ${uploadedUrls.length} photo${uploadedUrls.length > 1 ? "s" : ""} to ${rev.name}'s review`
        );
      }
    } catch (err) {
      showToast(err.message, "error");
    } finally {
      setUploadingForId(null);
    }
  };

  const handleRemoveExistingPhoto = async (rev, urlToRemove) => {
    if (!window.confirm("Remove this photo from the review?")) return;
    const currentImages = Array.isArray(rev.images) ? rev.images : [];
    const nextImages = currentImages.filter((u) => u !== urlToRemove);
    await handlePatch(
      rev.dbId,
      { images: nextImages },
      "Photo removed from review"
    );
  };

  const handleModalPhotoSelect = (e) => {
    const incoming = Array.from(e.target.files || []);
    e.target.value = "";
    if (incoming.length === 0) return;

    setNewPhotos((prev) => {
      const slotsLeft = MAX_REVIEW_PHOTOS - prev.length;
      if (slotsLeft <= 0) return prev;
      const added = incoming.slice(0, slotsLeft).map((file) => ({
        id: `${Date.now()}-${Math.random().toString(36).slice(2, 8)}`,
        file,
        previewUrl: URL.createObjectURL(file),
      }));
      return [...prev, ...added];
    });
  };

  const handleRemoveModalPhoto = (photoId) => {
    setNewPhotos((prev) => {
      const target = prev.find((p) => p.id === photoId);
      if (target?.previewUrl) URL.revokeObjectURL(target.previewUrl);
      return prev.filter((p) => p.id !== photoId);
    });
  };

  const handleDelete = async (rev) => {
    if (!window.confirm(`Delete review from "${rev.name}"?`)) return;

    try {
      const res = await fetch(`/api/admin/reviews/${rev.dbId}`, {
        method: "DELETE",
        credentials: "include",
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Delete failed.");

      setReviews((prev) => prev.filter((r) => r.dbId !== rev.dbId));
      await refreshOverview();
      showToast("Review deleted.");
    } catch (err) {
      showToast(err.message, "error");
    }
  };

  const handleCreateReview = async (e) => {
    e.preventDefault();
    setSubmittingNew(true);
    try {
      let uploadedUrls = [];
      if (newPhotos.length > 0) {
        const uploaded = await uploadCompressedImages(
          newPhotos.map((p) => p.file),
          "reviews"
        );
        uploadedUrls = uploaded.map((f) => f.url).filter(Boolean);
      }

      const res = await fetch("/api/admin/reviews", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify({
          name: newName,
          vehicle: newVehicle,
          rating: Number(newRating) || 5,
          title: newTitle,
          review: newReviewText,
          images: uploadedUrls,
          verified: true,
          status: "approved",
        }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Could not create review.");

      clearModalPhotos();
      setModalOpen(false);
      setNewName("");
      setNewVehicle("");
      setNewRating("5");
      setNewTitle("");
      setNewReviewText("");
      await reloadReviews();
      await refreshOverview();
      showToast("Showroom review published!");
    } catch (err) {
      showToast(err.message, "error");
    } finally {
      setSubmittingNew(false);
    }
  };

  const sortedReviews = useMemo(() => {
    const list = [...reviews];
    const statusWeight = { pending: 0, approved: 1, rejected: 2 };

    list.sort((a, b) => {
      const timeA = getAdminReviewTimestamp(a);
      const timeB = getAdminReviewTimestamp(b);
      const idA = Number(a.dbId) || 0;
      const idB = Number(b.dbId) || 0;

      if (sortBy === "newest") return timeB - timeA || idB - idA;
      if (sortBy === "oldest") return timeA - timeB || idA - idB;
      if (sortBy === "rating-high") {
        return (b.rating || 5) - (a.rating || 5) || timeB - timeA || idB - idA;
      }
      if (sortBy === "rating-low") {
        return (a.rating || 5) - (b.rating || 5) || timeB - timeA || idB - idA;
      }
      if (sortBy === "photos-first") {
        const pA = Array.isArray(a.images) ? a.images.length : 0;
        const pB = Array.isArray(b.images) ? b.images.length : 0;
        if ((pB > 0) !== (pA > 0)) return pB > 0 ? 1 : -1;
        return pB - pA || timeB - timeA || idB - idA;
      }
      // Default: pending-first, then newest
      const wDiff =
        (statusWeight[a.status] ?? 9) - (statusWeight[b.status] ?? 9);
      return wDiff || timeB - timeA || idB - idA;
    });

    return list;
  }, [reviews, sortBy]);

  const totalPages = Math.max(
    1,
    Math.ceil(sortedReviews.length / ADMIN_REVIEWS_PER_PAGE)
  );
  const safePage = Math.min(currentPage, totalPages);
  const startIndex = (safePage - 1) * ADMIN_REVIEWS_PER_PAGE;
  const paginatedReviews = sortedReviews.slice(
    startIndex,
    startIndex + ADMIN_REVIEWS_PER_PAGE
  );

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
        <div>
          <span className="text-[11px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A]">
            Reputation &amp; Anti-Spam Moderation
          </span>
          <h1 className="text-[26px] font-extrabold text-[#111317] tracking-tight">
            Customer Reviews
          </h1>
          <p className="text-[13px] text-[#64748B] mt-0.5">
            Public submissions (and customer photos) land in{" "}
            <strong>Pending</strong> until approved here, keeping spam off the
            website.
          </p>
        </div>

        <button
          type="button"
          onClick={() => setModalOpen(true)}
          className="inline-flex items-center gap-2 bg-[#9C2F2A] hover:bg-[#7F231F] text-white text-[13.5px] font-bold px-5 py-2.5 rounded-xl transition-colors cursor-pointer self-start sm:self-auto"
        >
          <Plus className="w-4 h-4" />
          <span>Add Showroom Review</span>
        </button>
      </div>

      {/* Filter & Sort Toolbar */}
      <div className="bg-white rounded-2xl border border-[#E5E4DF] p-3.5 flex flex-wrap items-center justify-between gap-3">
        <div className="flex flex-wrap items-center gap-1.5">
          {[
            { id: "all", label: "All Reviews" },
            { id: "pending", label: "Pending Approval" },
            { id: "approved", label: "Approved (Live)" },
            { id: "rejected", label: "Rejected" },
          ].map((tab) => (
            <button
              key={tab.id}
              type="button"
              onClick={() => {
                setStatusFilter(tab.id);
                setCurrentPage(1);
              }}
              className={`px-3.5 py-1.5 rounded-lg text-[12.5px] font-bold transition-colors cursor-pointer ${
                statusFilter === tab.id
                  ? "bg-[#111317] text-white"
                  : "bg-[#F8F7F5] text-[#4B5563] hover:bg-[#ECEAE4]"
              }`}
            >
              {tab.label}
            </button>
          ))}
        </div>

        <div className="flex items-center gap-2">
          <label
            htmlFor="admin-reviews-sort"
            className="inline-flex items-center gap-1 text-[11.5px] font-bold uppercase tracking-wider text-[#64748B]"
          >
            <ArrowUpDown className="w-3.5 h-3.5 text-[#9C2F2A]" />
            <span>Sort</span>
          </label>
          <select
            id="admin-reviews-sort"
            value={sortBy}
            onChange={(e) => {
              setSortBy(e.target.value);
              setCurrentPage(1);
            }}
            className="rounded-lg border border-[#DCDFE4] bg-[#F8F7F5] px-3 py-1.5 text-[12.5px] font-bold text-[#111317] focus:outline-none focus:border-[#111317] cursor-pointer"
          >
            <option value="pending-first">Pending First</option>
            <option value="newest">Newest First</option>
            <option value="oldest">Oldest First</option>
            <option value="rating-high">Highest Rated</option>
            <option value="rating-low">Lowest Rated</option>
            <option value="photos-first">With Photos First</option>
          </select>
        </div>
      </div>

      {error && (
        <div className="rounded-xl bg-[#FEF2F2] border border-[#FECACA] px-4 py-3 text-[13px] font-medium text-[#991B1B]">
          {error}
        </div>
      )}

      {loading ? (
        <div className="bg-white rounded-2xl border border-[#E5E4DF] py-14 text-center text-[13.5px] text-[#64748B]">
          Loading customer reviews...
        </div>
      ) : sortedReviews.length === 0 ? (
        <div className="bg-white rounded-2xl border border-[#E5E4DF] py-14 px-6 text-center">
          <MessageSquareQuote className="w-9 h-9 text-[#94A3B8] mx-auto mb-2.5" />
          <p className="text-[14.5px] font-bold text-[#111317]">
            No reviews in this filter
          </p>
        </div>
      ) : (
        <>
          <div className="grid grid-cols-1 lg:grid-cols-2 gap-4">
            {paginatedReviews.map((rev) => {
            const imageCount = Array.isArray(rev.images) ? rev.images.length : 0;
            const isUploadingThis = uploadingForId === rev.dbId;

            return (
              <div
                key={rev.dbId}
                className={`bg-white rounded-2xl border p-5 flex flex-col justify-between gap-4 ${
                  rev.status === "pending"
                    ? "border-amber-300 ring-1 ring-amber-200/60"
                    : "border-[#E5E4DF]"
                }`}
              >
                <div>
                  <div className="flex items-start justify-between gap-3">
                    <div>
                      <div className="flex items-center gap-2">
                        <span className="font-extrabold text-[15px] text-[#111317]">
                          {rev.name}
                        </span>
                        {rev.verified && (
                          <span className="inline-flex items-center gap-1 text-[11px] font-bold text-emerald-700 bg-emerald-50 px-2 py-0.5 rounded-full">
                            <ShieldCheck className="w-3 h-3" />
                            Verified
                          </span>
                        )}
                      </div>
                      <div className="text-[12px] text-[#64748B] mt-0.5">
                        {rev.vehicle} • {rev.date}
                      </div>
                    </div>

                    <span
                      className={`text-[11px] font-bold uppercase px-2.5 py-0.5 rounded-full ${
                        rev.status === "approved"
                          ? "bg-emerald-50 text-emerald-800 border border-emerald-200"
                          : rev.status === "pending"
                          ? "bg-amber-50 text-amber-800 border border-amber-200"
                          : "bg-slate-100 text-slate-600"
                      }`}
                    >
                      {rev.status}
                    </span>
                  </div>

                  <div className="flex items-center gap-1 mt-3">
                    {Array.from({ length: 5 }).map((_, i) => (
                      <Star
                        key={i}
                        className={`w-4 h-4 ${
                          i < rev.rating
                            ? "fill-[#F59E0B] text-[#F59E0B]"
                            : "text-[#CBD5E1]"
                        }`}
                      />
                    ))}
                  </div>

                  {rev.title && (
                    <h3 className="mt-2.5 font-bold text-[14.5px] text-[#111317]">
                      {rev.title}
                    </h3>
                  )}
                  <p className="mt-1.5 text-[13.5px] text-[#4B5563] leading-relaxed">
                    {rev.review}
                  </p>

                  {imageCount > 0 && (
                    <ReviewPhotoGallery
                      images={rev.images}
                      customerName={rev.name}
                      vehicle={rev.vehicle}
                      variant="light"
                      onRemoveImage={(url) => handleRemoveExistingPhoto(rev, url)}
                    />
                  )}
                </div>

                <div className="pt-3 border-t border-[#F0EFEA] flex flex-wrap items-center justify-between gap-2">
                  <div className="flex flex-wrap items-center gap-2">
                    {rev.status !== "approved" && (
                      <button
                        type="button"
                        onClick={() =>
                          handlePatch(
                            rev.dbId,
                            { status: "approved", verified: true },
                            `Approved review from ${rev.name}`
                          )
                        }
                        className="inline-flex items-center gap-1.5 text-[12px] font-bold bg-emerald-600 hover:bg-emerald-700 text-white px-3 py-1.5 rounded-lg cursor-pointer"
                      >
                        <CheckCircle2 className="w-3.5 h-3.5" />
                        <span>Approve &amp; Publish</span>
                      </button>
                    )}

                    {rev.status !== "rejected" && (
                      <button
                        type="button"
                        onClick={() =>
                          handlePatch(
                            rev.dbId,
                            { status: "rejected" },
                            "Review hidden (rejected)"
                          )
                        }
                        className="inline-flex items-center gap-1.5 text-[12px] font-bold bg-[#F8F7F5] hover:bg-[#ECEAE4] border border-[#DCDFE4] text-[#4B5563] px-3 py-1.5 rounded-lg cursor-pointer"
                      >
                        <XCircle className="w-3.5 h-3.5" />
                        <span>Reject</span>
                      </button>
                    )}

                    {imageCount < MAX_REVIEW_PHOTOS && (
                      <label
                        className={`inline-flex items-center gap-1.5 text-[12px] font-bold bg-[#F8F7F5] hover:bg-[#FDF6F5] border border-[#DCDFE4] hover:border-[#9C2F2A] text-[#374151] hover:text-[#9C2F2A] px-2.5 py-1.5 rounded-lg transition-colors ${
                          isUploadingThis
                            ? "opacity-60 pointer-events-none"
                            : "cursor-pointer"
                        }`}
                      >
                        <ImagePlus className="w-3.5 h-3.5 text-[#9C2F2A]" />
                        <span>
                          {isUploadingThis
                            ? "Uploading..."
                            : `Add Photo (${imageCount}/${MAX_REVIEW_PHOTOS})`}
                        </span>
                        <input
                          type="file"
                          accept="image/jpeg,image/png,image/webp,image/avif"
                          multiple
                          disabled={isUploadingThis}
                          onChange={(e) => {
                            const files = e.target.files;
                            handleAttachPhotosToExisting(rev, files);
                            e.target.value = "";
                          }}
                          className="hidden"
                        />
                      </label>
                    )}

                    <button
                      type="button"
                      onClick={() =>
                        handlePatch(
                          rev.dbId,
                          { verified: !rev.verified },
                          rev.verified
                            ? "Removed Verified badge"
                            : "Added Verified badge"
                        )
                      }
                      className="text-[12px] font-semibold text-[#64748B] hover:text-[#111317] px-2 py-1.5 cursor-pointer"
                    >
                      {rev.verified ? "Unmark Verified" : "Mark Verified"}
                    </button>
                  </div>

                  <button
                    type="button"
                    onClick={() => handleDelete(rev)}
                    className="p-1.5 rounded-lg text-[#DC2626] hover:bg-[#FEF2F2] cursor-pointer"
                    title="Delete review"
                  >
                    <Trash2 className="w-4 h-4" />
                  </button>
                </div>
              </div>
            );
          })}
          </div>

          {totalPages > 1 && (
            <div className="bg-white rounded-2xl border border-[#E5E4DF] px-4 py-3 flex flex-wrap items-center justify-between gap-3">
              <span className="text-[12.5px] text-[#64748B] font-medium tabular-nums">
                Showing{" "}
                <strong className="text-[#111317]">
                  {startIndex + 1}–
                  {Math.min(startIndex + ADMIN_REVIEWS_PER_PAGE, sortedReviews.length)}
                </strong>{" "}
                of <strong className="text-[#111317]">{sortedReviews.length}</strong>
              </span>

              <div className="flex items-center gap-2 tabular-nums">
                <button
                  type="button"
                  disabled={safePage <= 1}
                  onClick={() => setCurrentPage((p) => Math.max(1, p - 1))}
                  className="inline-flex items-center gap-1 rounded-lg border border-[#DCDFE4] bg-[#F8F7F5] hover:border-[#111317] px-3 py-1.5 text-[12.5px] font-bold text-[#374151] cursor-pointer disabled:opacity-40 disabled:pointer-events-none"
                >
                  <ChevronLeft className="w-3.75 h-3.75" />
                  <span>Prev</span>
                </button>
                <span className="text-[12.5px] font-bold text-[#111317] px-2">
                  Page {safePage} / {totalPages}
                </span>
                <button
                  type="button"
                  disabled={safePage >= totalPages}
                  onClick={() =>
                    setCurrentPage((p) => Math.min(totalPages, p + 1))
                  }
                  className="inline-flex items-center gap-1 rounded-lg border border-[#DCDFE4] bg-[#F8F7F5] hover:border-[#111317] px-3 py-1.5 text-[12.5px] font-bold text-[#374151] cursor-pointer disabled:opacity-40 disabled:pointer-events-none"
                >
                  <span>Next</span>
                  <ChevronRight className="w-3.75 h-3.75" />
                </button>
              </div>
            </div>
          )}
        </>
      )}

      {/* Add Showroom Review Modal */}
      {modalOpen && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4"
          role="dialog"
          aria-modal="true"
        >
          <div className="bg-white rounded-2xl border border-[#E5E4DF] max-w-lg w-full max-h-[90vh] overflow-y-auto p-6 shadow-2xl relative">
            <button
              type="button"
              onClick={closeModal}
              className="absolute top-4 right-4 p-1.5 rounded-lg text-[#64748B] hover:text-[#111317] cursor-pointer"
            >
              <X className="w-5 h-5" />
            </button>

            <h2 className="text-[18px] font-extrabold text-[#111317]">
              Add Verified Showroom Review
            </h2>
            <p className="text-[12.5px] text-[#64748B] mt-0.5">
              Publishes immediately to `/see-and-add-reviews` and Homepage.
            </p>

            <form onSubmit={handleCreateReview} className="mt-4 space-y-3.5">
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                  <label className="block text-[12px] font-bold text-[#111317] mb-1">
                    Customer Name *
                  </label>
                  <input
                    type="text"
                    required
                    value={newName}
                    onChange={(e) => setNewName(e.target.value)}
                    placeholder="e.g. Omar Al Nuaimi"
                    className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13.5px] focus:outline-none focus:border-[#111317]"
                  />
                </div>
                <div>
                  <label className="block text-[12px] font-bold text-[#111317] mb-1">
                    Vehicle Sold / Bought
                  </label>
                  <input
                    type="text"
                    value={newVehicle}
                    onChange={(e) => setNewVehicle(e.target.value)}
                    placeholder="e.g. 2023 Nissan Patrol"
                    className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13.5px] focus:outline-none focus:border-[#111317]"
                  />
                </div>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
                <div>
                  <label className="block text-[12px] font-bold text-[#111317] mb-1">
                    Star Rating
                  </label>
                  <select
                    value={newRating}
                    onChange={(e) => setNewRating(e.target.value)}
                    className="w-full rounded-xl border border-[#DCDFE4] bg-white px-3 py-2 text-[13.5px] focus:outline-none focus:border-[#111317]"
                  >
                    <option value="5">5 Stars</option>
                    <option value="4">4 Stars</option>
                    <option value="3">3 Stars</option>
                  </select>
                </div>
                <div className="sm:col-span-2">
                  <label className="block text-[12px] font-bold text-[#111317] mb-1">
                    Short Headline
                  </label>
                  <input
                    type="text"
                    value={newTitle}
                    onChange={(e) => setNewTitle(e.target.value)}
                    placeholder="e.g. Instant bank transfer in 20 minutes"
                    className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13.5px] focus:outline-none focus:border-[#111317]"
                  />
                </div>
              </div>

              <div>
                <label className="block text-[12px] font-bold text-[#111317] mb-1">
                  Customer Feedback *
                </label>
                <textarea
                  rows={4}
                  required
                  value={newReviewText}
                  onChange={(e) => setNewReviewText(e.target.value)}
                  placeholder="Enter customer review..."
                  className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
                />
              </div>

              {/* Handover / Customer Photos Picker */}
              <div>
                <div className="flex items-center justify-between mb-1.5">
                  <label className="text-[12px] font-bold text-[#111317]">
                    Handover / Vehicle Photos{" "}
                    <span className="font-normal text-[#64748B]">
                      (Optional — up to {MAX_REVIEW_PHOTOS})
                    </span>
                  </label>
                  <span className="text-[11px] font-mono text-[#64748B] tabular-nums">
                    {newPhotos.length}/{MAX_REVIEW_PHOTOS}
                  </span>
                </div>

                <input
                  ref={modalFileInputRef}
                  type="file"
                  accept="image/jpeg,image/png,image/webp,image/avif"
                  multiple
                  onChange={handleModalPhotoSelect}
                  className="hidden"
                />

                <div className="flex flex-wrap items-center gap-2.5">
                  {newPhotos.map((photo, idx) => (
                    <div
                      key={photo.id}
                      className="relative w-18 h-18 rounded-xl overflow-hidden border border-[#DCDFE4] bg-[#F8F7F5]"
                    >
                      <Image
                        src={photo.previewUrl}
                        alt={`New review photo ${idx + 1}`}
                        fill
                        sizes="72px"
                        unoptimized
                        className="object-cover"
                      />
                      <button
                        type="button"
                        onClick={() => handleRemoveModalPhoto(photo.id)}
                        aria-label={`Remove photo ${idx + 1}`}
                        className="absolute top-1 right-1 w-5.5 h-5.5 rounded-md bg-[#111317]/85 hover:bg-[#9C2F2A] text-white flex items-center justify-center transition-colors cursor-pointer"
                      >
                        <X className="w-3.25 h-3.25" />
                      </button>
                    </div>
                  ))}

                  {newPhotos.length < MAX_REVIEW_PHOTOS && (
                    <button
                      type="button"
                      onClick={() => modalFileInputRef.current?.click()}
                      className="inline-flex items-center gap-2 rounded-xl border border-dashed border-[#CBD5E1] hover:border-[#9C2F2A] bg-[#F8F7F5] hover:bg-[#FDF6F5] px-3.5 py-2.5 text-[12.5px] font-semibold text-[#374151] hover:text-[#9C2F2A] transition-colors cursor-pointer"
                    >
                      <ImagePlus className="w-4 h-4 text-[#9C2F2A]" />
                      <span>
                        {newPhotos.length === 0
                          ? "Attach Photos"
                          : "Add Another"}
                      </span>
                    </button>
                  )}
                </div>
              </div>

              <div className="flex items-center justify-end gap-2.5 pt-2">
                <button
                  type="button"
                  onClick={closeModal}
                  className="px-4 py-2 rounded-xl border border-[#DCDFE4] text-[13px] font-bold text-[#4B5563] cursor-pointer"
                >
                  Cancel
                </button>
                <button
                  type="submit"
                  disabled={submittingNew}
                  className="px-5 py-2 rounded-xl bg-[#9C2F2A] hover:bg-[#7F231F] text-white text-[13px] font-bold cursor-pointer disabled:opacity-60"
                >
                  {submittingNew ? "Publishing..." : "Publish Review"}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  );
}
