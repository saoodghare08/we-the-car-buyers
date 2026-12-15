"use client";

import { useState, useEffect } from "react";
import {
  Plus,
  Trash2,
  Save,
  X,
  Eye,
  EyeOff,
  SlidersHorizontal,
} from "lucide-react";
import { useAdminContext } from "@/components/admin/AdminShell";

export default function AdminValuationOptionsPage() {
  const { refreshOverview, showToast } = useAdminContext();
  const [makes, setMakes] = useState([]);
  const [selectedMakeId, setSelectedMakeId] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  // New Make quick-add
  const [newMakeName, setNewMakeName] = useState("");
  const [addingMake, setAddingMake] = useState(false);

  // Selected Make editor state
  const [editMakeName, setEditMakeName] = useState("");
  const [editSortOrder, setEditSortOrder] = useState(0);
  const [editIsActive, setEditIsActive] = useState(true);
  const [editModels, setEditModels] = useState([]);
  const [newModelInput, setNewModelInput] = useState("");
  const [savingMake, setSavingMake] = useState(false);

  // Global Valuation Year Range & Emirates
  const [yearStart, setYearStart] = useState(2014);
  const [yearEnd, setYearEnd] = useState(2026);
  const [emirates, setEmirates] = useState([]);
  const [newEmirateInput, setNewEmirateInput] = useState("");
  const [savingConfig, setSavingConfig] = useState(false);

  const selectMakeIntoEditor = (makeObj) => {
    if (!makeObj) {
      setSelectedMakeId(null);
      return;
    }
    setSelectedMakeId(makeObj.id);
    setEditMakeName(makeObj.makeName);
    setEditSortOrder(makeObj.sortOrder || 0);
    setEditIsActive(Boolean(makeObj.isActive));
    setEditModels(Array.isArray(makeObj.models) ? [...makeObj.models] : []);
    setNewModelInput("");
  };

  useEffect(() => {
    let cancelled = false;
    (async () => {
      try {
        const [makesRes, settingsRes] = await Promise.all([
          fetch("/api/admin/valuation-makes", { credentials: "include" }),
          fetch("/api/admin/settings", { credentials: "include" }),
        ]);

        const makesData = await makesRes.json().catch(() => ({}));
        const settingsData = await settingsRes.json().catch(() => ({}));

        if (!makesRes.ok) {
          throw new Error(makesData.error || "Unable to load valuation makes.");
        }

        if (!cancelled) {
          const list = makesData.makes || [];
          setMakes(list);
          if (list[0]) {
            selectMakeIntoEditor(list[0]);
          }

          if (settingsData.valuationConfig) {
            setYearStart(settingsData.valuationConfig.yearStart || 2014);
            setYearEnd(settingsData.valuationConfig.yearEnd || 2026);
            setEmirates(settingsData.valuationConfig.emirates || []);
          }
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

  const handleCreateMake = async (e) => {
    e.preventDefault();
    const clean = newMakeName.trim();
    if (!clean) return;

    setAddingMake(true);
    try {
      const res = await fetch("/api/admin/valuation-makes", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify({
          makeName: clean,
          models: [],
          isActive: true,
          sortOrder: makes.length + 1,
        }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Could not add car make.");

      const nextList = [...makes, data.make];
      setMakes(nextList);
      setNewMakeName("");
      selectMakeIntoEditor(data.make);
      await refreshOverview();
      showToast(`Added "${data.make.makeName}" — now add its models.`);
    } catch (err) {
      showToast(err.message, "error");
    } finally {
      setAddingMake(false);
    }
  };

  const handleAddModelChip = () => {
    const trimmed = newModelInput.trim();
    if (!trimmed) return;
    if (
      editModels.some((m) => m.toLowerCase() === trimmed.toLowerCase())
    ) {
      setNewModelInput("");
      return;
    }
    setEditModels((prev) => [...prev, trimmed]);
    setNewModelInput("");
  };

  const handleSaveSelectedMake = async (e) => {
    e.preventDefault();
    if (!selectedMakeId) return;

    setSavingMake(true);
    try {
      const res = await fetch(`/api/admin/valuation-makes/${selectedMakeId}`, {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify({
          makeName: editMakeName.trim(),
          models: editModels,
          isActive: editIsActive,
          sortOrder: Number(editSortOrder) || 0,
        }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Failed to save make.");

      setMakes((prev) =>
        prev.map((m) => (m.id === selectedMakeId ? data.make : m))
      );
      await refreshOverview();
      showToast(
        `Saved "${data.make.makeName}" (${data.make.models.length} models) & refreshed 24h cache!`
      );
    } catch (err) {
      showToast(err.message, "error");
    } finally {
      setSavingMake(false);
    }
  };

  const handleDeleteSelectedMake = async () => {
    if (!selectedMakeId) return;
    const current = makes.find((m) => m.id === selectedMakeId);
    if (
      !window.confirm(
        `Delete "${current?.makeName}" and all its dropdown models?`
      )
    ) {
      return;
    }

    try {
      const res = await fetch(`/api/admin/valuation-makes/${selectedMakeId}`, {
        method: "DELETE",
        credentials: "include",
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Delete failed.");

      const remaining = makes.filter((m) => m.id !== selectedMakeId);
      setMakes(remaining);
      selectMakeIntoEditor(remaining[0] || null);
      await refreshOverview();
      showToast(`Deleted "${current?.makeName}".`);
    } catch (err) {
      showToast(err.message, "error");
    }
  };

  const handleSaveGlobalValuationConfig = async (e) => {
    e.preventDefault();
    setSavingConfig(true);
    try {
      const res = await fetch("/api/admin/settings/valuation", {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify({
          yearStart: Number(yearStart),
          yearEnd: Number(yearEnd),
          emirates,
        }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Failed to update settings.");

      setYearStart(data.valuationConfig.yearStart);
      setYearEnd(data.valuationConfig.yearEnd);
      setEmirates(data.valuationConfig.emirates);
      showToast("Valuation Years & Emirates updated (24h cache refreshed)!");
    } catch (err) {
      showToast(err.message, "error");
    } finally {
      setSavingConfig(false);
    }
  };

  return (
    <div className="space-y-7 pb-12">
      <div>
        <span className="text-[11px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A]">
          24-Hour Heavy RAM Cache • Valuation Bar Controls
        </span>
        <h1 className="text-[26px] font-extrabold text-[#111317] tracking-tight">
          Valuation Dropdown Options
        </h1>
        <p className="text-[13px] text-[#64748B] mt-0.5">
          Customize Car Makes, Models, Model Years, and UAE Emirates shown in
          the Valuation Bar and Admin Car Form.
        </p>
      </div>

      {error && (
        <div className="rounded-xl bg-[#FEF2F2] border border-[#FECACA] px-4 py-3 text-[13px] font-medium text-[#991B1B]">
          {error}
        </div>
      )}

      {loading ? (
        <div className="bg-white rounded-2xl border border-[#E5E4DF] py-14 text-center text-[13.5px] text-[#64748B]">
          Loading valuation catalog...
        </div>
      ) : (
        <>
          {/* Section 1: Makes & Models Split Manager */}
          <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
            {/* Left 4 Cols: Makes List + Add Make */}
            <div className="lg:col-span-4 bg-white rounded-2xl border border-[#E5E4DF] p-4 space-y-4">
              <form onSubmit={handleCreateMake} className="flex gap-2">
                <input
                  type="text"
                  value={newMakeName}
                  onChange={(e) => setNewMakeName(e.target.value)}
                  placeholder="New make (e.g. Changan)"
                  className="flex-1 rounded-xl border border-[#DCDFE4] px-3 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
                />
                <button
                  type="submit"
                  disabled={addingMake}
                  className="inline-flex items-center gap-1 bg-[#111317] hover:bg-[#9C2F2A] text-white text-[12.5px] font-bold px-3.5 py-2 rounded-xl transition-colors cursor-pointer shrink-0"
                >
                  <Plus className="w-3.5 h-3.5" />
                  <span>Add</span>
                </button>
              </form>

              <div className="max-h-120 overflow-y-auto space-y-1 pr-1">
                {makes.map((m) => {
                  const selected = m.id === selectedMakeId;
                  return (
                    <button
                      key={m.id}
                      type="button"
                      onClick={() => selectMakeIntoEditor(m)}
                      className={`w-full flex items-center justify-between px-3.5 py-2.5 rounded-xl text-left text-[13.5px] font-semibold transition-colors cursor-pointer ${
                        selected
                          ? "bg-[#9C2F2A] text-white"
                          : "hover:bg-[#F8F7F5] text-[#111317]"
                      }`}
                    >
                      <span className="flex items-center gap-2 truncate">
                        {!m.isActive && (
                          <EyeOff className="w-3.5 h-3.5 opacity-65 shrink-0" />
                        )}
                        <span className="truncate">{m.makeName}</span>
                      </span>
                      <span
                        className={`text-[11px] font-mono px-2 py-0.5 rounded-full tabular-nums ${
                          selected
                            ? "bg-white/20 text-white"
                            : "bg-[#F2F1EE] text-[#526071]"
                        }`}
                      >
                        {m.models.length}
                      </span>
                    </button>
                  );
                })}
              </div>
            </div>

            {/* Right 8 Cols: Selected Make & Models Chip Editor */}
            <div className="lg:col-span-8 bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6">
              {!selectedMakeId ? (
                <div className="py-12 text-center text-[#64748B] text-[13.5px]">
                  <SlidersHorizontal className="w-8 h-8 mx-auto mb-2 text-[#94A3B8]" />
                  Select a Car Make on the left or add a new one.
                </div>
              ) : (
                <form onSubmit={handleSaveSelectedMake} className="space-y-5">
                  <div className="flex flex-wrap items-center justify-between gap-3 pb-4 border-b border-[#EFECE6]">
                    <div>
                      <span className="text-[11px] font-mono uppercase tracking-wider text-[#9C2F2A] font-bold">
                        Editing Make &amp; Models
                      </span>
                      <h2 className="text-[20px] font-extrabold text-[#111317]">
                        {editMakeName}
                      </h2>
                    </div>

                    <div className="flex items-center gap-2">
                      <button
                        type="button"
                        onClick={handleDeleteSelectedMake}
                        className="inline-flex items-center gap-1.5 px-3 py-2 rounded-xl border border-[#FECACA] text-[#DC2626] hover:bg-[#FEF2F2] text-[12.5px] font-bold cursor-pointer"
                      >
                        <Trash2 className="w-3.5 h-3.5" />
                        <span>Delete Make</span>
                      </button>

                      <button
                        type="submit"
                        disabled={savingMake}
                        className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl bg-[#9C2F2A] hover:bg-[#7F231F] text-white text-[13px] font-bold cursor-pointer disabled:opacity-60"
                      >
                        <Save className="w-4 h-4" />
                        <span>{savingMake ? "Saving..." : "Save Make"}</span>
                      </button>
                    </div>
                  </div>

                  <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
                    <div>
                      <label className="block text-[12px] font-bold text-[#111317] mb-1">
                        Make Name *
                      </label>
                      <input
                        type="text"
                        required
                        value={editMakeName}
                        onChange={(e) => setEditMakeName(e.target.value)}
                        className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13.5px] font-semibold focus:outline-none focus:border-[#111317]"
                      />
                    </div>

                    <div>
                      <label className="block text-[12px] font-bold text-[#111317] mb-1">
                        Dropdown Order
                      </label>
                      <input
                        type="number"
                        value={editSortOrder}
                        onChange={(e) => setEditSortOrder(e.target.value)}
                        className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13.5px] tabular-nums focus:outline-none focus:border-[#111317]"
                      />
                    </div>

                    <div className="flex items-end">
                      <button
                        type="button"
                        onClick={() => setEditIsActive((v) => !v)}
                        className={`w-full flex items-center justify-center gap-2 rounded-xl border px-3.5 py-2 text-[13px] font-bold cursor-pointer ${
                          editIsActive
                            ? "bg-emerald-50 border-emerald-200 text-emerald-800"
                            : "bg-slate-100 border-slate-300 text-slate-600"
                        }`}
                      >
                        {editIsActive ? (
                          <Eye className="w-4 h-4" />
                        ) : (
                          <EyeOff className="w-4 h-4" />
                        )}
                        <span>
                          {editIsActive
                            ? "Visible in Dropdown"
                            : "Hidden from Dropdown"}
                        </span>
                      </button>
                    </div>
                  </div>

                  {/* Models Chip Builder */}
                  <div className="space-y-3 pt-1">
                    <label className="block text-[12.5px] font-bold text-[#111317]">
                      Models Under {editMakeName} ({editModels.length})
                    </label>

                    <div className="flex gap-2">
                      <input
                        type="text"
                        value={newModelInput}
                        onChange={(e) => setNewModelInput(e.target.value)}
                        onKeyDown={(e) => {
                          if (e.key === "Enter") {
                            e.preventDefault();
                            handleAddModelChip();
                          }
                        }}
                        placeholder={`Add model for ${editMakeName} (e.g. Land Cruiser 300) and press Enter`}
                        className="flex-1 rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13.5px] focus:outline-none focus:border-[#111317]"
                      />
                      <button
                        type="button"
                        onClick={handleAddModelChip}
                        className="inline-flex items-center gap-1.5 bg-[#111317] hover:bg-[#9C2F2A] text-white text-[12.5px] font-bold px-4 py-2 rounded-xl cursor-pointer shrink-0"
                      >
                        <Plus className="w-3.5 h-3.5" />
                        <span>Add Model</span>
                      </button>
                    </div>

                    <div className="flex flex-wrap gap-2 p-4 rounded-xl bg-[#F8F7F5] border border-[#E5E4DF] min-h-24">
                      {editModels.length === 0 ? (
                        <span className="text-[13px] text-[#94A3B8]">
                          No models added yet. Add models above, then click Save
                          Make.
                        </span>
                      ) : (
                        editModels.map((mod, idx) => (
                          <span
                            key={`${mod}-${idx}`}
                            className="inline-flex items-center gap-1.5 bg-white border border-[#DCDFE4] rounded-lg px-3 py-1.5 text-[13px] font-semibold text-[#111317]"
                          >
                            <span>{mod}</span>
                            <button
                              type="button"
                              onClick={() =>
                                setEditModels((prev) =>
                                  prev.filter((_, i) => i !== idx)
                                )
                              }
                              className="text-[#94A3B8] hover:text-[#DC2626] cursor-pointer"
                              aria-label={`Remove ${mod}`}
                            >
                              <X className="w-3.5 h-3.5" />
                            </button>
                          </span>
                        ))
                      )}
                    </div>
                  </div>
                </form>
              )}
            </div>
          </div>

          {/* Section 2: Global Year Range & UAE Emirates */}
          <form
            onSubmit={handleSaveGlobalValuationConfig}
            className="bg-white rounded-2xl border border-[#E5E4DF] p-5 sm:p-6 space-y-5"
          >
            <div className="flex flex-wrap items-center justify-between gap-3 pb-3 border-b border-[#EFECE6]">
              <div>
                <h2 className="text-[17px] font-extrabold text-[#111317]">
                  Model Year Range &amp; UAE Emirates List
                </h2>
                <p className="text-[12.5px] text-[#64748B]">
                  Controls the Year and Emirate dropdowns inside the Valuation
                  Bar.
                </p>
              </div>
              <button
                type="submit"
                disabled={savingConfig}
                className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl bg-[#9C2F2A] hover:bg-[#7F231F] text-white text-[13px] font-bold cursor-pointer disabled:opacity-60"
              >
                <Save className="w-4 h-4" />
                <span>
                  {savingConfig ? "Saving..." : "Save Years & Emirates"}
                </span>
              </button>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
              <div>
                <label className="block text-[12px] font-bold text-[#111317] mb-1">
                  Earliest Model Year
                </label>
                <input
                  type="number"
                  min="1980"
                  max="2035"
                  value={yearStart}
                  onChange={(e) => setYearStart(e.target.value)}
                  className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13.5px] tabular-nums focus:outline-none focus:border-[#111317]"
                />
              </div>

              <div>
                <label className="block text-[12px] font-bold text-[#111317] mb-1">
                  Latest Model Year
                </label>
                <input
                  type="number"
                  min="1980"
                  max="2035"
                  value={yearEnd}
                  onChange={(e) => setYearEnd(e.target.value)}
                  className="w-full rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13.5px] tabular-nums focus:outline-none focus:border-[#111317]"
                />
              </div>
            </div>

            <div className="space-y-2.5">
              <label className="block text-[12.5px] font-bold text-[#111317]">
                UAE Emirates ({emirates.length})
              </label>

              <div className="flex gap-2 max-w-md">
                <input
                  type="text"
                  value={newEmirateInput}
                  onChange={(e) => setNewEmirateInput(e.target.value)}
                  onKeyDown={(e) => {
                    if (e.key === "Enter") {
                      e.preventDefault();
                      const val = newEmirateInput.trim();
                      if (val && !emirates.includes(val)) {
                        setEmirates((prev) => [...prev, val]);
                        setNewEmirateInput("");
                      }
                    }
                  }}
                  placeholder="Add emirate / region..."
                  className="flex-1 rounded-xl border border-[#DCDFE4] px-3.5 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
                />
                <button
                  type="button"
                  onClick={() => {
                    const val = newEmirateInput.trim();
                    if (val && !emirates.includes(val)) {
                      setEmirates((prev) => [...prev, val]);
                      setNewEmirateInput("");
                    }
                  }}
                  className="px-3.5 py-2 rounded-xl bg-[#111317] text-white text-[12.5px] font-bold cursor-pointer"
                >
                  Add
                </button>
              </div>

              <div className="flex flex-wrap gap-2 pt-1">
                {emirates.map((em, idx) => (
                  <span
                    key={`${em}-${idx}`}
                    className="inline-flex items-center gap-1.5 bg-[#F8F7F5] border border-[#DCDFE4] rounded-lg px-3 py-1.5 text-[13px] font-semibold text-[#111317]"
                  >
                    <span>{em}</span>
                    <button
                      type="button"
                      onClick={() =>
                        setEmirates((prev) => prev.filter((_, i) => i !== idx))
                      }
                      className="text-[#94A3B8] hover:text-[#DC2626] cursor-pointer"
                    >
                      <X className="w-3.5 h-3.5" />
                    </button>
                  </span>
                ))}
              </div>
            </div>
          </form>
        </>
      )}
    </div>
  );
}

