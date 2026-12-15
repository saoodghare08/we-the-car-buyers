"use client";

import { useState, useEffect, useCallback } from "react";
import {
  Plus,
  Search,
  Pencil,
  Trash2,
  HelpCircle,
  X,
  Home,
  Tag,
  Eye,
  EyeOff,
} from "lucide-react";
import { useAdminContext } from "@/components/admin/AdminShell";

const CATEGORY_PRESETS = [
  "Process & Valuation",
  "Payment & Security",
  "Bank Finance & Ownership",
  "Vehicle Eligibility",
  "Documents & Corporate",
  "Selling Your Car",
];

const EMPTY_FORM = {
  id: null,
  category: "Process & Valuation",
  question: "",
  answer: "",
  showOnHome: false,
  showOnSellPage: false,
  isActive: true,
  sortOrder: 20,
};

export default function AdminFaqsPage() {
  const { refreshOverview, showToast } = useAdminContext();
  const [faqs, setFaqs] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  const [search, setSearch] = useState("");
  const [placementFilter, setPlacementFilter] = useState("all");

  const [modalOpen, setModalOpen] = useState(false);
  const [formState, setFormState] = useState(EMPTY_FORM);
  const [saving, setSaving] = useState(false);

  const reloadFaqs = useCallback(async () => {
    try {
      const res = await fetch("/api/admin/faqs", { credentials: "include" });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Unable to load FAQs.");
      setFaqs(data.faqs || []);
      setError("");
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    let cancelled = false;
    (async () => {
      try {
        const res = await fetch("/api/admin/faqs", { credentials: "include" });
        const data = await res.json().catch(() => ({}));
        if (!res.ok) throw new Error(data.error || "Unable to load FAQs.");
        if (!cancelled) {
          setFaqs(data.faqs || []);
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

  const openCreateModal = () => {
    setFormState({
      ...EMPTY_FORM,
      sortOrder: faqs.length + 1,
    });
    setModalOpen(true);
  };

  const openEditModal = (faq) => {
    setFormState({
      id: faq.id,
      category: faq.category || "Process & Valuation",
      question: faq.question || "",
      answer: faq.answer || "",
      showOnHome: Boolean(faq.showOnHome),
      showOnSellPage: Boolean(faq.showOnSellPage),
      isActive: Boolean(faq.isActive),
      sortOrder: Number(faq.sortOrder) || 0,
    });
    setModalOpen(true);
  };

  const handleSaveModal = async (e) => {
    e.preventDefault();
    setSaving(true);
    try {
      const isEdit = Boolean(formState.id);
      const endpoint = isEdit
        ? `/api/admin/faqs/${formState.id}`
        : "/api/admin/faqs";
      const method = isEdit ? "PUT" : "POST";

      const res = await fetch(endpoint, {
        method,
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify(formState),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Failed to save FAQ.");

      setModalOpen(false);
      await reloadFaqs();
      await refreshOverview();
      showToast(
        isEdit
          ? "FAQ updated & 24h cache refreshed!"
          : "New FAQ created & 24h cache refreshed!"
      );
    } catch (err) {
      showToast(err.message, "error");
    } finally {
      setSaving(false);
    }
  };

  const handleToggleFlag = async (faq, patch, msg) => {
    try {
      const res = await fetch(`/api/admin/faqs/${faq.id}`, {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify(patch),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Update failed.");

      setFaqs((prev) => prev.map((f) => (f.id === faq.id ? data.faq : f)));
      await refreshOverview();
      showToast(msg);
    } catch (err) {
      showToast(err.message, "error");
    }
  };

  const handleDelete = async (faq) => {
    if (!window.confirm(`Delete FAQ "${faq.question}"?`)) return;
    try {
      const res = await fetch(`/api/admin/faqs/${faq.id}`, {
        method: "DELETE",
        credentials: "include",
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Delete failed.");

      setFaqs((prev) => prev.filter((f) => f.id !== faq.id));
      await refreshOverview();
      showToast("FAQ deleted.");
    } catch (err) {
      showToast(err.message, "error");
    }
  };

  const filteredFaqs = faqs.filter((faq) => {
    if (placementFilter === "home" && !faq.showOnHome) return false;
    if (placementFilter === "sell" && !faq.showOnSellPage) return false;
    if (placementFilter === "hidden" && faq.isActive) return false;

    const q = search.trim().toLowerCase();
    if (!q) return true;
    return (
      faq.question.toLowerCase().includes(q) ||
      faq.answer.toLowerCase().includes(q) ||
      faq.category.toLowerCase().includes(q)
    );
  });

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
        <div>
          <span className="text-[11px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A]">
            24-Hour Heavy RAM Cache • Instant Invalidation
          </span>
          <h1 className="text-[26px] font-extrabold text-[#111317] tracking-tight">
            Frequently Asked Questions
          </h1>
          <p className="text-[13px] text-[#64748B] mt-0.5">
            Manage questions for `/frequently-asked-questions`, and pin key
            questions to the Homepage or `/sell-your-car`.
          </p>
        </div>

        <button
          type="button"
          onClick={openCreateModal}
          className="inline-flex items-center gap-2 bg-[#9C2F2A] hover:bg-[#7F231F] text-white text-[13.5px] font-bold px-5 py-2.5 rounded-xl transition-colors cursor-pointer self-start sm:self-auto"
        >
          <Plus className="w-4 h-4" />
          <span>Add New FAQ</span>
        </button>
      </div>

      {/* Filters */}
      <div className="bg-white rounded-2xl border border-[#E5E4DF] p-4 flex flex-col sm:flex-row items-stretch sm:items-center justify-between gap-3">
        <div className="flex flex-wrap items-center gap-1.5">
          {[
            { id: "all", label: `All (${faqs.length})` },
            {
              id: "home",
              label: `Homepage (${faqs.filter((f) => f.showOnHome).length})`,
            },
            {
              id: "sell",
              label: `Sell Car Page (${
                faqs.filter((f) => f.showOnSellPage).length
              })`,
            },
            {
              id: "hidden",
              label: `Hidden (${faqs.filter((f) => !f.isActive).length})`,
            },
          ].map((tab) => (
            <button
              key={tab.id}
              type="button"
              onClick={() => setPlacementFilter(tab.id)}
              className={`px-3.5 py-1.5 rounded-lg text-[12.5px] font-bold transition-colors cursor-pointer ${
                placementFilter === tab.id
                  ? "bg-[#111317] text-white"
                  : "bg-[#F8F7F5] text-[#4B5563] hover:bg-[#ECEAE4]"
              }`}
            >
              {tab.label}
            </button>
          ))}
        </div>

        <div className="relative sm:w-72">
          <Search className="w-4 h-4 text-[#64748B] absolute left-3.5 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            placeholder="Search questions or categories..."
            className="w-full rounded-xl border border-[#DCDFE4] pl-9 pr-3.5 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
          />
        </div>
      </div>

      {error && (
        <div className="rounded-xl bg-[#FEF2F2] border border-[#FECACA] px-4 py-3 text-[13px] font-medium text-[#991B1B]">
          {error}
        </div>
      )}

      {loading ? (
        <div className="bg-white rounded-2xl border border-[#E5E4DF] py-14 text-center text-[13.5px] text-[#64748B]">
          Loading FAQs...
        </div>
      ) : filteredFaqs.length === 0 ? (
        <div className="bg-white rounded-2xl border border-[#E5E4DF] py-14 px-6 text-center">
          <HelpCircle className="w-9 h-9 text-[#94A3B8] mx-auto mb-2.5" />
          <p className="text-[14.5px] font-bold text-[#111317]">
            No FAQs match this filter
          </p>
        </div>
      ) : (
        <div className="space-y-3">
          {filteredFaqs.map((faq) => (
            <div
              key={faq.id}
              className={`bg-white rounded-2xl border p-5 space-y-3 transition-opacity ${
                faq.isActive
                  ? "border-[#E5E4DF]"
                  : "border-dashed border-[#CBD5E1] opacity-65"
              }`}
            >
              <div className="flex flex-col sm:flex-row sm:items-start justify-between gap-3">
                <div className="space-y-1.5">
                  <div className="flex flex-wrap items-center gap-2">
                    <span className="text-[11px] font-mono font-bold uppercase px-2.5 py-0.5 rounded-md bg-[#F8F7F5] border border-[#E5E4DF] text-[#9C2F2A]">
                      {faq.category}
                    </span>
                    <span className="text-[11px] font-mono text-[#94A3B8] tabular-nums">
                      Priority #{faq.sortOrder}
                    </span>
                  </div>

                  <h3 className="text-[15.5px] font-extrabold text-[#111317]">
                    {faq.question}
                  </h3>
                  <p className="text-[13.5px] text-[#4B5563] leading-relaxed">
                    {faq.answer}
                  </p>
                </div>

                <div className="flex items-center gap-1.5 shrink-0">
                  <button
                    type="button"
                    onClick={() => openEditModal(faq)}
                    className="p-2 rounded-lg border border-[#E5E4DF] text-[#111317] hover:bg-[#F8F7F5] cursor-pointer"
                    title="Edit FAQ"
                  >
                    <Pencil className="w-4 h-4" />
                  </button>
                  <button
                    type="button"
                    onClick={() => handleDelete(faq)}
                    className="p-2 rounded-lg border border-[#FECACA] text-[#DC2626] hover:bg-[#FEF2F2] cursor-pointer"
                    title="Delete FAQ"
                  >
                    <Trash2 className="w-4 h-4" />
                  </button>
                </div>
              </div>

              {/* Placement & Visibility Toggles */}
              <div className="pt-3 border-t border-[#F0EFEA] flex flex-wrap items-center gap-2">
                <button
                  type="button"
                  onClick={() =>
                    handleToggleFlag(
                      faq,
                      { isActive: !faq.isActive },
                      faq.isActive ? "Hidden FAQ from website" : "Activated FAQ"
                    )
                  }
                  className={`inline-flex items-center gap-1.5 text-[12px] font-bold px-3 py-1 rounded-lg border cursor-pointer ${
                    faq.isActive
                      ? "bg-emerald-50 border-emerald-200 text-emerald-800"
                      : "bg-slate-100 border-slate-300 text-slate-600"
                  }`}
                >
                  {faq.isActive ? (
                    <Eye className="w-3.5 h-3.5" />
                  ) : (
                    <EyeOff className="w-3.5 h-3.5" />
                  )}
                  <span>{faq.isActive ? "Active on FAQ Page" : "Hidden"}</span>
                </button>

                <button
                  type="button"
                  onClick={() =>
                    handleToggleFlag(
                      faq,
                      { showOnHome: !faq.showOnHome },
                      faq.showOnHome
                        ? "Unpinned from Homepage"
                        : "Pinned to Homepage FAQs"
                    )
                  }
                  className={`inline-flex items-center gap-1.5 text-[12px] font-bold px-3 py-1 rounded-lg border cursor-pointer ${
                    faq.showOnHome
                      ? "bg-[#FDF5F4] border-[#9C2F2A]/35 text-[#9C2F2A]"
                      : "bg-white border-[#E5E4DF] text-[#64748B] hover:text-[#111317]"
                  }`}
                >
                  <Home className="w-3.5 h-3.5" />
                  <span>
                    {faq.showOnHome ? "Pinned: Homepage" : "Pin to Homepage"}
                  </span>
                </button>

                <button
                  type="button"
                  onClick={() =>
                    handleToggleFlag(
                      faq,
                      { showOnSellPage: !faq.showOnSellPage },
                      faq.showOnSellPage
                        ? "Unpinned from Sell Your Car page"
                        : "Pinned to Sell Your Car page"
                    )
                  }
                  className={`inline-flex items-center gap-1.5 text-[12px] font-bold px-3 py-1 rounded-lg border cursor-pointer ${
                    faq.showOnSellPage
                      ? "bg-[#FDF5F4] border-[#9C2F2A]/35 text-[#9C2F2A]"
                      : "bg-white border-[#E5E4DF] text-[#64748B] hover:text-[#111317]"
                  }`}
                >
                  <Tag className="w-3.5 h-3.5" />
                  <span>
                    {faq.showOnSellPage
                      ? "Pinned: Sell Car Page"
                      : "Pin to Sell Car Page"}
                  </span>
                </button>
              </div>
            </div>
          ))}
        </div>
      )}

      {/* Create / Edit FAQ Modal */}
      {modalOpen && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4"
          role="dialog"
          aria-modal="true"
        >
          <div className="bg-white rounded-2xl border border-[#E5E4DF] max-w-xl w-full p-6 shadow-2xl relative">
            <button
              type="button"
              onClick={() => setModalOpen(false)}
              className="absolute top-4 right-4 p-1.5 rounded-lg text-[#64748B] hover:text-[#111317] cursor-pointer"
            >
              <X className="w-5 h-5" />
            </button>

            <h2 className="text-[18px] font-extrabold text-[#111317]">
              {formState.id ? "Edit FAQ" : "Add New FAQ"}
            </h2>

            <form onSubmit={handleSaveModal} className="mt-4 space-y-4">
              <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
                <div className="sm:col-span-2">
                  <label className="block text-[12px] font-bold text-[#111317] mb-1">
                    Category *
                  </label>
                  <input
                    list="wtcb-faq-categories"
                    required
                    value={formState.category}
                    onChange={(e) =>
                      setFormState((p) => ({ ...p, category: e.target.value }))
                    }
                    className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13.5px] focus:outline-none focus:border-[#111317]"
                  />
                  <datalist id="wtcb-faq-categories">
                    {CATEGORY_PRESETS.map((c) => (
                      <option key={c} value={c} />
                    ))}
                  </datalist>
                </div>

                <div>
                  <label className="block text-[12px] font-bold text-[#111317] mb-1">
                    Sort Order
                  </label>
                  <input
                    type="number"
                    value={formState.sortOrder}
                    onChange={(e) =>
                      setFormState((p) => ({
                        ...p,
                        sortOrder: Number(e.target.value) || 0,
                      }))
                    }
                    className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13.5px] tabular-nums focus:outline-none focus:border-[#111317]"
                  />
                </div>
              </div>

              <div>
                <label className="block text-[12px] font-bold text-[#111317] mb-1">
                  Question *
                </label>
                <input
                  type="text"
                  required
                  value={formState.question}
                  onChange={(e) =>
                    setFormState((p) => ({ ...p, question: e.target.value }))
                  }
                  placeholder="e.g. Do you buy cars still under UAE bank loan?"
                  className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
                />
              </div>

              <div>
                <label className="block text-[12px] font-bold text-[#111317] mb-1">
                  Answer *
                </label>
                <textarea
                  rows={4}
                  required
                  value={formState.answer}
                  onChange={(e) =>
                    setFormState((p) => ({ ...p, answer: e.target.value }))
                  }
                  placeholder="Write a clear, helpful answer..."
                  className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] leading-relaxed focus:outline-none focus:border-[#111317]"
                />
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-3 gap-2.5 pt-1">
                <label className="flex items-center gap-2 rounded-xl border border-[#DCDFE4] bg-[#F8F7F5] px-3 py-2 cursor-pointer text-[12.5px] font-bold">
                  <input
                    type="checkbox"
                    checked={formState.isActive}
                    onChange={(e) =>
                      setFormState((p) => ({
                        ...p,
                        isActive: e.target.checked,
                      }))
                    }
                    className="accent-[#9C2F2A]"
                  />
                  <span>Active (Live)</span>
                </label>

                <label className="flex items-center gap-2 rounded-xl border border-[#DCDFE4] bg-[#F8F7F5] px-3 py-2 cursor-pointer text-[12.5px] font-bold">
                  <input
                    type="checkbox"
                    checked={formState.showOnHome}
                    onChange={(e) =>
                      setFormState((p) => ({
                        ...p,
                        showOnHome: e.target.checked,
                      }))
                    }
                    className="accent-[#9C2F2A]"
                  />
                  <span>Show on Home</span>
                </label>

                <label className="flex items-center gap-2 rounded-xl border border-[#DCDFE4] bg-[#F8F7F5] px-3 py-2 cursor-pointer text-[12.5px] font-bold">
                  <input
                    type="checkbox"
                    checked={formState.showOnSellPage}
                    onChange={(e) =>
                      setFormState((p) => ({
                        ...p,
                        showOnSellPage: e.target.checked,
                      }))
                    }
                    className="accent-[#9C2F2A]"
                  />
                  <span>Sell Car Page</span>
                </label>
              </div>

              <div className="flex items-center justify-end gap-2.5 pt-2">
                <button
                  type="button"
                  onClick={() => setModalOpen(false)}
                  className="px-4 py-2 rounded-xl border border-[#DCDFE4] text-[13px] font-bold text-[#4B5563] cursor-pointer"
                >
                  Cancel
                </button>
                <button
                  type="submit"
                  disabled={saving}
                  className="px-5 py-2 rounded-xl bg-[#9C2F2A] hover:bg-[#7F231F] text-white text-[13px] font-bold cursor-pointer disabled:opacity-60"
                >
                  {saving ? "Saving..." : "Save FAQ"}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  );
}

