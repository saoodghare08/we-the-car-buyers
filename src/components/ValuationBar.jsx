"use client";

import { useState } from "react";
import { ArrowRight, ChevronDown, CheckCircle2, X } from "lucide-react";
import { CarValuationEmblem } from "./Icons";
import { useSiteConfig } from "./SiteConfigProvider";

export default function ValuationBar() {
  const { valuation } = useSiteConfig();
  const [make, setMake] = useState("");
  const [model, setModel] = useState("");
  const [year, setYear] = useState("");
  const [mileage, setMileage] = useState("");
  const [emirate, setEmirate] = useState("");
  const [errors, setErrors] = useState({});
  const [modalOpen, setModalOpen] = useState(false);
  const [phone, setPhone] = useState("");
  const [fullName, setFullName] = useState("");
  const [submittingLead, setSubmittingLead] = useState(false);
  const [leadError, setLeadError] = useState("");
  const [submitted, setSubmitted] = useState(false);

  const makesList = valuation.makesList || [];
  const availableModels = make ? valuation.makesModels?.[make] || [] : [];
  const yearsList = valuation.years || [];
  const emiratesList = valuation.emirates || [];

  const handleMakeChange = (e) => {
    const nextMake = e.target.value;
    setMake(nextMake);
    setModel("");
    if (errors.make) setErrors((prev) => ({ ...prev, make: false }));
  };

  const handleMileageChange = (e) => {
    const raw = e.target.value.replace(/[^0-9]/g, "");
    if (!raw) {
      setMileage("");
      return;
    }
    const formatted = Number(raw).toLocaleString("en-US");
    setMileage(formatted);
    if (errors.mileage) setErrors((prev) => ({ ...prev, mileage: false }));
  };

  const handlePrimarySubmit = (e) => {
    e.preventDefault();
    const nextErrors = {
      make: !make,
      model: !model,
      year: !year,
      mileage: !mileage,
      emirate: !emirate,
    };

    const hasError = Object.values(nextErrors).some(Boolean);
    setErrors(nextErrors);

    if (!hasError) {
      setSubmitted(false);
      setModalOpen(true);
    }
  };

  const handleFinalLeadSubmit = async (e) => {
    e.preventDefault();
    setLeadError("");
    if (!fullName.trim() || phone.replace(/\D/g, "").length < 8) {
      setLeadError("Please enter your full name and a valid UAE mobile number.");
      return;
    }

    setSubmittingLead(true);
    try {
      const cleanLocalPhone = phone.trim().replace(/^\+?971\s*/, "");
      const res = await fetch("/api/leads", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          leadType: "valuation",
          fullName: fullName.trim(),
          phone: `+971 ${cleanLocalPhone}`,
          carMake: make,
          carModel: model,
          carYear: year,
          mileageKm: mileage,
          emirate,
        }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) {
        throw new Error(
          data.error || "Could not submit your valuation request."
        );
      }
      setSubmitted(true);
    } catch (err) {
      setLeadError(err.message);
    } finally {
      setSubmittingLead(false);
    }
  };

  const hasAnyError = Object.values(errors).some(Boolean);

  return (
    <>
      <div
        id="valuation-bar"
        style={{ transform: "translateY(-20%)" }}
        className="relative z-20 max-w-335 mx-auto px-4 sm:px-6 lg:px-8 scroll-mt-32"
      >
        <div className="bg-white rounded-2xl border border-[#E5E4E0] shadow-[0_14px_40px_-10px_rgba(17,19,23,0.12)] px-5 py-5 sm:px-6 sm:pt-5 sm:pb-3.5">
          <form onSubmit={handlePrimarySubmit} noValidate>
            <div className="flex flex-col xl:flex-row xl:items-center gap-4 xl:gap-3">
              {/* Left Title & Emblem */}
              <div className="flex items-center gap-3 shrink-0 xl:pr-1">
                <CarValuationEmblem className="w-11 h-11 shrink-0" />
                <div>
                  <h2 className="text-[17px] sm:text-[18px] font-bold text-[#111317] tracking-[-0.015em] leading-tight">
                    Get your car valuation
                  </h2>
                  <p className="text-[12px] text-[#64748B] mt-0.5 whitespace-nowrap">
                    Tell us a few details to get started
                  </p>
                </div>
              </div>

              {/* 5 Horizontal Field Boxes */}
              <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-5 gap-2.5 flex-1 min-w-0">
                {/* 1. Car Make */}
                <div
                  className={`relative rounded-[9px] border bg-white px-3 py-2 transition-colors min-w-0 ${errors.make
                    ? "border-[#9C2F2A] bg-[#FDF6F5]"
                    : "border-[#DCDFE4] hover:border-[#9C2F2A]/60 focus-within:border-[#111317]"
                    }`}
                >
                  <label
                    htmlFor="car-make"
                    className="block text-[11px] font-bold text-[#111317] leading-tight"
                  >
                    Car Make
                  </label>
                  <div className="relative flex items-center mt-0.5">
                    <select
                      id="car-make"
                      value={make}
                      onChange={handleMakeChange}
                      className={`valuation-select w-full pr-4 bg-transparent text-[12.5px] focus:outline-none cursor-pointer ${make ? "text-[#111317] font-medium" : "text-[#64748B]"
                        }`}
                    >
                      <option value="">Select make</option>
                      {makesList.map((m) => (
                        <option key={m} value={m} className="text-[#111317]">
                          {m}
                        </option>
                      ))}
                    </select>
                    <ChevronDown className="w-3.5 h-3.5 text-[#4B5563] pointer-events-none absolute right-0" />
                  </div>
                </div>

                {/* 2. Car Model */}
                <div
                  className={`relative rounded-[9px] border bg-white px-3 py-2 transition-colors min-w-0 ${errors.model
                    ? "border-[#9C2F2A] bg-[#FDF6F5]"
                    : "border-[#DCDFE4] hover:border-[#9C2F2A]/60 focus-within:border-[#111317]"
                    }`}
                >
                  <label
                    htmlFor="car-model"
                    className="block text-[11px] font-bold text-[#111317] leading-tight"
                  >
                    Car Model
                  </label>
                  <div className="relative flex items-center mt-0.5">
                    <select
                      id="car-model"
                      value={model}
                      onChange={(e) => {
                        setModel(e.target.value);
                        if (errors.model)
                          setErrors((prev) => ({ ...prev, model: false }));
                      }}
                      className={`valuation-select w-full pr-4 bg-transparent text-[12.5px] focus:outline-none cursor-pointer ${model ? "text-[#111317] font-medium" : "text-[#64748B]"
                        }`}
                    >
                      <option value="">Select model</option>
                      {availableModels.map((mod) => (
                        <option
                          key={mod}
                          value={mod}
                          className="text-[#111317]"
                        >
                          {mod}
                        </option>
                      ))}
                    </select>
                    <ChevronDown className="w-3.5 h-3.5 text-[#4B5563] pointer-events-none absolute right-0" />
                  </div>
                </div>

                {/* 3. Year */}
                <div
                  className={`relative rounded-[9px] border bg-white px-3 py-2 transition-colors min-w-0 ${errors.year
                    ? "border-[#9C2F2A] bg-[#FDF6F5]"
                    : "border-[#DCDFE4] hover:border-[#9C2F2A]/60 focus-within:border-[#111317]"
                    }`}
                >
                  <label
                    htmlFor="car-year"
                    className="block text-[11px] font-bold text-[#111317] leading-tight"
                  >
                    Year
                  </label>
                  <div className="relative flex items-center mt-0.5">
                    <select
                      id="car-year"
                      value={year}
                      onChange={(e) => {
                        setYear(e.target.value);
                        if (errors.year)
                          setErrors((prev) => ({ ...prev, year: false }));
                      }}
                      className={`valuation-select w-full pr-4 bg-transparent text-[12.5px] focus:outline-none cursor-pointer tabular-nums ${year ? "text-[#111317] font-medium" : "text-[#64748B]"
                        }`}
                    >
                      <option value="">Select year</option>
                      {yearsList.map((yr) => (
                        <option key={yr} value={yr} className="text-[#111317]">
                          {yr}
                        </option>
                      ))}
                    </select>
                    <ChevronDown className="w-3.5 h-3.5 text-[#4B5563] pointer-events-none absolute right-0" />
                  </div>
                </div>

                {/* 4. Mileage (km) */}
                <div
                  className={`relative rounded-[9px] border bg-white px-3 py-2 transition-colors min-w-0 ${errors.mileage
                    ? "border-[#9C2F2A] bg-[#FDF6F5]"
                    : "border-[#DCDFE4] hover:border-[#9C2F2A]/60 focus-within:border-[#111317]"
                    }`}
                >
                  <label
                    htmlFor="car-mileage"
                    className="block text-[11px] font-bold text-[#111317] leading-tight"
                  >
                    Mileage (km)
                  </label>
                  <input
                    id="car-mileage"
                    type="text"
                    inputMode="numeric"
                    placeholder="Enter mileage"
                    value={mileage}
                    onChange={handleMileageChange}
                    className="w-full mt-0.5 bg-transparent text-[12.5px] text-[#111317] font-medium placeholder:text-[#64748B] placeholder:font-normal focus:outline-none tabular-nums"
                  />
                </div>

                {/* 5. Emirate */}
                <div
                  className={`relative rounded-[9px] border bg-white px-3 py-2 transition-colors min-w-0 ${errors.emirate
                    ? "border-[#9C2F2A] bg-[#FDF6F5]"
                    : "border-[#DCDFE4] hover:border-[#9C2F2A]/60 focus-within:border-[#111317]"
                    }`}
                >
                  <label
                    htmlFor="car-emirate"
                    className="block text-[11px] font-bold text-[#111317] leading-tight"
                  >
                    Emirate
                  </label>
                  <div className="relative flex items-center mt-0.5">
                    <select
                      id="car-emirate"
                      value={emirate}
                      onChange={(e) => {
                        setEmirate(e.target.value);
                        if (errors.emirate)
                          setErrors((prev) => ({ ...prev, emirate: false }));
                      }}
                      className={`valuation-select w-full pr-4 bg-transparent text-[12.5px] focus:outline-none cursor-pointer ${emirate ? "text-[#111317] font-medium" : "text-[#64748B]"
                        }`}
                    >
                      <option value="">Select emirate</option>
                      {emiratesList.map((em) => (
                        <option key={em} value={em} className="text-[#111317]">
                          {em}
                        </option>
                      ))}
                    </select>
                    <ChevronDown className="w-3.5 h-3.5 text-[#4B5563] pointer-events-none absolute right-0" />
                  </div>
                </div>
              </div>

              {/* Submit Button */}
              <button
                type="submit"
                className="bg-[#111317] hover:bg-[#9C2F2A] active:scale-[0.98] text-white font-semibold text-[13.5px] px-5 h-12.5 rounded-[9px] inline-flex items-center justify-center gap-2 transition-all duration-150 shrink-0 cursor-pointer shadow-xs whitespace-nowrap"
              >
                <span>Get Free Valuation</span>
                <ArrowRight className="w-4 h-4 stroke-2" />
              </button>
            </div>

            {/* Bottom Caption Row */}
            <div className="mt-2.5 flex flex-wrap items-center justify-between gap-2">
              <div className="text-[12px] font-medium text-[#9C2F2A]">
                {hasAnyError &&
                  "Please complete the highlighted vehicle fields above to continue."}
              </div>
              <div className="ml-auto inline-flex items-center gap-1.5 text-[11.5px] text-[#526071]">
                <span
                  className="inline-flex items-center justify-center w-3.5 h-3.5 rounded-full bg-[#9C2F2A] text-white text-[9px] font-bold leading-none"
                  aria-hidden="true"
                >
                  i
                </span>
                <span>Free valuation and inspection by our car experts</span>
              </div>
            </div>
          </form>
        </div>
      </div>

      {/* Step 2 Contact & Instant Valuation Confirmation Modal */}
      {modalOpen && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-[#111317]/65 backdrop-blur-[2px] p-4"
          role="dialog"
          aria-modal="true"
          aria-labelledby="valuation-modal-title"
        >
          <div className="bg-white rounded-2xl border border-[#E6E5E1] max-w-md w-full p-6 sm:p-7 shadow-2xl relative">
            <button
              type="button"
              onClick={() => setModalOpen(false)}
              className="absolute right-4 top-4 p-1.5 rounded-lg text-[#64748B] hover:text-[#111317] hover:bg-[#F8F7F5] transition-colors cursor-pointer"
              aria-label="Close valuation modal"
            >
              <X className="w-5 h-5" />
            </button>

            {!submitted ? (
              <>
                <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-[#FDF6F5] border border-[#9C2F2A]/25 text-[12px] font-semibold text-[#9C2F2A] mb-3">
                  <span>
                    {year} {make} {model}
                  </span>
                  <span>•</span>
                  <span className="tabular-nums">{mileage} km</span>
                  <span>•</span>
                  <span>{emirate}</span>
                </div>

                <h3
                  id="valuation-modal-title"
                  className="text-xl font-bold text-[#111317] tracking-tight"
                >
                  Where should we send your valuation?
                </h3>
                <p className="text-sm text-[#4B5563] mt-1">
                  Our UAE valuation specialists will prepare your instant offer
                  and free 20-minute inspection slot.
                </p>

                <form onSubmit={handleFinalLeadSubmit} className="mt-5 space-y-4">
                  {leadError && (
                    <div className="rounded-lg bg-[#FEF2F2] border border-[#FECACA] px-3 py-2 text-xs font-semibold text-[#991B1B]">
                      {leadError}
                    </div>
                  )}

                  <div>
                    <label
                      htmlFor="seller-name"
                      className="block text-xs font-bold text-[#111317] mb-1.5"
                    >
                      Your Full Name
                    </label>
                    <input
                      id="seller-name"
                      type="text"
                      required
                      placeholder="e.g. Ahmed Al Mansoori"
                      value={fullName}
                      onChange={(e) => setFullName(e.target.value)}
                      className="w-full px-3.5 py-2.5 rounded-lg border border-[#DCDFE4] focus:border-[#9C2F2A] text-sm text-[#111317] focus:outline-none"
                    />
                  </div>

                  <div>
                    <label
                      htmlFor="seller-phone"
                      className="block text-xs font-bold text-[#111317] mb-1.5"
                    >
                      UAE Mobile Number (WhatsApp &amp; Call)
                    </label>
                    <div className="flex">
                      <span className="inline-flex items-center px-3 rounded-l-lg border border-r-0 border-[#DCDFE4] bg-[#F8F7F5] text-sm font-semibold text-[#111317] tabular-nums">
                        +971
                      </span>
                      <input
                        id="seller-phone"
                        type="tel"
                        required
                        placeholder="50 123 4567"
                        value={phone}
                        onChange={(e) => setPhone(e.target.value)}
                        className="w-full px-3.5 py-2.5 rounded-r-lg border border-[#DCDFE4] focus:border-[#9C2F2A] text-sm text-[#111317] tabular-nums focus:outline-none"
                      />
                    </div>
                  </div>

                  <button
                    type="submit"
                    disabled={submittingLead}
                    className="w-full py-3.5 rounded-lg bg-[#9C2F2A] hover:bg-[#822420] active:scale-[0.99] text-white font-bold text-sm inline-flex items-center justify-center gap-2 transition-all cursor-pointer disabled:opacity-60"
                  >
                    <span>
                      {submittingLead
                        ? "Submitting Valuation..."
                        : "Confirm & Get My Free Offer"}
                    </span>
                    {!submittingLead && <ArrowRight className="w-4 h-4" />}
                  </button>
                </form>
              </>
            ) : (
              <div className="py-4 text-center space-y-3">
                <div className="w-12 h-12 rounded-full bg-emerald-50 text-emerald-600 flex items-center justify-center mx-auto">
                  <CheckCircle2 className="w-7 h-7" />
                </div>
                <h3 className="text-xl font-bold text-[#111317]">
                  Valuation Request Received
                </h3>
                <p className="text-sm text-[#4B5563] leading-relaxed">
                  Thank you,{" "}
                  <span className="font-semibold text-[#111317]">{fullName}</span>
                  . Our senior car buyer is reviewing your{" "}
                  <span className="font-semibold text-[#111317]">
                    {year} {make} {model}
                  </span>{" "}
                  and will contact you on{" "}
                  <span className="font-semibold text-[#111317] tabular-nums">
                    +971 {phone}
                  </span>{" "}
                  within minutes.
                </p>
                <button
                  type="button"
                  onClick={() => setModalOpen(false)}
                  className="mt-2 px-6 py-2.5 rounded-lg bg-[#111317] text-white text-sm font-semibold cursor-pointer"
                >
                  Done
                </button>
              </div>
            )}
          </div>
        </div>
      )}
    </>
  );
}
