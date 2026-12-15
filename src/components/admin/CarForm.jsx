"use client";

import { useState } from "react";
import Image from "next/image";
import Link from "next/link";
import { useRouter } from "next/navigation";
import {
  Upload,
  Plus,
  Trash2,
  ArrowLeft,
  ArrowRight,
  Star,
  Sparkles,
  Save,
  Wand2,
} from "lucide-react";
import { CAR_MAKES_MODELS, CAR_YEARS } from "@/data/carsData";
import { useSiteConfig } from "@/components/SiteConfigProvider";
import {
  slugifyText,
  formatAedPrice,
  estimateMonthlyEmi,
} from "@/lib/slugify";
import { uploadCompressedImages } from "@/utils/imageCompressor";
import { useAdminContext } from "@/components/admin/AdminShell";

const MAKES_LIST = Object.keys(CAR_MAKES_MODELS);

const FEATURE_PRESETS = [
  {
    title: "GCC Specifications",
    detail: "Verified UAE/GCC-specification vehicle built for Gulf climate",
  },
  {
    title: "Full Service History",
    detail: "Complete documented maintenance record available for buyer review",
  },
  {
    title: "2 Original Keys",
    detail: "Complete with both factory remote smart keys",
  },
  {
    title: "Active Agency Warranty",
    detail: "Covered under transferable UAE dealer warranty",
  },
  {
    title: "Accident-Free Original Paint",
    detail: "Multi-point chassis and paint-meter verified inspection",
  },
  {
    title: "RTA Passing Guaranteed",
    detail: "Ready for immediate RTA Tasjeel transfer in Al Quoz",
  },
];

export default function CarForm({ mode = "create", initialCar = null }) {
  const router = useRouter();
  const { refreshOverview, showToast } = useAdminContext();
  const { valuation } = useSiteConfig();

  const [make, setMake] = useState(initialCar?.make || "Toyota");
  const [model, setModel] = useState(initialCar?.model || "");
  const [year, setYear] = useState(String(initialCar?.year || "2024"));
  const [title, setTitle] = useState(initialCar?.title || "");
  const [slug, setSlug] = useState(initialCar?.slug || "");
  const [subtitle, setSubtitle] = useState(initialCar?.subtitle || "");
  const [category, setCategory] = useState(initialCar?.category || "suv");
  const [status, setStatus] = useState(initialCar?.status || "available");
  const [featuredOnHome, setFeaturedOnHome] = useState(
    initialCar?.featuredOnHome ?? true
  );
  const [sortOrder, setSortOrder] = useState(
    String(initialCar?.sortOrder ?? 0)
  );

  const [priceAed, setPriceAed] = useState(
    initialCar?.priceAed ? String(initialCar.priceAed) : ""
  );
  const [monthlyEmi, setMonthlyEmi] = useState(initialCar?.monthlyEmi || "");
  const [mileageKm, setMileageKm] = useState(
    initialCar?.mileageKm ? String(initialCar.mileageKm) : ""
  );
  const [spec, setSpec] = useState(initialCar?.spec || "GCC Specs");
  const [trim, setTrim] = useState(initialCar?.trim || "");
  const [transmission, setTransmission] = useState(
    initialCar?.transmission || "Automatic"
  );
  const [exteriorColor, setExteriorColor] = useState(
    initialCar?.exteriorColor || ""
  );
  const [interiorColor, setInteriorColor] = useState(
    initialCar?.interiorColor || ""
  );
  const [location, setLocation] = useState(
    initialCar?.location || "Al Quoz 3, Dubai"
  );
  const [badge, setBadge] = useState(
    initialCar?.rawBadge ?? initialCar?.badge ?? "Full Service History"
  );

  const [gallery, setGallery] = useState(
    Array.isArray(initialCar?.gallery) && initialCar.gallery.length > 0
      ? initialCar.gallery
      : initialCar?.image
      ? [initialCar.image]
      : []
  );
  const [manualImageUrl, setManualImageUrl] = useState("");
  const [uploadingPhotos, setUploadingPhotos] = useState(false);

  const [aboutText, setAboutText] = useState(
    Array.isArray(initialCar?.about) && initialCar.about.length > 0
      ? initialCar.about.join("\n\n")
      : ""
  );

  const [premiumFeatures, setPremiumFeatures] = useState(
    Array.isArray(initialCar?.premiumFeatures) &&
      initialCar.premiumFeatures.length > 0
      ? initialCar.premiumFeatures
      : [
          {
            title: "GCC Specifications",
            detail: "Verified UAE/GCC-specification vehicle",
          },
        ]
  );

  const [detailedSpecs, setDetailedSpecs] = useState(
    Array.isArray(initialCar?.detailedSpecs) &&
      initialCar.detailedSpecs.length > 0
      ? initialCar.detailedSpecs
      : [
          { label: "Regional Specs", value: "GCC Specs" },
          { label: "Showroom Location", value: "Al Quoz 3, Dubai" },
        ]
  );

  const [saving, setSaving] = useState(false);
  const [error, setError] = useState("");

  const activeMakesList =
    valuation?.makesList?.length > 0 ? valuation.makesList : MAKES_LIST;
  const modelSuggestions =
    valuation?.makesModels?.[make] || CAR_MAKES_MODELS[make] || [];
  const activeYearsList =
    valuation?.years?.length > 0 ? valuation.years : CAR_YEARS;

  const handleGenerateSlugAndTitle = () => {
    const generatedTitle =
      title.trim() || [make, model].filter(Boolean).join(" ").trim();
    if (!title.trim() && generatedTitle) {
      setTitle(generatedTitle);
    }
    const cleanKm = String(mileageKm || "").replace(/\D/g, "");
    const nextSlug = slugifyText(
      [year, generatedTitle, spec, cleanKm ? `${cleanKm}-km` : ""]
        .filter(Boolean)
        .join(" ")
    );
    setSlug(nextSlug);
  };

  const handleAutoPopulateSpecsTable = () => {
    const cleanKm = Number(String(mileageKm || "0").replace(/\D/g, ""));
    const autoRows = [
      {
        label: "Make & Model",
        value: title.trim() || `${make} ${model}`.trim(),
      },
      { label: "Year", value: String(year) },
      cleanKm > 0
        ? { label: "Mileage", value: `${cleanKm.toLocaleString("en-US")} km` }
        : null,
      spec ? { label: "Regional Specs", value: spec } : null,
      trim ? { label: "Trim / Engine", value: trim } : null,
      transmission ? { label: "Transmission", value: transmission } : null,
      exteriorColor ? { label: "Exterior Color", value: exteriorColor } : null,
      interiorColor ? { label: "Interior Color", value: interiorColor } : null,
      badge ? { label: "Highlight", value: badge } : null,
      location ? { label: "Showroom Location", value: location } : null,
    ].filter(Boolean);

    setDetailedSpecs(autoRows);
    showToast("Technical specifications populated from vehicle fields.");
  };

  const handlePhotoFilesSelected = async (e) => {
    const files = e.target.files;
    if (!files || files.length === 0) return;

    setUploadingPhotos(true);
    setError("");
    try {
      const uploaded = await uploadCompressedImages(files, "cars");
      const urls = uploaded.map((f) => f.url);
      setGallery((prev) => [...prev, ...urls]);
      showToast(`Uploaded ${urls.length} compressed WebP photo(s).`);
    } catch (err) {
      setError(err.message);
    } finally {
      setUploadingPhotos(false);
      e.target.value = "";
    }
  };

  const handleAddManualImage = () => {
    const trimmed = manualImageUrl.trim();
    if (!trimmed) return;
    setGallery((prev) => [...prev, trimmed]);
    setManualImageUrl("");
  };

  const setAsCoverPhoto = (idx) => {
    setGallery((prev) => {
      const target = prev[idx];
      return [target, ...prev.filter((_, i) => i !== idx)];
    });
  };

  const moveGalleryItem = (idx, direction) => {
    const nextIdx = idx + direction;
    if (nextIdx < 0 || nextIdx >= gallery.length) return;
    setGallery((prev) => {
      const copy = [...prev];
      const [moved] = copy.splice(idx, 1);
      copy.splice(nextIdx, 0, moved);
      return copy;
    });
  };

  const removeGalleryItem = (idx) => {
    setGallery((prev) => prev.filter((_, i) => i !== idx));
  };

  const addFeaturePreset = (preset) => {
    if (premiumFeatures.some((f) => f.title === preset.title)) return;
    setPremiumFeatures((prev) => [...prev, { ...preset }]);
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError("");

    const finalTitle =
      title.trim() || [make, model].filter(Boolean).join(" ").trim();
    if (!finalTitle) {
      setError("Please enter a vehicle title (e.g. Porsche Macan Standard).");
      return;
    }

    if (gallery.length === 0) {
      setError("Please upload at least one vehicle photo.");
      return;
    }

    setSaving(true);
    try {
      const aboutParagraphs = aboutText
        .split(/\n+/)
        .map((line) => line.trim())
        .filter(Boolean);

      const payload = {
        title: finalTitle,
        slug: slug.trim(),
        subtitle: subtitle.trim(),
        make: make.trim(),
        model: model.trim(),
        year: Number(year) || 2024,
        category,
        status,
        featuredOnHome,
        sortOrder: Number(sortOrder) || 0,
        priceAed: Number(String(priceAed).replace(/\D/g, "")) || 0,
        monthlyEmi: monthlyEmi.trim(),
        mileageKm: Number(String(mileageKm).replace(/\D/g, "")) || 0,
        spec: spec.trim(),
        trim: trim.trim(),
        transmission: transmission.trim(),
        exteriorColor: exteriorColor.trim(),
        interiorColor: interiorColor.trim(),
        location: location.trim(),
        rawBadge: badge.trim(),
        coverImage: gallery[0],
        gallery,
        about: aboutParagraphs,
        premiumFeatures,
        detailedSpecs,
      };

      const endpoint =
        mode === "edit"
          ? `/api/admin/cars/${initialCar.dbId}`
          : "/api/admin/cars";
      const method = mode === "edit" ? "PUT" : "POST";

      const res = await fetch(endpoint, {
        method,
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify(payload),
      });

      const data = await res.json().catch(() => ({}));
      if (!res.ok) {
        throw new Error(data.error || "Failed to save vehicle.");
      }

      await refreshOverview();
      showToast(
        mode === "edit"
          ? "Vehicle updated & live cache refreshed!"
          : "New showroom vehicle published!"
      );
      router.push("/admin/cars");
    } catch (err) {
      setError(err.message);
    } finally {
      setSaving(false);
    }
  };

  const numericPrice = Number(String(priceAed || "").replace(/\D/g, "")) || 0;

  return (
    <form onSubmit={handleSubmit} className="space-y-6 pb-12">
      {/* Top Action Header */}
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
        <div>
          <Link
            href="/admin/cars"
            className="inline-flex items-center gap-1.5 text-[12.5px] font-semibold text-[#64748B] hover:text-[#111317] mb-1.5"
          >
            <ArrowLeft className="w-3.5 h-3.5" />
            <span>Back to Car Inventory</span>
          </Link>
          <h1 className="text-[24px] sm:text-[28px] font-extrabold text-[#111317] tracking-tight">
            {mode === "edit" ? `Edit: ${initialCar.title}` : "Add Showroom Car"}
          </h1>
        </div>

        <div className="flex items-center gap-3">
          <Link
            href="/admin/cars"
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
                ? "Saving Vehicle..."
                : mode === "edit"
                ? "Save Changes"
                : "Publish Vehicle"}
            </span>
          </button>
        </div>
      </div>

      {error && (
        <div className="rounded-xl bg-[#FEF2F2] border border-[#FECACA] px-4 py-3 text-[13.5px] font-semibold text-[#991B1B]">
          {error}
        </div>
      )}

      {/* 1. Core Identity & Visibility */}
      <section className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-5">
        <div className="border-b border-[#EFECE6] pb-3">
          <h2 className="text-[16px] font-extrabold text-[#111317]">
            1. Vehicle Identity & Status
          </h2>
          <p className="text-[12.5px] text-[#64748B]">
            Vehicles marked as <strong>Sold</strong> are automatically hidden
            from public showroom listings while staying archived here.
          </p>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Make
            </label>
            <input
              list="wtcb-makes-datalist"
              value={make}
              onChange={(e) => setMake(e.target.value)}
              placeholder="e.g. Porsche"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
            <datalist id="wtcb-makes-datalist">
              {activeMakesList.map((m) => (
                <option key={m} value={m} />
              ))}
            </datalist>
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Model
            </label>
            <input
              list="wtcb-models-datalist"
              value={model}
              onChange={(e) => setModel(e.target.value)}
              placeholder="e.g. Macan Standard"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
            <datalist id="wtcb-models-datalist">
              {modelSuggestions.map((mod) => (
                <option key={mod} value={mod} />
              ))}
            </datalist>
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Model Year
            </label>
            <select
              value={year}
              onChange={(e) => setYear(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] bg-white px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            >
              {activeYearsList.concat(
                ["2013", "2012", "2011", "2010"].filter(
                  (y) => !activeYearsList.includes(y)
                )
              ).map((yr) => (
                <option key={yr} value={yr}>
                  {yr}
                </option>
              ))}
            </select>
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Body Category
            </label>
            <select
              value={category}
              onChange={(e) => setCategory(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] bg-white px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            >
              <option value="suv">Luxury & 4x4 SUV</option>
              <option value="sedan">Executive Sedan</option>
              <option value="coupe">Coupe / Sports</option>
              <option value="pickup">Pickup / Truck</option>
              <option value="other">Other</option>
            </select>
          </div>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-2 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Display Title *
            </label>
            <input
              type="text"
              required
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="e.g. Porsche Macan Standard"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <div className="flex items-center justify-between mb-1">
              <label className="text-[12px] font-bold text-[#111317]">
                URL Slug (`/motors/...`)
              </label>
              <button
                type="button"
                onClick={handleGenerateSlugAndTitle}
                className="inline-flex items-center gap-1 text-[11.5px] font-bold text-[#9C2F2A] hover:underline cursor-pointer"
              >
                <Wand2 className="w-3 h-3" />
                <span>Auto-Generate Slug</span>
              </button>
            </div>
            <input
              type="text"
              value={slug}
              onChange={(e) => setSlug(slugifyText(e.target.value))}
              placeholder="auto-generated-from-year-title-specs"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 font-mono text-[12.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>
        </div>

        <div>
          <label className="block text-[12px] font-bold text-[#111317] mb-1">
            Card Subtitle (Optional — auto-built from Specs & Mileage if left
            blank)
          </label>
          <input
            type="text"
            value={subtitle}
            onChange={(e) => setSubtitle(e.target.value)}
            placeholder="e.g. GCC Specs | 86,000 km | Full Service History"
            className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
          />
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-3 gap-4 pt-1">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Listing Status
            </label>
            <select
              value={status}
              onChange={(e) => setStatus(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] bg-white px-3.5 py-2.5 text-[13.5px] font-semibold focus:outline-none focus:border-[#111317]"
            >
              <option value="available">Available (Live on Website)</option>
              <option value="reserved">Reserved (Shows Reserved Badge)</option>
              <option value="sold">Sold (Hidden from Public Site)</option>
            </select>
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Display Priority (Lower shows first)
            </label>
            <input
              type="number"
              value={sortOrder}
              onChange={(e) => setSortOrder(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] tabular-nums focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div className="flex items-end">
            <label className="flex items-center gap-2.5 rounded-xl border border-[#DCDFE4] bg-[#F8F7F5] px-4 py-2.5 w-full cursor-pointer select-none">
              <input
                type="checkbox"
                checked={featuredOnHome}
                onChange={(e) => setFeaturedOnHome(e.target.checked)}
                className="w-4 h-4 accent-[#9C2F2A]"
              />
              <span className="text-[13px] font-bold text-[#111317] inline-flex items-center gap-1.5">
                <Star className="w-4 h-4 text-[#9C2F2A]" />
                Feature on Homepage
              </span>
            </label>
          </div>
        </div>
      </section>

      {/* 2. Pricing, Mileage & Regional Specs */}
      <section className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-5">
        <div className="border-b border-[#EFECE6] pb-3">
          <h2 className="text-[16px] font-extrabold text-[#111317]">
            2. Pricing, Odometer & Showroom Specifications
          </h2>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Price (AED) *
            </label>
            <input
              type="number"
              required
              min="0"
              value={priceAed}
              onChange={(e) => setPriceAed(e.target.value)}
              placeholder="109000"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] tabular-nums focus:outline-none focus:border-[#111317]"
            />
            {numericPrice > 0 && (
              <p className="mt-1 text-[11.5px] text-[#64748B] tabular-nums">
                Displays as: <strong>{formatAedPrice(numericPrice)}</strong>
              </p>
            )}
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Monthly EMI Text (Auto if blank)
            </label>
            <input
              type="text"
              value={monthlyEmi}
              onChange={(e) => setMonthlyEmi(e.target.value)}
              placeholder={
                numericPrice > 0
                  ? estimateMonthlyEmi(numericPrice)
                  : "AED 1,690/mo"
              }
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] tabular-nums focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Mileage (km) *
            </label>
            <input
              type="number"
              required
              min="0"
              value={mileageKm}
              onChange={(e) => setMileageKm(e.target.value)}
              placeholder="86000"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] tabular-nums focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Regional Specification
            </label>
            <select
              value={spec}
              onChange={(e) => setSpec(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] bg-white px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            >
              <option value="GCC Specs">GCC Specs</option>
              <option value="American Specs">American Specs</option>
              <option value="European Specs">European Specs</option>
              <option value="Japanese Specs">Japanese Specs</option>
              <option value="Canadian Specs">Canadian Specs</option>
              <option value="Korean Specs">Korean Specs</option>
            </select>
          </div>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Trim / Powertrain Summary
            </label>
            <input
              type="text"
              value={trim}
              onChange={(e) => setTrim(e.target.value)}
              placeholder="e.g. 2.0L Turbo AWD • Full History"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Transmission
            </label>
            <input
              type="text"
              value={transmission}
              onChange={(e) => setTransmission(e.target.value)}
              placeholder="e.g. 8-Speed Automatic"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Card Highlight Badge
            </label>
            <input
              type="text"
              value={badge}
              onChange={(e) => setBadge(e.target.value)}
              placeholder="e.g. Full Service History"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Exterior Color
            </label>
            <input
              type="text"
              value={exteriorColor}
              onChange={(e) => setExteriorColor(e.target.value)}
              placeholder="e.g. Jet Black Metallic"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Interior Color
            </label>
            <input
              type="text"
              value={interiorColor}
              onChange={(e) => setInteriorColor(e.target.value)}
              placeholder="e.g. Black Leather"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Showroom Branch
            </label>
            <input
              type="text"
              value={location}
              onChange={(e) => setLocation(e.target.value)}
              placeholder="Al Quoz 3, Dubai"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>
        </div>
      </section>

      {/* 3. Multi-Photo Showroom Gallery Uploader */}
      <section className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-5">
        <div className="border-b border-[#EFECE6] pb-3 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-2">
          <div>
            <h2 className="text-[16px] font-extrabold text-[#111317]">
              3. Showroom Photo Gallery *
            </h2>
            <p className="text-[12.5px] text-[#64748B]">
              Photos are automatically compressed to fast WebP before uploading.
              The first photo is used as the main cover image.
            </p>
          </div>
        </div>

        <div className="flex flex-col sm:flex-row items-stretch sm:items-center gap-3">
          <label className="inline-flex items-center justify-center gap-2 bg-[#111317] hover:bg-[#9C2F2A] text-white text-[13px] font-bold px-5 py-3 rounded-xl transition-colors cursor-pointer">
            <Upload className="w-4 h-4" />
            <span>
              {uploadingPhotos
                ? "Compressing & Uploading..."
                : "Upload Car Photos (Multiple Allowed)"}
            </span>
            <input
              type="file"
              accept="image/jpeg,image/png,image/webp,image/avif"
              multiple
              disabled={uploadingPhotos}
              onChange={handlePhotoFilesSelected}
              className="hidden"
            />
          </label>

          <div className="flex-1 flex items-center gap-2">
            <input
              type="text"
              value={manualImageUrl}
              onChange={(e) => setManualImageUrl(e.target.value)}
              placeholder="Or paste existing image path (e.g. /images/car-porsche-macan.webp)"
              className="flex-1 rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13px] focus:outline-none focus:border-[#111317]"
            />
            <button
              type="button"
              onClick={handleAddManualImage}
              className="px-3.5 py-2.5 rounded-xl border border-[#DCDFE4] bg-[#F8F7F5] hover:bg-[#ECEAE4] text-[12.5px] font-bold text-[#111317] cursor-pointer shrink-0"
            >
              Add URL
            </button>
          </div>
        </div>

        {gallery.length > 0 && (
          <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 gap-3.5 pt-2">
            {gallery.map((imgUrl, idx) => (
              <div
                key={`${imgUrl}-${idx}`}
                className={`group relative rounded-xl overflow-hidden border bg-[#F8F7F5] ${
                  idx === 0
                    ? "border-[#9C2F2A] ring-2 ring-[#9C2F2A]/20"
                    : "border-[#E5E4DF]"
                }`}
              >
                <div className="relative aspect-4/3 w-full bg-[#0B0D10]">
                  <Image
                    src={imgUrl}
                    alt={`Vehicle gallery ${idx + 1}`}
                    fill
                    className="object-cover"
                  />
                  {idx === 0 && (
                    <span className="absolute top-2 left-2 bg-[#9C2F2A] text-white text-[10px] font-mono font-bold uppercase px-2 py-0.5 rounded-md">
                      Cover Photo
                    </span>
                  )}
                </div>

                <div className="p-2 flex items-center justify-between gap-1 bg-white">
                  <div className="flex items-center gap-1">
                    <button
                      type="button"
                      disabled={idx === 0}
                      onClick={() => moveGalleryItem(idx, -1)}
                      className="p-1 rounded hover:bg-[#F3F4F6] disabled:opacity-30 cursor-pointer"
                      title="Move earlier"
                    >
                      <ArrowLeft className="w-3.5 h-3.5" />
                    </button>
                    <button
                      type="button"
                      disabled={idx === gallery.length - 1}
                      onClick={() => moveGalleryItem(idx, 1)}
                      className="p-1 rounded hover:bg-[#F3F4F6] disabled:opacity-30 cursor-pointer"
                      title="Move later"
                    >
                      <ArrowRight className="w-3.5 h-3.5" />
                    </button>
                    {idx !== 0 && (
                      <button
                        type="button"
                        onClick={() => setAsCoverPhoto(idx)}
                        className="text-[11px] font-bold text-[#9C2F2A] hover:underline px-1 cursor-pointer"
                      >
                        Set Cover
                      </button>
                    )}
                  </div>

                  <button
                    type="button"
                    onClick={() => removeGalleryItem(idx)}
                    className="p-1 rounded text-[#DC2626] hover:bg-[#FEF2F2] cursor-pointer"
                    title="Remove photo"
                  >
                    <Trash2 className="w-3.5 h-3.5" />
                  </button>
                </div>
              </div>
            ))}
          </div>
        )}
      </section>

      {/* 4. Vehicle Description & Premium Features */}
      <section className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-5">
        <div className="border-b border-[#EFECE6] pb-3">
          <h2 className="text-[16px] font-extrabold text-[#111317]">
            4. Showroom Overview & Key Highlights
          </h2>
        </div>

        <div>
          <label className="block text-[12px] font-bold text-[#111317] mb-1">
            About This Vehicle (Separate paragraphs with a new line)
          </label>
          <textarea
            rows={5}
            value={aboutText}
            onChange={(e) => setAboutText(e.target.value)}
            placeholder="Describe condition, service history, warranty coverage, keys, and Al Quoz showroom inspection readiness..."
            className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-3 text-[13.5px] leading-relaxed focus:outline-none focus:border-[#111317]"
          />
        </div>

        <div className="space-y-3">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <label className="text-[12.5px] font-bold text-[#111317]">
              Premium Feature Cards
            </label>
            <button
              type="button"
              onClick={() =>
                setPremiumFeatures((prev) => [
                  ...prev,
                  { title: "", detail: "" },
                ])
              }
              className="inline-flex items-center gap-1 text-[12px] font-bold text-[#9C2F2A] hover:underline cursor-pointer"
            >
              <Plus className="w-3.5 h-3.5" />
              <span>Add Feature Row</span>
            </button>
          </div>

          <div className="flex flex-wrap items-center gap-1.5">
            <span className="text-[11.5px] text-[#64748B] mr-1">
              Quick add:
            </span>
            {FEATURE_PRESETS.map((preset) => (
              <button
                key={preset.title}
                type="button"
                onClick={() => addFeaturePreset(preset)}
                className="text-[11.5px] font-semibold bg-[#F8F7F5] hover:bg-[#ECEAE4] border border-[#E5E4DF] text-[#111317] px-2.5 py-1 rounded-lg cursor-pointer"
              >
                + {preset.title}
              </button>
            ))}
          </div>

          <div className="space-y-2.5">
            {premiumFeatures.map((feat, idx) => (
              <div
                key={idx}
                className="grid grid-cols-1 sm:grid-cols-12 gap-2.5 items-start bg-[#FAF9F7] p-3 rounded-xl border border-[#EFECE6]"
              >
                <input
                  type="text"
                  placeholder="Feature title (e.g. Full Service History)"
                  value={feat.title}
                  onChange={(e) => {
                    const val = e.target.value;
                    setPremiumFeatures((prev) =>
                      prev.map((item, i) =>
                        i === idx ? { ...item, title: val } : item
                      )
                    );
                  }}
                  className="sm:col-span-4 rounded-lg border border-[#DCDFE4] bg-white px-3 py-2 text-[13px] font-semibold focus:outline-none focus:border-[#111317]"
                />
                <input
                  type="text"
                  placeholder="Short detail description"
                  value={feat.detail}
                  onChange={(e) => {
                    const val = e.target.value;
                    setPremiumFeatures((prev) =>
                      prev.map((item, i) =>
                        i === idx ? { ...item, detail: val } : item
                      )
                    );
                  }}
                  className="sm:col-span-7 rounded-lg border border-[#DCDFE4] bg-white px-3 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
                />
                <button
                  type="button"
                  onClick={() =>
                    setPremiumFeatures((prev) =>
                      prev.filter((_, i) => i !== idx)
                    )
                  }
                  className="sm:col-span-1 p-2 rounded-lg text-[#DC2626] hover:bg-[#FEF2F2] flex items-center justify-center cursor-pointer"
                  aria-label="Remove feature"
                >
                  <Trash2 className="w-4 h-4" />
                </button>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* 5. Detailed Technical Specs Table */}
      <section className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-4">
        <div className="border-b border-[#EFECE6] pb-3 flex flex-wrap items-center justify-between gap-2">
          <div>
            <h2 className="text-[16px] font-extrabold text-[#111317]">
              5. Technical Specifications Table
            </h2>
            <p className="text-[12.5px] text-[#64748B]">
              Displayed on the vehicle detail page (`/motors/[slug]`).
            </p>
          </div>
          <div className="flex items-center gap-3">
            <button
              type="button"
              onClick={handleAutoPopulateSpecsTable}
              className="inline-flex items-center gap-1.5 text-[12px] font-bold bg-[#F8F7F5] hover:bg-[#ECEAE4] border border-[#DCDFE4] text-[#111317] px-3 py-1.5 rounded-lg cursor-pointer"
            >
              <Sparkles className="w-3.5 h-3.5 text-[#9C2F2A]" />
              <span>Auto-Fill From Fields Above</span>
            </button>
            <button
              type="button"
              onClick={() =>
                setDetailedSpecs((prev) => [...prev, { label: "", value: "" }])
              }
              className="inline-flex items-center gap-1 text-[12px] font-bold text-[#9C2F2A] hover:underline cursor-pointer"
            >
              <Plus className="w-3.5 h-3.5" />
              <span>Add Spec Row</span>
            </button>
          </div>
        </div>

        <div className="space-y-2">
          {detailedSpecs.map((row, idx) => (
            <div
              key={idx}
              className="grid grid-cols-1 sm:grid-cols-12 gap-2.5 items-center"
            >
              <input
                type="text"
                placeholder="Spec Label (e.g. Warranty)"
                value={row.label}
                onChange={(e) => {
                  const val = e.target.value;
                  setDetailedSpecs((prev) =>
                    prev.map((item, i) =>
                      i === idx ? { ...item, label: val } : item
                    )
                  );
                }}
                className="sm:col-span-5 rounded-lg border border-[#DCDFE4] px-3 py-2 text-[13px] font-semibold focus:outline-none focus:border-[#111317]"
              />
              <input
                type="text"
                placeholder="Spec Value (e.g. 6 Years / 200,000 km)"
                value={row.value}
                onChange={(e) => {
                  const val = e.target.value;
                  setDetailedSpecs((prev) =>
                    prev.map((item, i) =>
                      i === idx ? { ...item, value: val } : item
                    )
                  );
                }}
                className="sm:col-span-6 rounded-lg border border-[#DCDFE4] px-3 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
              />
              <button
                type="button"
                onClick={() =>
                  setDetailedSpecs((prev) => prev.filter((_, i) => i !== idx))
                }
                className="sm:col-span-1 p-2 rounded-lg text-[#DC2626] hover:bg-[#FEF2F2] flex items-center justify-center cursor-pointer"
                aria-label="Remove spec row"
              >
                <Trash2 className="w-4 h-4" />
              </button>
            </div>
          ))}
        </div>
      </section>
    </form>
  );
}

