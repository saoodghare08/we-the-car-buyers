"use client";

import { useState, useEffect } from "react";
import { useParams } from "next/navigation";
import Link from "next/link";
import CarForm from "@/components/admin/CarForm";

export default function EditCarAdminPage() {
  const params = useParams();
  const carId = params?.id;

  const [car, setCar] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  useEffect(() => {
    if (!carId) return;
    let cancelled = false;

    (async () => {
      try {
        const res = await fetch(`/api/admin/cars/${carId}`, {
          credentials: "include",
        });
        const data = await res.json().catch(() => ({}));
        if (!res.ok) {
          throw new Error(data.error || "Vehicle not found.");
        }
        if (!cancelled) setCar(data.car);
      } catch (err) {
        if (!cancelled) setError(err.message);
      } finally {
        if (!cancelled) setLoading(false);
      }
    })();

    return () => {
      cancelled = true;
    };
  }, [carId]);

  if (loading) {
    return (
      <div className="bg-white rounded-2xl border border-[#E5E4DF] p-12 text-center text-[13.5px] text-[#64748B]">
        Loading vehicle details...
      </div>
    );
  }

  if (error || !car) {
    return (
      <div className="bg-white rounded-2xl border border-[#E5E4DF] p-8 text-center space-y-3">
        <p className="text-[15px] font-bold text-[#991B1B]">
          {error || "Vehicle not found"}
        </p>
        <Link
          href="/admin/cars"
          className="inline-block text-[13px] font-bold text-[#9C2F2A] hover:underline"
        >
          Return to Car Inventory
        </Link>
      </div>
    );
  }

  return <CarForm mode="edit" initialCar={car} />;
}
