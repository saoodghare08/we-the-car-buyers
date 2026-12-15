"use client";

import { useState, useEffect } from "react";
import Image from "next/image";
import Link from "next/link";
import {
  Plus,
  Search,
  Star,
  Pencil,
  Trash2,
  ExternalLink,
  Car,
} from "lucide-react";
import { useAdminContext } from "@/components/admin/AdminShell";

export default function AdminCarsListPage() {
  const { refreshOverview, showToast } = useAdminContext();
  const [cars, setCars] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const [search, setSearch] = useState("");
  const [statusFilter, setStatusFilter] = useState("all");

  useEffect(() => {
    let cancelled = false;

    (async () => {
      try {
        const params = new URLSearchParams();
        if (search.trim()) params.set("search", search.trim());
        if (statusFilter !== "all") params.set("status", statusFilter);

        const res = await fetch(`/api/admin/cars?${params.toString()}`, {
          credentials: "include",
        });
        const data = await res.json().catch(() => ({}));
        if (!res.ok) {
          throw new Error(data.error || "Unable to load car inventory.");
        }
        if (!cancelled) {
          setCars(data.cars || []);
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
  }, [search, statusFilter]);

  const handleQuickPatch = async (carId, patch, toastText) => {
    try {
      const res = await fetch(`/api/admin/cars/${carId}/status`, {
        method: "PATCH",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify(patch),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Update failed.");

      setCars((prev) =>
        prev.map((c) => (c.dbId === carId ? data.car : c))
      );
      await refreshOverview();
      showToast(toastText);
    } catch (err) {
      showToast(err.message, "error");
    }
  };

  const handleDelete = async (car) => {
    const confirmed = window.confirm(
      `Permanently delete "${car.title}" (${car.year})?`
    );
    if (!confirmed) return;

    try {
      const res = await fetch(`/api/admin/cars/${car.dbId}`, {
        method: "DELETE",
        credentials: "include",
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Delete failed.");

      setCars((prev) => prev.filter((c) => c.dbId !== car.dbId));
      await refreshOverview();
      showToast(`Deleted "${car.title}".`);
    } catch (err) {
      showToast(err.message, "error");
    }
  };

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
        <div>
          <span className="text-[11px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A]">
            Showroom Catalogue
          </span>
          <h1 className="text-[26px] font-extrabold text-[#111317] tracking-tight">
            Car Inventory
          </h1>
          <p className="text-[13px] text-[#64748B] mt-0.5">
            Manage available, reserved, and sold vehicles. Sold vehicles are
            automatically hidden from the public website.
          </p>
        </div>

        <Link
          href="/admin/cars/new"
          className="inline-flex items-center gap-2 bg-[#9C2F2A] hover:bg-[#7F231F] text-white text-[13.5px] font-bold px-5 py-2.5 rounded-xl transition-colors self-start sm:self-auto"
        >
          <Plus className="w-4 h-4" />
          <span>Add New Vehicle</span>
        </Link>
      </div>

      {/* Filters Bar */}
      <div className="bg-white rounded-2xl border border-[#E5E4DF] p-4 flex flex-col sm:flex-row items-stretch sm:items-center justify-between gap-3">
        <div className="flex flex-wrap items-center gap-1.5">
          {[
            { id: "all", label: "All Vehicles" },
            { id: "available", label: "Available" },
            { id: "reserved", label: "Reserved" },
            { id: "sold", label: "Sold (Hidden)" },
          ].map((tab) => (
            <button
              key={tab.id}
              type="button"
              onClick={() => setStatusFilter(tab.id)}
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

        <div className="relative sm:w-72">
          <Search className="w-4 h-4 text-[#64748B] absolute left-3.5 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            placeholder="Search make, model, title..."
            className="w-full rounded-xl border border-[#DCDFE4] pl-9 pr-3.5 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
          />
        </div>
      </div>

      {error && (
        <div className="rounded-xl bg-[#FEF2F2] border border-[#FECACA] px-4 py-3 text-[13px] font-medium text-[#991B1B]">
          {error}
        </div>
      )}

      {/* Vehicles Table */}
      <div className="bg-white rounded-2xl border border-[#E5E4DF] overflow-hidden">
        {loading ? (
          <div className="py-14 text-center text-[13.5px] text-[#64748B]">
            Loading showroom vehicles...
          </div>
        ) : cars.length === 0 ? (
          <div className="py-14 px-6 text-center">
            <Car className="w-9 h-9 text-[#94A3B8] mx-auto mb-2.5" />
            <p className="text-[14.5px] font-bold text-[#111317]">
              No matching vehicles found
            </p>
            <p className="text-[13px] text-[#64748B] mt-1">
              Click &ldquo;Add New Vehicle&rdquo; above to publish a showroom
              listing.
            </p>
          </div>
        ) : (
          <div className="overflow-x-auto">
            <table className="w-full text-left border-collapse">
              <thead>
                <tr className="bg-[#F8F7F5] border-b border-[#E5E4DF] text-[11px] font-mono uppercase tracking-wider text-[#526071]">
                  <th className="py-3 px-5">Vehicle</th>
                  <th className="py-3 px-4">Price & Odometer</th>
                  <th className="py-3 px-4">Status</th>
                  <th className="py-3 px-4 text-center">Home Featured</th>
                  <th className="py-3 px-5 text-right">Actions</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-[#EFECE6] text-[13.5px]">
                {cars.map((car) => (
                  <tr key={car.dbId} className="hover:bg-[#FAF9F7]">
                    <td className="py-3.5 px-5">
                      <div className="flex items-center gap-3.5">
                        <div className="relative w-16 h-12 rounded-lg overflow-hidden bg-[#0B0D10] shrink-0 border border-[#E5E4DF]">
                          <Image
                            src={car.image}
                            alt={car.title}
                            fill
                            className="object-cover"
                          />
                        </div>
                        <div className="min-w-0">
                          <div className="font-extrabold text-[#111317] truncate">
                            {car.year} {car.title}
                          </div>
                          <div className="text-[12px] text-[#64748B] truncate">
                            {car.spec} {car.trim ? `• ${car.trim}` : ""}
                          </div>
                        </div>
                      </div>
                    </td>

                    <td className="py-3.5 px-4 tabular-nums">
                      <div className="font-extrabold text-[#111317]">
                        {car.formattedPrice}
                      </div>
                      <div className="text-[12px] text-[#64748B]">
                        {car.mileage}
                      </div>
                    </td>

                    <td className="py-3.5 px-4">
                      <select
                        value={car.status}
                        onChange={(e) =>
                          handleQuickPatch(
                            car.dbId,
                            { status: e.target.value },
                            `Marked "${car.title}" as ${e.target.value}`
                          )
                        }
                        className={`rounded-lg border px-2.5 py-1.5 text-[12px] font-bold cursor-pointer focus:outline-none ${
                          car.status === "available"
                            ? "bg-emerald-50 border-emerald-200 text-emerald-800"
                            : car.status === "reserved"
                            ? "bg-amber-50 border-amber-200 text-amber-800"
                            : "bg-slate-100 border-slate-300 text-slate-700"
                        }`}
                      >
                        <option value="available">Available</option>
                        <option value="reserved">Reserved</option>
                        <option value="sold">Sold (Hidden)</option>
                      </select>
                    </td>

                    <td className="py-3.5 px-4 text-center">
                      <button
                        type="button"
                        onClick={() =>
                          handleQuickPatch(
                            car.dbId,
                            { featuredOnHome: !car.featuredOnHome },
                            car.featuredOnHome
                              ? "Removed from Homepage featured"
                              : "Pinned to Homepage featured"
                          )
                        }
                        className={`p-2 rounded-lg border transition-colors cursor-pointer ${
                          car.featuredOnHome
                            ? "bg-[#FDF5F4] border-[#9C2F2A]/30 text-[#9C2F2A]"
                            : "bg-white border-[#E5E4DF] text-[#94A3B8] hover:text-[#111317]"
                        }`}
                        title="Toggle Featured on Homepage"
                      >
                        <Star
                          className={`w-4 h-4 ${
                            car.featuredOnHome ? "fill-[#9C2F2A]" : ""
                          }`}
                        />
                      </button>
                    </td>

                    <td className="py-3.5 px-5 text-right">
                      <div className="inline-flex items-center gap-1.5">
                        {car.status !== "sold" && (
                          <Link
                            href={`/motors/${car.slug}`}
                            target="_blank"
                            rel="noopener noreferrer"
                            className="p-2 rounded-lg border border-[#E5E4DF] text-[#4B5563] hover:text-[#111317] hover:bg-[#F8F7F5]"
                            title="View live showroom page"
                          >
                            <ExternalLink className="w-4 h-4" />
                          </Link>
                        )}
                        <Link
                          href={`/admin/cars/${car.dbId}`}
                          className="p-2 rounded-lg border border-[#E5E4DF] text-[#111317] hover:bg-[#F8F7F5]"
                          title="Edit vehicle"
                        >
                          <Pencil className="w-4 h-4" />
                        </Link>
                        <button
                          type="button"
                          onClick={() => handleDelete(car)}
                          className="p-2 rounded-lg border border-[#FECACA] text-[#DC2626] hover:bg-[#FEF2F2] cursor-pointer"
                          title="Delete vehicle"
                        >
                          <Trash2 className="w-4 h-4" />
                        </button>
                      </div>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </div>
    </div>
  );
}
