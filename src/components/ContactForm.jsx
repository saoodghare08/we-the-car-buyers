"use client";

import { useState } from "react";
import { CheckCircle2, Send } from "lucide-react";
import { WhatsAppIcon } from "./Icons";
import { useSiteConfig } from "./SiteConfigProvider";

export default function ContactForm() {
  const { contact } = useSiteConfig();
  const [fullName, setFullName] = useState("");
  const [email, setEmail] = useState("");
  const [phone, setPhone] = useState("");
  const [topic, setTopic] = useState("Sell My Car Valuation");
  const [message, setMessage] = useState("");
  const [website, setWebsite] = useState("");
  const [errors, setErrors] = useState({});
  const [submitting, setSubmitting] = useState(false);
  const [submitError, setSubmitError] = useState("");
  const [submitted, setSubmitted] = useState(false);

  const validate = () => {
    const next = {};
    if (!fullName.trim()) next.fullName = "Please enter your full name.";
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email.trim())) {
      next.email = "Please enter a valid email address.";
    }
    if (message.trim().length < 8) {
      next.message = "Please include a brief message so our team can assist.";
    }
    return next;
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setSubmitError("");
    const nextErrors = validate();
    setErrors(nextErrors);
    if (Object.keys(nextErrors).length > 0) return;

    setSubmitting(true);
    try {
      const trimmedPhone = phone.trim().replace(/^\+?971\s*/, "");
      const formattedPhone = trimmedPhone ? `+971 ${trimmedPhone}` : "Email Inquiry";

      const res = await fetch("/api/leads", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          leadType: "contact",
          fullName: fullName.trim(),
          email: email.trim(),
          phone: formattedPhone,
          subject: topic,
          message: message.trim(),
          website,
        }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) {
        throw new Error(data.error || "Unable to send your message right now.");
      }
      setSubmitted(true);
    } catch (err) {
      setSubmitError(err.message);
    } finally {
      setSubmitting(false);
    }
  };

  if (submitted) {
    return (
      <div className="rounded-2xl bg-white border border-[#E4E3DE] p-7 sm:p-9 shadow-[0_10px_30px_-10px_rgba(17,19,23,0.08)]">
        <div className="w-12 h-12 rounded-full bg-emerald-50 border border-emerald-200 text-emerald-600 flex items-center justify-center mb-4">
          <CheckCircle2 className="w-6 h-6" />
        </div>
        <h3 className="text-[21px] font-extrabold text-[#111317]">
          Message Received by Our Dubai Desk
        </h3>
        <p className="mt-2 text-[14.5px] text-[#4B5563] leading-relaxed">
          Thank you, <strong className="text-[#111317]">{fullName}</strong>. A
          specialist at our Al Quoz Car Buying Centre will respond to{" "}
          <strong className="text-[#111317]">{email}</strong> shortly. For
          immediate assistance, message us directly on WhatsApp below.
        </p>

        <div className="mt-6 flex flex-wrap items-center gap-3">
          <a
            href={contact.whatsappUrl}
            target="_blank"
            rel="noopener noreferrer"
            className="inline-flex items-center gap-2 bg-[#111317] hover:bg-[#9C2F2A] text-white text-[13.5px] font-semibold px-5 py-3 rounded-lg transition-colors"
          >
            <WhatsAppIcon className="w-4.5 h-4.5" />
            <span>Chat on WhatsApp Now</span>
          </a>
          <button
            type="button"
            onClick={() => {
              setSubmitted(false);
              setMessage("");
            }}
            className="text-[13.5px] font-semibold text-[#4B5563] hover:text-[#111317] px-3 py-2 cursor-pointer"
          >
            Send another message
          </button>
        </div>
      </div>
    );
  }

  return (
    <form
      onSubmit={handleSubmit}
      noValidate
      className="rounded-2xl bg-white border border-[#E4E3DE] p-6 sm:p-8 shadow-[0_10px_30px_-10px_rgba(17,19,23,0.08)] space-y-5"
    >
      <div>
        <h2 className="text-[22px] sm:text-[24px] font-extrabold text-[#111317] tracking-tight">
          Send Us a Message
        </h2>
        <p className="mt-1 text-[13.5px] text-[#64748B]">
          Have questions about selling your car, clearing bank finance, or
          viewing a showroom vehicle? Write to us directly.
        </p>
      </div>

      {submitError && (
        <div className="rounded-lg bg-[#FEF2F2] border border-[#FECACA] px-4 py-3 text-[13px] font-semibold text-[#991B1B]">
          {submitError}
        </div>
      )}

      <input
        type="text"
        tabIndex={-1}
        autoComplete="off"
        value={website}
        onChange={(e) => setWebsite(e.target.value)}
        className="hidden"
        aria-hidden="true"
      />

      <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
        <div>
          <label
            htmlFor="contact-name"
            className="block text-[12.5px] font-bold text-[#111317] mb-1.5"
          >
            Full Name <span className="text-[#9C2F2A]">*</span>
          </label>
          <input
            id="contact-name"
            type="text"
            value={fullName}
            onChange={(e) => {
              setFullName(e.target.value);
              if (errors.fullName) setErrors((p) => ({ ...p, fullName: "" }));
            }}
            placeholder="e.g. Tariq Al Mansoori"
            className={`w-full rounded-lg border px-3.5 py-2.75 text-[14px] text-[#111317] placeholder:text-[#94A3B8] focus:outline-none transition-colors ${
              errors.fullName
                ? "border-[#9C2F2A] bg-[#FDF6F5]"
                : "border-[#DCDFE4] focus:border-[#111317]"
            }`}
          />
          {errors.fullName && (
            <p className="mt-1 text-[12px] font-medium text-[#9C2F2A]">
              {errors.fullName}
            </p>
          )}
        </div>

        <div>
          <label
            htmlFor="contact-email"
            className="block text-[12.5px] font-bold text-[#111317] mb-1.5"
          >
            Email Address <span className="text-[#9C2F2A]">*</span>
          </label>
          <input
            id="contact-email"
            type="email"
            value={email}
            onChange={(e) => {
              setEmail(e.target.value);
              if (errors.email) setErrors((p) => ({ ...p, email: "" }));
            }}
            placeholder="you@example.com"
            className={`w-full rounded-lg border px-3.5 py-2.75 text-[14px] text-[#111317] placeholder:text-[#94A3B8] focus:outline-none transition-colors ${
              errors.email
                ? "border-[#9C2F2A] bg-[#FDF6F5]"
                : "border-[#DCDFE4] focus:border-[#111317]"
            }`}
          />
          {errors.email && (
            <p className="mt-1 text-[12px] font-medium text-[#9C2F2A]">
              {errors.email}
            </p>
          )}
        </div>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
        <div>
          <label
            htmlFor="contact-phone"
            className="block text-[12.5px] font-bold text-[#111317] mb-1.5"
          >
            UAE Mobile Number (Optional)
          </label>
          <div className="flex items-center rounded-lg border border-[#DCDFE4] focus-within:border-[#111317] overflow-hidden">
            <span className="px-3 py-2.75 bg-[#F8F7F5] border-r border-[#DCDFE4] text-[13px] font-mono font-semibold text-[#111317]">
              +971
            </span>
            <input
              id="contact-phone"
              type="tel"
              value={phone}
              onChange={(e) => setPhone(e.target.value)}
              placeholder="52 581 8404"
              className="w-full px-3 py-2.75 text-[14px] text-[#111317] placeholder:text-[#94A3B8] focus:outline-none tabular-nums"
            />
          </div>
        </div>

        <div>
          <label
            htmlFor="contact-topic"
            className="block text-[12.5px] font-bold text-[#111317] mb-1.5"
          >
            Subject
          </label>
          <select
            id="contact-topic"
            value={topic}
            onChange={(e) => setTopic(e.target.value)}
            className="w-full rounded-lg border border-[#DCDFE4] bg-white px-3.5 py-2.75 text-[14px] text-[#111317] focus:outline-none focus:border-[#111317]"
          >
            <option value="Sell My Car Valuation">Sell My Car Valuation</option>
            <option value="Book Home Inspection">Book Home Inspection</option>
            <option value="Bank Finance Settlement">
              Bank Finance / Mortgage Settlement
            </option>
            <option value="Buy a Showroom Car">Buy a Showroom Car</option>
            <option value="General Inquiry">General Inquiry</option>
          </select>
        </div>
      </div>

      <div>
        <label
          htmlFor="contact-message"
          className="block text-[12.5px] font-bold text-[#111317] mb-1.5"
        >
          Message <span className="text-[#9C2F2A]">*</span>
        </label>
        <textarea
          id="contact-message"
          rows={4}
          value={message}
          onChange={(e) => {
            setMessage(e.target.value);
            if (errors.message) setErrors((p) => ({ ...p, message: "" }));
          }}
          placeholder="Share your vehicle make, model, year, or how our Al Quoz team can help..."
          className={`w-full rounded-lg border px-3.5 py-2.75 text-[14px] text-[#111317] placeholder:text-[#94A3B8] focus:outline-none transition-colors ${
            errors.message
              ? "border-[#9C2F2A] bg-[#FDF6F5]"
              : "border-[#DCDFE4] focus:border-[#111317]"
          }`}
        />
        {errors.message && (
          <p className="mt-1 text-[12px] font-medium text-[#9C2F2A]">
            {errors.message}
          </p>
        )}
      </div>

      <button
        type="submit"
        disabled={submitting}
        className="w-full sm:w-auto inline-flex items-center justify-center gap-2 bg-[#9C2F2A] hover:bg-[#822420] active:scale-[0.98] text-white font-bold text-[14px] px-7 py-3.5 rounded-lg transition-all duration-150 cursor-pointer disabled:opacity-60"
      >
        <Send className="w-4 h-4" />
        <span>{submitting ? "Sending Message..." : "Submit Message"}</span>
      </button>
    </form>
  );
}

