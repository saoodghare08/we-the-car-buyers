"use client";

import { useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { Eye, EyeOff, Lock, ArrowRight, ArrowLeft } from "lucide-react";
import { BrandLogo } from "@/components/Icons";

export default function AdminLoginPage() {
  const router = useRouter();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [showPassword, setShowPassword] = useState(false);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");

  const handleSubmit = async (e) => {
    e.preventDefault();
    setError("");
    setLoading(true);

    try {
      const res = await fetch("/api/auth/login", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify({ email, password }),
      });

      const data = await res.json().catch(() => ({}));
      if (!res.ok) {
        throw new Error(data.error || "Sign-in failed. Please try again.");
      }

      router.replace("/admin");
    } catch (err) {
      setError(err.message);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="min-h-screen bg-[#0B0D10] flex flex-col justify-center px-4 py-12 relative overflow-hidden">
      <div
        aria-hidden="true"
        className="pointer-events-none absolute inset-0 opacity-[0.04]"
        style={{
          backgroundImage:
            "linear-gradient(to right, #ffffff 1px, transparent 1px), linear-gradient(to bottom, #ffffff 1px, transparent 1px)",
          backgroundSize: "64px 64px",
        }}
      />

      <div className="relative z-10 max-w-md w-full mx-auto">
        <div className="flex flex-col items-center text-center mb-7">
          <BrandLogo className="w-20 h-20 mb-3" preload />
          <span className="text-[11px] font-mono font-semibold uppercase tracking-[0.16em] text-[#E04840]">
            Authorized Dealership Access
          </span>
          <h1 className="mt-1.5 text-[26px] font-extrabold text-white tracking-tight">
            We The Car Buyers Portal
          </h1>
          <p className="mt-1 text-[13.5px] text-white/65">
            Sign in to manage showroom cars, blogs, reviews, and seller leads.
          </p>
        </div>

        <div className="bg-white rounded-2xl border border-white/10 shadow-2xl p-6 sm:p-8">
          {error && (
            <div className="mb-5 rounded-xl bg-[#FEF2F2] border border-[#FECACA] px-4 py-3 text-[13px] font-medium text-[#991B1B] leading-relaxed">
              {error}
            </div>
          )}

          <form onSubmit={handleSubmit} className="space-y-4">
            <div>
              <label
                htmlFor="admin-email"
                className="block text-[12px] font-bold text-[#111317] mb-1.5"
              >
                Admin Email Address
              </label>
              <input
                id="admin-email"
                type="email"
                required
                autoComplete="email"
                placeholder="admin@wethecarbuyers.com"
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                className="w-full rounded-xl border border-[#DCDFE4] bg-white px-3.5 py-2.5 text-[14px] text-[#111317] placeholder:text-[#94A3B8] focus:outline-none focus:border-[#111317]"
              />
            </div>

            <div>
              <label
                htmlFor="admin-password"
                className="block text-[12px] font-bold text-[#111317] mb-1.5"
              >
                Password
              </label>
              <div className="relative">
                <input
                  id="admin-password"
                  type={showPassword ? "text" : "password"}
                  required
                  autoComplete="current-password"
                  placeholder="Enter your password"
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  className="w-full rounded-xl border border-[#DCDFE4] bg-white pl-3.5 pr-10 py-2.5 text-[14px] text-[#111317] placeholder:text-[#94A3B8] focus:outline-none focus:border-[#111317]"
                />
                <button
                  type="button"
                  onClick={() => setShowPassword((prev) => !prev)}
                  className="absolute inset-y-0 right-0 px-3 text-[#64748B] hover:text-[#111317] cursor-pointer"
                  aria-label={showPassword ? "Hide password" : "Show password"}
                >
                  {showPassword ? (
                    <EyeOff className="w-4 h-4" />
                  ) : (
                    <Eye className="w-4 h-4" />
                  )}
                </button>
              </div>
            </div>

            <button
              type="submit"
              disabled={loading}
              className="w-full mt-2 bg-[#9C2F2A] hover:bg-[#7F231F] text-white font-bold text-[14px] py-3 px-5 rounded-xl inline-flex items-center justify-center gap-2 transition-colors cursor-pointer disabled:opacity-60"
            >
              <Lock className="w-4 h-4" />
              <span>{loading ? "Signing In..." : "Sign In to Portal"}</span>
              {!loading && <ArrowRight className="w-4 h-4" />}
            </button>
          </form>
        </div>

        <div className="mt-6 text-center">
          <Link
            href="/"
            className="inline-flex items-center gap-1.5 text-[13px] text-white/65 hover:text-white transition-colors"
          >
            <ArrowLeft className="w-3.5 h-3.5" />
            <span>Back to WeTheCarBuyers.com</span>
          </Link>
        </div>
      </div>
    </div>
  );
}

