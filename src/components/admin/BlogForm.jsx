"use client";

import { useState } from "react";
import Image from "next/image";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  ArrowLeft,
  ArrowUp,
  ArrowDown,
  Plus,
  Trash2,
  Upload,
  Save,
  Wand2,
} from "lucide-react";
import { slugifyText, estimateReadTime } from "@/lib/slugify";
import { uploadCompressedImages } from "@/utils/imageCompressor";
import { useAdminContext } from "@/components/admin/AdminShell";

const BLOG_CATEGORIES = [
  "Instant Car Selling",
  "Bank Finance & RTA",
  "UAE Market Insights",
  "Buyer & Seller Safety",
  "Ownership & Paperwork",
];

export default function BlogForm({ mode = "create", initialPost = null }) {
  const router = useRouter();
  const { refreshOverview, showToast } = useAdminContext();

  const [title, setTitle] = useState(initialPost?.title || "");
  const [slug, setSlug] = useState(initialPost?.slug || "");
  const [category, setCategory] = useState(
    initialPost?.category || "UAE Market Insights"
  );
  const [status, setStatus] = useState(initialPost?.status || "published");
  const [date, setDate] = useState(initialPost?.date || "");
  const [readTime, setReadTime] = useState(initialPost?.readTime || "");
  const [coverImage, setCoverImage] = useState(
    initialPost?.image || "/images/hero-banner.jpg"
  );
  const [uploadingCover, setUploadingCover] = useState(false);

  const [excerpt, setExcerpt] = useState(initialPost?.excerpt || "");
  const [sections, setSections] = useState(
    Array.isArray(initialPost?.sections) && initialPost.sections.length > 0
      ? initialPost.sections
      : [{ heading: "", body: "" }]
  );

  const [metaTitle, setMetaTitle] = useState(initialPost?.metaTitle || "");
  const [metaDescription, setMetaDescription] = useState(
    initialPost?.metaDescription || ""
  );

  const [saving, setSaving] = useState(false);
  const [error, setError] = useState("");

  const handleCoverUpload = async (e) => {
    const files = e.target.files;
    if (!files || files.length === 0) return;

    setUploadingCover(true);
    setError("");
    try {
      const uploaded = await uploadCompressedImages([files[0]], "blogs");
      if (uploaded[0]?.url) {
        setCoverImage(uploaded[0].url);
        showToast("Blog cover photo uploaded (WebP).");
      }
    } catch (err) {
      setError(err.message);
    } finally {
      setUploadingCover(false);
      e.target.value = "";
    }
  };

  const moveSection = (idx, direction) => {
    const nextIdx = idx + direction;
    if (nextIdx < 0 || nextIdx >= sections.length) return;
    setSections((prev) => {
      const copy = [...prev];
      const [moved] = copy.splice(idx, 1);
      copy.splice(nextIdx, 0, moved);
      return copy;
    });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError("");

    if (!title.trim()) {
      setError("Article title is required.");
      return;
    }

    const cleanSections = sections
      .map((s) => ({
        heading: String(s.heading || "").trim(),
        body: String(s.body || "").trim(),
      }))
      .filter((s) => s.heading || s.body);

    if (cleanSections.length === 0) {
      setError("Please add at least one article section.");
      return;
    }

    setSaving(true);
    try {
      const payload = {
        title: title.trim(),
        slug: slug.trim(),
        category: category.trim(),
        status,
        date: date.trim(),
        readTime:
          readTime.trim() || estimateReadTime(cleanSections, excerpt.trim()),
        image: coverImage.trim(),
        excerpt: excerpt.trim(),
        sections: cleanSections,
        metaTitle: metaTitle.trim(),
        metaDescription: metaDescription.trim(),
      };

      const endpoint =
        mode === "edit"
          ? `/api/admin/blogs/${initialPost.id}`
          : "/api/admin/blogs";
      const method = mode === "edit" ? "PUT" : "POST";

      const res = await fetch(endpoint, {
        method,
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify(payload),
      });

      const data = await res.json().catch(() => ({}));
      if (!res.ok) {
        throw new Error(data.error || "Failed to save blog article.");
      }

      await refreshOverview();
      showToast(
        mode === "edit"
          ? "Article updated & live cache refreshed!"
          : "New blog article saved!"
      );
      router.push("/admin/blogs");
    } catch (err) {
      setError(err.message);
    } finally {
      setSaving(false);
    }
  };

  return (
    <form onSubmit={handleSubmit} className="space-y-6 pb-12">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
        <div>
          <Link
            href="/admin/blogs"
            className="inline-flex items-center gap-1.5 text-[12.5px] font-semibold text-[#64748B] hover:text-[#111317] mb-1.5"
          >
            <ArrowLeft className="w-3.5 h-3.5" />
            <span>Back to Blogs & Guides</span>
          </Link>
          <h1 className="text-[24px] sm:text-[28px] font-extrabold text-[#111317] tracking-tight">
            {mode === "edit" ? "Edit Blog Article" : "Write New Blog Article"}
          </h1>
        </div>

        <div className="flex items-center gap-3">
          <Link
            href="/admin/blogs"
            className="px-4 py-2.5 rounded-xl border border-[#DCDFE4] bg-white text-[13px] font-bold text-[#4B5563] hover:bg-[#F8F7F5]"
          >
            Cancel
          </Link>
          <button
            type="submit"
            disabled={saving}
            className="inline-flex items-center gap-2 bg-[#9C2F2A] hover:bg-[#7F231F] text-white text-[13.5px] font-bold px-5 py-2.5 rounded-xl transition-colors cursor-pointer disabled:opacity-60"
          >
            <Save className="w-4 h-4" />
            <span>
              {saving
                ? "Saving..."
                : mode === "edit"
                ? "Save Changes"
                : "Publish / Save Article"}
            </span>
          </button>
        </div>
      </div>

      {error && (
        <div className="rounded-xl bg-[#FEF2F2] border border-[#FECACA] px-4 py-3 text-[13.5px] font-semibold text-[#991B1B]">
          {error}
        </div>
      )}

      {/* 1. Article Metadata */}
      <section className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-5">
        <h2 className="text-[16px] font-extrabold text-[#111317] border-b border-[#EFECE6] pb-3">
          1. Article Details & Publishing Status
        </h2>

        <div className="grid grid-cols-1 lg:grid-cols-2 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Article Title *
            </label>
            <input
              type="text"
              required
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="e.g. How to Sell a Financed Car in Dubai Same-Day"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <div className="flex items-center justify-between mb-1">
              <label className="text-[12px] font-bold text-[#111317]">
                URL Slug (`/blog/...`)
              </label>
              <button
                type="button"
                onClick={() => setSlug(slugifyText(title))}
                className="inline-flex items-center gap-1 text-[11.5px] font-bold text-[#9C2F2A] hover:underline cursor-pointer"
              >
                <Wand2 className="w-3 h-3" />
                <span>Generate from Title</span>
              </button>
            </div>
            <input
              type="text"
              value={slug}
              onChange={(e) => setSlug(slugifyText(e.target.value))}
              placeholder="auto-generated-from-title"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 font-mono text-[12.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Category
            </label>
            <input
              list="wtcb-blog-categories"
              value={category}
              onChange={(e) => setCategory(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
            <datalist id="wtcb-blog-categories">
              {BLOG_CATEGORIES.map((cat) => (
                <option key={cat} value={cat} />
              ))}
            </datalist>
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Status
            </label>
            <select
              value={status}
              onChange={(e) => setStatus(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] bg-white px-3.5 py-2.5 text-[13.5px] font-semibold focus:outline-none focus:border-[#111317]"
            >
              <option value="published">Published (Live)</option>
              <option value="draft">Draft (Hidden)</option>
            </select>
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Display Date (Auto if blank)
            </label>
            <input
              type="text"
              value={date}
              onChange={(e) => setDate(e.target.value)}
              placeholder="November 16, 2026"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Read Time (Auto if blank)
            </label>
            <input
              type="text"
              value={readTime}
              onChange={(e) => setReadTime(e.target.value)}
              placeholder={estimateReadTime(sections, excerpt)}
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>
        </div>

        {/* Cover Image */}
        <div className="grid grid-cols-1 md:grid-cols-12 gap-4 items-center pt-1">
          <div className="md:col-span-4 relative aspect-16/10 rounded-xl overflow-hidden bg-[#0B0D10] border border-[#E5E4DF]">
            <Image
              src={coverImage || "/images/hero-banner.jpg"}
              alt="Blog cover preview"
              fill
              className="object-cover"
            />
          </div>
          <div className="md:col-span-8 space-y-3">
            <label className="inline-flex items-center gap-2 bg-[#111317] hover:bg-[#9C2F2A] text-white text-[13px] font-bold px-4 py-2.5 rounded-xl transition-colors cursor-pointer">
              <Upload className="w-4 h-4" />
              <span>
                {uploadingCover ? "Uploading Cover..." : "Upload Cover Image"}
              </span>
              <input
                type="file"
                accept="image/jpeg,image/png,image/webp,image/avif"
                disabled={uploadingCover}
                onChange={handleCoverUpload}
                className="hidden"
              />
            </label>

            <div>
              <label className="block text-[11.5px] font-bold text-[#64748B] mb-1">
                Or enter cover image URL/path
              </label>
              <input
                type="text"
                value={coverImage}
                onChange={(e) => setCoverImage(e.target.value)}
                className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
              />
            </div>
          </div>
        </div>

        <div>
          <label className="block text-[12px] font-bold text-[#111317] mb-1">
            Summary Excerpt *
          </label>
          <textarea
            rows={3}
            required
            value={excerpt}
            onChange={(e) => setExcerpt(e.target.value)}
            placeholder="2–3 sentence summary displayed on the /blog listing card and article intro..."
            className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] leading-relaxed focus:outline-none focus:border-[#111317]"
          />
        </div>
      </section>

      {/* 2. Structured Article Sections */}
      <section className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-4">
        <div className="border-b border-[#EFECE6] pb-3 flex items-center justify-between">
          <div>
            <h2 className="text-[16px] font-extrabold text-[#111317]">
              2. Article Content Sections *
            </h2>
            <p className="text-[12.5px] text-[#64748B]">
              Each section renders a clean H2 heading and body paragraphs.
            </p>
          </div>
          <button
            type="button"
            onClick={() =>
              setSections((prev) => [...prev, { heading: "", body: "" }])
            }
            className="inline-flex items-center gap-1.5 text-[12.5px] font-bold bg-[#9C2F2A] text-white px-3.5 py-2 rounded-xl hover:bg-[#7F231F] cursor-pointer"
          >
            <Plus className="w-3.5 h-3.5" />
            <span>Add Section</span>
          </button>
        </div>

        <div className="space-y-4">
          {sections.map((sec, idx) => (
            <div
              key={idx}
              className="rounded-xl border border-[#E5E4DF] bg-[#FAF9F7] p-4 space-y-3"
            >
              <div className="flex items-center justify-between gap-2">
                <span className="text-[11.5px] font-mono font-bold uppercase text-[#9C2F2A]">
                  Section {idx + 1}
                </span>
                <div className="flex items-center gap-1">
                  <button
                    type="button"
                    disabled={idx === 0}
                    onClick={() => moveSection(idx, -1)}
                    className="p-1.5 rounded-lg hover:bg-white disabled:opacity-30 cursor-pointer"
                    title="Move section up"
                  >
                    <ArrowUp className="w-3.5 h-3.5" />
                  </button>
                  <button
                    type="button"
                    disabled={idx === sections.length - 1}
                    onClick={() => moveSection(idx, 1)}
                    className="p-1.5 rounded-lg hover:bg-white disabled:opacity-30 cursor-pointer"
                    title="Move section down"
                  >
                    <ArrowDown className="w-3.5 h-3.5" />
                  </button>
                  {sections.length > 1 && (
                    <button
                      type="button"
                      onClick={() =>
                        setSections((prev) =>
                          prev.filter((_, i) => i !== idx)
                        )
                      }
                      className="p-1.5 rounded-lg text-[#DC2626] hover:bg-[#FEF2F2] cursor-pointer"
                      title="Delete section"
                    >
                      <Trash2 className="w-3.5 h-3.5" />
                    </button>
                  )}
                </div>
              </div>

              <div>
                <label className="block text-[11.5px] font-bold text-[#111317] mb-1">
                  Section Heading
                </label>
                <input
                  type="text"
                  value={sec.heading}
                  onChange={(e) => {
                    const val = e.target.value;
                    setSections((prev) =>
                      prev.map((item, i) =>
                        i === idx ? { ...item, heading: val } : item
                      )
                    );
                  }}
                  placeholder="e.g. Step 1: Request an Official Bank Liability Letter"
                  className="w-full rounded-lg border border-[#DCDFE4] bg-white px-3.5 py-2 text-[13.5px] font-semibold focus:outline-none focus:border-[#111317]"
                />
              </div>

              <div>
                <label className="block text-[11.5px] font-bold text-[#111317] mb-1">
                  Section Body
                </label>
                <textarea
                  rows={4}
                  value={sec.body}
                  onChange={(e) => {
                    const val = e.target.value;
                    setSections((prev) =>
                      prev.map((item, i) =>
                        i === idx ? { ...item, body: val } : item
                      )
                    );
                  }}
                  placeholder="Write detailed guidance for UAE car sellers..."
                  className="w-full rounded-lg border border-[#DCDFE4] bg-white px-3.5 py-2.5 text-[13.5px] leading-relaxed focus:outline-none focus:border-[#111317]"
                />
              </div>
            </div>
          ))}
        </div>
      </section>

      {/* 3. Optional SEO Overrides */}
      <section className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-4">
        <h2 className="text-[16px] font-extrabold text-[#111317] border-b border-[#EFECE6] pb-3">
          3. Search Engine Optimization (Optional — Auto-filled if left blank)
        </h2>

        <div className="grid grid-cols-1 lg:grid-cols-2 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              SEO Meta Title
            </label>
            <input
              type="text"
              value={metaTitle}
              onChange={(e) => setMetaTitle(e.target.value)}
              placeholder={
                title ? `${title} | We The Car Buyers` : "Meta title"
              }
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              SEO Meta Description
            </label>
            <input
              type="text"
              value={metaDescription}
              onChange={(e) => setMetaDescription(e.target.value)}
              placeholder={excerpt || "155-character search description"}
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>
        </div>
      </section>
    </form>
  );
}

