"use client";

import { useState, useEffect } from "react";
import { Save, Phone, MapPin, Globe, FileCheck2 } from "lucide-react";
import { useAdminContext } from "@/components/admin/AdminShell";

export default function AdminSiteSettingsPage() {
  const { showToast } = useAdminContext();
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState("");

  const [legalName, setLegalName] = useState("");
  const [established, setEstablished] = useState("");
  const [primaryPhone, setPrimaryPhone] = useState("");
  const [supportPhone, setSupportPhone] = useState("");
  const [whatsappNumber, setWhatsappNumber] = useState("");
  const [whatsappDefaultMessage, setWhatsappDefaultMessage] = useState("");
  const [email, setEmail] = useState("");
  const [addressShort, setAddressShort] = useState("");
  const [addressFull, setAddressFull] = useState("");
  const [workingHours, setWorkingHours] = useState("");
  const [googleMapsUrl, setGoogleMapsUrl] = useState("");
  const [googleMapEmbedUrl, setGoogleMapEmbedUrl] = useState("");

  const [instagramUrl, setInstagramUrl] = useState("");
  const [facebookUrl, setFacebookUrl] = useState("");
  const [tiktokUrl, setTiktokUrl] = useState("");
  const [linkedinUrl, setLinkedinUrl] = useState("");

  const [requiredDocsText, setRequiredDocsText] = useState("");
  const [pillarsText, setPillarsText] = useState("");

  useEffect(() => {
    let cancelled = false;
    (async () => {
      try {
        const res = await fetch("/api/admin/settings", {
          credentials: "include",
        });
        const data = await res.json().catch(() => ({}));
        if (!res.ok) {
          throw new Error(data.error || "Unable to load business settings.");
        }

        if (!cancelled && data.contact) {
          const c = data.contact;
          setLegalName(c.legalName || "");
          setEstablished(c.established || "");
          setPrimaryPhone(c.primaryPhone || "");
          setSupportPhone(c.supportPhone || "");
          setWhatsappNumber(c.whatsappNumber || "");
          setWhatsappDefaultMessage(c.whatsappDefaultMessage || "");
          setEmail(c.email || "");
          setAddressShort(c.addressShort || "");
          setAddressFull(c.addressFull || "");
          setWorkingHours(c.workingHours || "");
          setGoogleMapsUrl(c.googleMapsUrl || "");
          setGoogleMapEmbedUrl(c.googleMapEmbedUrl || "");
          setInstagramUrl(c.instagramUrl || "");
          setFacebookUrl(c.facebookUrl || "");
          setTiktokUrl(c.tiktokUrl || "");
          setLinkedinUrl(c.linkedinUrl || "");
          setRequiredDocsText((c.requiredDocuments || []).join("\n"));
          setPillarsText((c.contactPillars || []).join("\n"));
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
  }, []);

  const handleSubmit = async (e) => {
    e.preventDefault();
    setSaving(true);
    setError("");
    try {
      const payload = {
        legalName,
        established,
        primaryPhone,
        supportPhone,
        whatsappNumber,
        whatsappDefaultMessage,
        email,
        addressShort,
        addressFull,
        workingHours,
        googleMapsUrl,
        googleMapEmbedUrl,
        instagramUrl,
        facebookUrl,
        tiktokUrl,
        linkedinUrl,
        requiredDocuments: requiredDocsText
          .split(/\n+/)
          .map((s) => s.trim())
          .filter(Boolean),
        contactPillars: pillarsText
          .split(/\n+/)
          .map((s) => s.trim())
          .filter(Boolean),
      };

      const res = await fetch("/api/admin/settings/contact", {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify(payload),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) {
        throw new Error(data.error || "Failed to save business settings.");
      }

      if (typeof window !== "undefined") {
        window.sessionStorage.removeItem("wtcb_site_config_v1");
      }
      showToast("Business Contact Info saved & 24h RAM cache refreshed!");
    } catch (err) {
      setError(err.message);
    } finally {
      setSaving(false);
    }
  };

  if (loading) {
    return (
      <div className="bg-white rounded-2xl border border-[#E5E4DF] py-14 text-center text-[13.5px] text-[#64748B]">
        Loading business contact configuration...
      </div>
    );
  }

  return (
    <form onSubmit={handleSubmit} className="space-y-6 pb-12">
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
        <div>
          <span className="text-[11px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A]">
            24-Hour Heavy RAM Cache • Global Dealership Identity
          </span>
          <h1 className="text-[26px] font-extrabold text-[#111317] tracking-tight">
            Business Contact &amp; Site Info
          </h1>
          <p className="text-[13px] text-[#64748B] mt-0.5">
            Updates phone numbers, WhatsApp links, email, Al Quoz showroom
            address, hours, and seller document checklists site-wide.
          </p>
        </div>

        <button
          type="submit"
          disabled={saving}
          className="inline-flex items-center gap-2 bg-[#9C2F2A] hover:bg-[#7F231F] text-white text-[13.5px] font-bold px-5 py-2.5 rounded-xl transition-colors cursor-pointer disabled:opacity-60 self-start sm:self-auto"
        >
          <Save className="w-4 h-4" />
          <span>{saving ? "Saving..." : "Save All Settings"}</span>
        </button>
      </div>

      {error && (
        <div className="rounded-xl bg-[#FEF2F2] border border-[#FECACA] px-4 py-3 text-[13.5px] font-semibold text-[#991B1B]">
          {error}
        </div>
      )}

      {/* 1. Phones, WhatsApp & Email */}
      <section className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-4">
        <div className="flex items-center gap-2 border-b border-[#EFECE6] pb-3">
          <Phone className="w-4.5 h-4.5 text-[#9C2F2A]" />
          <h2 className="text-[16px] font-extrabold text-[#111317]">
            1. Direct Phones, WhatsApp &amp; Email
          </h2>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Primary Buying Desk Phone *
            </label>
            <input
              type="text"
              required
              value={primaryPhone}
              onChange={(e) => setPrimaryPhone(e.target.value)}
              placeholder="+971 52 581 8404"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] tabular-nums focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Secondary / Support Phone
            </label>
            <input
              type="text"
              value={supportPhone}
              onChange={(e) => setSupportPhone(e.target.value)}
              placeholder="+971 58 233 3645"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] tabular-nums focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Public Contact Email *
            </label>
            <input
              type="email"
              required
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="info@wethecarbuyers.com"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-3 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              WhatsApp Number (Digits with Country Code) *
            </label>
            <input
              type="text"
              required
              value={whatsappNumber}
              onChange={(e) => setWhatsappNumber(e.target.value)}
              placeholder="971525818404"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 font-mono text-[13.5px] tabular-nums focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div className="lg:col-span-2">
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Default WhatsApp Pre-Filled Greeting
            </label>
            <input
              type="text"
              value={whatsappDefaultMessage}
              onChange={(e) => setWhatsappDefaultMessage(e.target.value)}
              placeholder="Hi We The Car Buyers, I would like assistance..."
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>
        </div>
      </section>

      {/* 2. Showroom Location, Map & Hours */}
      <section className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-4">
        <div className="flex items-center gap-2 border-b border-[#EFECE6] pb-3">
          <MapPin className="w-4.5 h-4.5 text-[#9C2F2A]" />
          <h2 className="text-[16px] font-extrabold text-[#111317]">
            2. Showroom Location, Hours &amp; Map
          </h2>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Brand / Legal Name
            </label>
            <input
              type="text"
              value={legalName}
              onChange={(e) => setLegalName(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Established Year
            </label>
            <input
              type="text"
              value={established}
              onChange={(e) => setEstablished(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] tabular-nums focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Showroom Working Hours
            </label>
            <input
              type="text"
              value={workingHours}
              onChange={(e) => setWorkingHours(e.target.value)}
              placeholder="Daily: 10:00 AM – 8:00 PM"
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-3 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Short Address (Cards / Headings)
            </label>
            <input
              type="text"
              value={addressShort}
              onChange={(e) => setAddressShort(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Clickable Google Maps Link
            </label>
            <input
              type="url"
              value={googleMapsUrl}
              onChange={(e) => setGoogleMapsUrl(e.target.value)}
              placeholder="https://maps.app.goo.gl/..."
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 font-mono text-[12.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Google Maps Embed URL (&lt;iframe&gt; src)
            </label>
            <input
              type="text"
              value={googleMapEmbedUrl}
              onChange={(e) => setGoogleMapEmbedUrl(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 font-mono text-[12.5px] focus:outline-none focus:border-[#111317]"
            />
          </div>
        </div>

        <div>
          <label className="block text-[12px] font-bold text-[#111317] mb-1">
            Full Street Address (Contact Us &amp; Legal Pages)
          </label>
          <textarea
            rows={2}
            value={addressFull}
            onChange={(e) => setAddressFull(e.target.value)}
            className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
          />
        </div>
      </section>

      {/* 3. Social Links */}
      <section className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-4">
        <div className="flex items-center gap-2 border-b border-[#EFECE6] pb-3">
          <Globe className="w-4.5 h-4.5 text-[#9C2F2A]" />
          <h2 className="text-[16px] font-extrabold text-[#111317]">
            3. Social Media Profiles (Optional — Displayed in Footer When Filled)
          </h2>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Instagram URL
            </label>
            <input
              type="url"
              value={instagramUrl}
              onChange={(e) => setInstagramUrl(e.target.value)}
              placeholder="https://www.instagram.com/..."
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Facebook URL
            </label>
            <input
              type="url"
              value={facebookUrl}
              onChange={(e) => setFacebookUrl(e.target.value)}
              placeholder="https://www.facebook.com/..."
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              TikTok URL
            </label>
            <input
              type="url"
              value={tiktokUrl}
              onChange={(e) => setTiktokUrl(e.target.value)}
              placeholder="https://www.tiktok.com/@..."
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              LinkedIn URL
            </label>
            <input
              type="url"
              value={linkedinUrl}
              onChange={(e) => setLinkedinUrl(e.target.value)}
              placeholder="https://www.linkedin.com/company/..."
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
            />
          </div>
        </div>
      </section>

      {/* 4. Seller Documents Checklist & Contact Pillars */}
      <section className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-4">
        <div className="flex items-center gap-2 border-b border-[#EFECE6] pb-3">
          <FileCheck2 className="w-4.5 h-4.5 text-[#9C2F2A]" />
          <h2 className="text-[16px] font-extrabold text-[#111317]">
            4. Seller Documents Checklist &amp; Service Highlights
          </h2>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-2 gap-4">
          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              &ldquo;What to Bring&rdquo; Seller Documents (One item per line)
            </label>
            <textarea
              rows={5}
              value={requiredDocsText}
              onChange={(e) => setRequiredDocsText(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13px] leading-relaxed focus:outline-none focus:border-[#111317]"
            />
          </div>

          <div>
            <label className="block text-[12px] font-bold text-[#111317] mb-1">
              Contact Us Feature Pills (One item per line)
            </label>
            <textarea
              rows={5}
              value={pillarsText}
              onChange={(e) => setPillarsText(e.target.value)}
              className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13px] leading-relaxed focus:outline-none focus:border-[#111317]"
            />
          </div>
        </div>
      </section>
    </form>
  );
}
