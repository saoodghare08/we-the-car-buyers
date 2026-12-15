"use client";

import { useState, useEffect } from "react";
import {
  Phone,
  Mail,
  Trash2,
  Search,
  Inbox,
  CheckCircle2,
  StickyNote,
} from "lucide-react";
import { useAdminContext } from "@/components/admin/AdminShell";
import { WhatsAppIcon } from "@/components/Icons";

function buildWhatsAppReplyHref(lead) {
  const digits = String(lead.phone || "").replace(/\D/g, "");
  if (!digits) return null;
  const intl = digits.startsWith("0") ? `971${digits.slice(1)}` : digits;
  const vehicle = [lead.carYear, lead.carMake, lead.carModel]
    .filter(Boolean)
    .join(" ");
  const greeting = vehicle
    ? `Hello ${lead.fullName}, this is We The Car Buyers in Al Quoz regarding your ${vehicle} valuation request.`
    : `Hello ${lead.fullName}, this is We The Car Buyers in Al Quoz regarding your inquiry.`;
  return `https://wa.me/${intl}?text=${encodeURIComponent(greeting)}`;
}

export default function AdminLeadsPage() {
  const { refreshOverview, showToast } = useAdminContext();
  const [leads, setLeads] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  const [typeFilter, setTypeFilter] = useState("all");
  const [statusFilter, setStatusFilter] = useState("all");
  const [search, setSearch] = useState("");
  const [editingNoteId, setEditingNoteId] = useState(null);
  const [noteDraft, setNoteDraft] = useState("");

  useEffect(() => {
    let cancelled = false;

    (async () => {
      try {
        const params = new URLSearchParams();
        if (typeFilter !== "all") params.set("type", typeFilter);
        if (statusFilter !== "all") params.set("status", statusFilter);
        if (search.trim()) params.set("search", search.trim());

        const res = await fetch(`/api/admin/leads?${params.toString()}`, {
          credentials: "include",
        });
        const data = await res.json().catch(() => ({}));
        if (!res.ok) throw new Error(data.error || "Unable to load leads.");
        if (!cancelled) {
          setLeads(data.leads || []);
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
  }, [typeFilter, statusFilter, search]);

  const handleUpdateLead = async (id, patch, toastMessage) => {
    try {
      const res = await fetch(`/api/admin/leads/${id}`, {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify(patch),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Update failed.");

      setLeads((prev) => prev.map((l) => (l.id === id ? data.lead : l)));
      await refreshOverview();
      if (toastMessage) showToast(toastMessage);
    } catch (err) {
      showToast(err.message, "error");
    }
  };

  const handleDeleteLead = async (lead) => {
    if (!window.confirm(`Delete inquiry from "${lead.fullName}"?`)) return;
    try {
      const res = await fetch(`/api/admin/leads/${lead.id}`, {
        method: "DELETE",
        credentials: "include",
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Delete failed.");

      setLeads((prev) => prev.filter((l) => l.id !== lead.id));
      await refreshOverview();
      showToast("Lead removed.");
    } catch (err) {
      showToast(err.message, "error");
    }
  };

  return (
    <div className="space-y-6">
      <div>
        <span className="text-[11px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A]">
          Seller Acquisition Pipeline
        </span>
        <h1 className="text-[26px] font-extrabold text-[#111317] tracking-tight">
          Valuation & Contact Leads
        </h1>
        <p className="text-[13px] text-[#64748B] mt-0.5">
          Every Valuation Bar and Contact Us submission is logged here and
          emailed via Namecheap SMTP.
        </p>
      </div>

      {/* Filters */}
      <div className="bg-white rounded-2xl border border-[#E5E4DF] p-4 space-y-3">
        <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-3">
          <div className="flex flex-wrap items-center gap-1.5">
            {[
              { id: "all", label: "All Statuses" },
              { id: "new", label: "New" },
              { id: "contacted", label: "Contacted" },
              { id: "booked", label: "Inspection Booked" },
              { id: "purchased", label: "Car Purchased" },
              { id: "archived", label: "Archived" },
            ].map((tab) => (
              <button
                key={tab.id}
                type="button"
                onClick={() => setStatusFilter(tab.id)}
                className={`px-3 py-1.5 rounded-lg text-[12px] font-bold transition-colors cursor-pointer ${
                  statusFilter === tab.id
                    ? "bg-[#111317] text-white"
                    : "bg-[#F8F7F5] text-[#4B5563] hover:bg-[#ECEAE4]"
                }`}
              >
                {tab.label}
              </button>
            ))}
          </div>

          <div className="flex flex-col sm:flex-row items-stretch sm:items-center gap-2.5">
            <select
              value={typeFilter}
              onChange={(e) => setTypeFilter(e.target.value)}
              className="rounded-xl border border-[#DCDFE4] bg-white px-3 py-2 text-[12.5px] font-semibold focus:outline-none focus:border-[#111317]"
            >
              <option value="all">All Lead Types</option>
              <option value="valuation">Car Valuations</option>
              <option value="contact">Contact Messages</option>
            </select>

            <div className="relative sm:w-64">
              <Search className="w-4 h-4 text-[#64748B] absolute left-3.5 top-1/2 -translate-y-1/2" />
              <input
                type="text"
                value={search}
                onChange={(e) => setSearch(e.target.value)}
                placeholder="Search name, phone, car..."
                className="w-full rounded-xl border border-[#DCDFE4] pl-9 pr-3.5 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
              />
            </div>
          </div>
        </div>
      </div>

      {error && (
        <div className="rounded-xl bg-[#FEF2F2] border border-[#FECACA] px-4 py-3 text-[13px] font-medium text-[#991B1B]">
          {error}
        </div>
      )}

      {loading ? (
        <div className="bg-white rounded-2xl border border-[#E5E4DF] py-14 text-center text-[13.5px] text-[#64748B]">
          Loading seller leads...
        </div>
      ) : leads.length === 0 ? (
        <div className="bg-white rounded-2xl border border-[#E5E4DF] py-14 px-6 text-center">
          <Inbox className="w-9 h-9 text-[#94A3B8] mx-auto mb-2.5" />
          <p className="text-[14.5px] font-bold text-[#111317]">
            No seller inquiries match this filter
          </p>
        </div>
      ) : (
        <div className="space-y-3.5">
          {leads.map((lead) => {
            const waHref = buildWhatsAppReplyHref(lead);
            const carLabel = [lead.carYear, lead.carMake, lead.carModel]
              .filter(Boolean)
              .join(" ");
            const isEditingNote = editingNoteId === lead.id;

            return (
              <div
                key={lead.id}
                className={`bg-white rounded-2xl border p-5 space-y-3.5 ${
                  lead.status === "new"
                    ? "border-[#9C2F2A]/40 ring-1 ring-[#9C2F2A]/10"
                    : "border-[#E5E4DF]"
                }`}
              >
                <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-3">
                  <div className="space-y-1">
                    <div className="flex flex-wrap items-center gap-2">
                      <span
                        className={`text-[11px] font-bold uppercase px-2.5 py-0.5 rounded-md ${
                          lead.leadType === "valuation"
                            ? "bg-[#FDF5F4] text-[#9C2F2A]"
                            : "bg-[#F1F5F9] text-[#334155]"
                        }`}
                      >
                        {lead.leadType === "valuation"
                          ? "Car Valuation"
                          : "Contact Us"}
                      </span>

                      <span className="font-extrabold text-[16px] text-[#111317]">
                        {lead.fullName}
                      </span>

                      <span className="text-[13px] font-mono font-semibold text-[#334155] tabular-nums">
                        {lead.phone}
                      </span>

                      {lead.emirate && (
                        <span className="text-[12px] text-[#64748B]">
                          • {lead.emirate}
                        </span>
                      )}

                      {lead.emailNotified && (
                        <span className="inline-flex items-center gap-1 text-[11px] font-semibold text-emerald-700 bg-emerald-50 px-2 py-0.5 rounded-full">
                          <CheckCircle2 className="w-3 h-3" />
                          SMTP Sent
                        </span>
                      )}
                    </div>

                    <div className="text-[13.5px] text-[#374151]">
                      {carLabel && (
                        <span className="font-bold text-[#111317]">
                          {carLabel}
                          {lead.mileageKm ? ` • ${lead.mileageKm} km` : ""}
                        </span>
                      )}
                      {lead.subject && (
                        <span className="font-semibold text-[#111317]">
                          {carLabel ? " — " : ""}
                          {lead.subject}
                        </span>
                      )}
                    </div>

                    {lead.message && (
                      <p className="text-[13.5px] text-[#4B5563] bg-[#F8F7F5] rounded-xl px-3.5 py-2.5 mt-1.5 leading-relaxed">
                        {lead.message}
                      </p>
                    )}
                  </div>

                  {/* Right Actions */}
                  <div className="flex flex-wrap items-center gap-2 shrink-0">
                    <select
                      value={lead.status}
                      onChange={(e) =>
                        handleUpdateLead(
                          lead.id,
                          { status: e.target.value },
                          `Updated lead status to ${e.target.value}`
                        )
                      }
                      className="rounded-xl border border-[#DCDFE4] bg-[#F8F7F5] px-3 py-2 text-[12.5px] font-bold text-[#111317] cursor-pointer focus:outline-none"
                    >
                      <option value="new">New</option>
                      <option value="contacted">Contacted</option>
                      <option value="booked">Inspection Booked</option>
                      <option value="purchased">Car Purchased</option>
                      <option value="archived">Archived</option>
                    </select>

                    <a
                      href={`tel:${lead.phone}`}
                      className="inline-flex items-center gap-1.5 text-[12.5px] font-bold bg-white hover:bg-[#F8F7F5] border border-[#DCDFE4] text-[#111317] px-3 py-2 rounded-xl"
                    >
                      <Phone className="w-3.5 h-3.5 text-[#9C2F2A]" />
                      <span>Call</span>
                    </a>

                    {waHref && (
                      <a
                        href={waHref}
                        target="_blank"
                        rel="noopener noreferrer"
                        className="inline-flex items-center gap-1.5 text-[12.5px] font-bold bg-[#111317] hover:bg-[#25D366] text-white px-3.5 py-2 rounded-xl transition-colors"
                      >
                        <WhatsAppIcon className="w-3.5 h-3.5" />
                        <span>WhatsApp</span>
                      </a>
                    )}

                    {lead.email && (
                      <a
                        href={`mailto:${lead.email}`}
                        className="p-2 rounded-xl border border-[#DCDFE4] text-[#4B5563] hover:text-[#111317]"
                        title={`Email ${lead.email}`}
                      >
                        <Mail className="w-4 h-4" />
                      </a>
                    )}

                    <button
                      type="button"
                      onClick={() => {
                        if (isEditingNote) {
                          setEditingNoteId(null);
                        } else {
                          setEditingNoteId(lead.id);
                          setNoteDraft(lead.adminNotes || "");
                        }
                      }}
                      className="p-2 rounded-xl border border-[#DCDFE4] text-[#4B5563] hover:text-[#111317] cursor-pointer"
                      title="Internal dealer notes"
                    >
                      <StickyNote className="w-4 h-4" />
                    </button>

                    <button
                      type="button"
                      onClick={() => handleDeleteLead(lead)}
                      className="p-2 rounded-xl border border-[#FECACA] text-[#DC2626] hover:bg-[#FEF2F2] cursor-pointer"
                      title="Delete lead"
                    >
                      <Trash2 className="w-4 h-4" />
                    </button>
                  </div>
                </div>

                {/* Saved Note Preview or Editor */}
                {isEditingNote ? (
                  <div className="pt-2 border-t border-[#EFECE6] flex flex-col sm:flex-row gap-2">
                    <input
                      type="text"
                      value={noteDraft}
                      onChange={(e) => setNoteDraft(e.target.value)}
                      placeholder="Add internal valuation offer, appointment time, or inspection notes..."
                      className="flex-1 rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
                    />
                    <div className="flex items-center gap-2">
                      <button
                        type="button"
                        onClick={async () => {
                          await handleUpdateLead(
                            lead.id,
                            { adminNotes: noteDraft },
                            "Saved dealer note"
                          );
                          setEditingNoteId(null);
                        }}
                        className="px-4 py-2 rounded-xl bg-[#9C2F2A] text-white text-[12.5px] font-bold cursor-pointer"
                      >
                        Save Note
                      </button>
                      <button
                        type="button"
                        onClick={() => setEditingNoteId(null)}
                        className="px-3 py-2 rounded-xl border border-[#DCDFE4] text-[12.5px] font-semibold text-[#4B5563] cursor-pointer"
                      >
                        Cancel
                      </button>
                    </div>
                  </div>
                ) : (
                  lead.adminNotes && (
                    <div className="text-[12.5px] text-[#526071] bg-amber-50/70 border border-amber-200/70 rounded-xl px-3.5 py-2">
                      <strong className="text-[#111317]">Dealer Note:</strong>{" "}
                      {lead.adminNotes}
                    </div>
                  )
                )}
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}
