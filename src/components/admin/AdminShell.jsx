"use client";

import {
  createContext,
  useContext,
  useState,
  useEffect,
  useCallback,
} from "react";
import Link from "next/link";
import { usePathname, useRouter } from "next/navigation";
import {
  LayoutDashboard,
  Car,
  FileText,
  MessageSquareQuote,
  Inbox,
  HelpCircle,
  SlidersHorizontal,
  Settings,
  RefreshCw,
  ExternalLink,
  LogOut,
  KeyRound,
  Menu,
  X,
  CheckCircle2,
  AlertTriangle,
} from "lucide-react";
import { BrandLogo } from "@/components/Icons";

const AdminContext = createContext({
  admin: null,
  overview: null,
  refreshOverview: async () => {},
});

export function useAdminContext() {
  return useContext(AdminContext);
}

export default function AdminShell({ children }) {
  const pathname = usePathname() || "/admin";
  const router = useRouter();
  const isLoginPage = pathname === "/admin/login";

  const [admin, setAdmin] = useState(null);
  const [authVerified, setAuthVerified] = useState(false);
  const [overview, setOverview] = useState(null);
  const [sidebarOpen, setSidebarOpen] = useState(false);

  const [cacheClearing, setCacheClearing] = useState(false);
  const [toast, setToast] = useState(null);

  const [passwordModalOpen, setPasswordModalOpen] = useState(false);
  const [currentPassword, setCurrentPassword] = useState("");
  const [newPassword, setNewPassword] = useState("");
  const [passwordSaving, setPasswordSaving] = useState(false);
  const [passwordError, setPasswordError] = useState("");

  const showToast = useCallback((message, tone = "success") => {
    setToast({ message, tone });
    setTimeout(() => {
      setToast((prev) => (prev?.message === message ? null : prev));
    }, 3500);
  }, []);

  const refreshOverview = useCallback(async () => {
    try {
      const res = await fetch("/api/admin/overview", {
        credentials: "include",
      });
      if (res.ok) {
        const data = await res.json();
        setOverview(data);
      }
    } catch {
      // Ignore transient network hiccups
    }
  }, []);

  useEffect(() => {
    if (isLoginPage) {
      return undefined;
    }

    let cancelled = false;

    (async () => {
      try {
        const res = await fetch("/api/auth/me", { credentials: "include" });
        if (!res.ok) {
          if (!cancelled) {
            router.replace("/admin/login");
          }
          return;
        }
        const data = await res.json();
        if (!cancelled) {
          setAdmin(data.admin);
          setAuthVerified(true);
          refreshOverview();
        }
      } catch {
        if (!cancelled) {
          router.replace("/admin/login");
        }
      }
    })();

    return () => {
      cancelled = true;
    };
  }, [isLoginPage, router, refreshOverview]);

  const handleClearCache = async () => {
    setCacheClearing(true);
    try {
      const res = await fetch("/api/admin/cache/clear", {
        method: "POST",
        credentials: "include",
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) {
        throw new Error(data.error || "Could not clear cache.");
      }
      if (typeof window !== "undefined") {
        window.sessionStorage.removeItem("wtcb_site_config_v1");
      }
      await refreshOverview();
      showToast(
        `Live cache refreshed (${data.clearedEntries ?? 0} entries cleared)`
      );
    } catch (err) {
      showToast(err.message || "Failed to refresh cache", "error");
    } finally {
      setCacheClearing(false);
    }
  };

  const handleLogout = async () => {
    await fetch("/api/auth/logout", {
      method: "POST",
      credentials: "include",
    }).catch(() => {});
    setAdmin(null);
    router.replace("/admin/login");
  };

  const handlePasswordSubmit = async (e) => {
    e.preventDefault();
    setPasswordError("");
    if (newPassword.length < 8) {
      setPasswordError("New password must be at least 8 characters.");
      return;
    }
    setPasswordSaving(true);
    try {
      const res = await fetch("/api/auth/password", {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify({ currentPassword, newPassword }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) {
        throw new Error(data.error || "Failed to update password.");
      }
      setPasswordModalOpen(false);
      setCurrentPassword("");
      setNewPassword("");
      showToast("Admin password updated successfully.");
    } catch (err) {
      setPasswordError(err.message);
    } finally {
      setPasswordSaving(false);
    }
  };

  if (isLoginPage) {
    return children;
  }

  if (!authVerified) {
    return (
      <div className="min-h-screen bg-[#0B0D10] flex flex-col items-center justify-center text-white px-4">
        <BrandLogo className="w-16 h-16 mb-4 animate-pulse" />
        <p className="text-[13.5px] font-medium text-white/75 tracking-wide">
          Verifying Dealership Portal session...
        </p>
      </div>
    );
  }

  const navItems = [
    {
      label: "Dashboard",
      href: "/admin",
      icon: LayoutDashboard,
      exact: true,
    },
    {
      label: "Car Inventory",
      href: "/admin/cars",
      icon: Car,
      badge: overview?.availableCars,
      badgeTone: "neutral",
    },
    {
      label: "Blogs & Guides",
      href: "/admin/blogs",
      icon: FileText,
      badge: overview?.publishedBlogs,
      badgeTone: "neutral",
    },
    {
      label: "Customer Reviews",
      href: "/admin/reviews",
      icon: MessageSquareQuote,
      badge: overview?.pendingReviews > 0 ? overview.pendingReviews : null,
      badgeTone: "alert",
    },
    {
      label: "Seller Leads",
      href: "/admin/leads",
      icon: Inbox,
      badge: overview?.newLeads > 0 ? overview.newLeads : null,
      badgeTone: "alert",
    },
    {
      label: "FAQs",
      href: "/admin/faqs",
      icon: HelpCircle,
      badge: overview?.activeFaqs ?? null,
      badgeTone: "neutral",
    },
    {
      label: "Valuation Options",
      href: "/admin/valuation-options",
      icon: SlidersHorizontal,
      badge: overview?.activeMakes ?? null,
      badgeTone: "neutral",
    },
    {
      label: "Business Info",
      href: "/admin/settings",
      icon: Settings,
    },
  ];

  const isActive = (item) => {
    if (item.exact) return pathname === item.href;
    return pathname === item.href || pathname.startsWith(`${item.href}/`);
  };

  return (
    <AdminContext.Provider value={{ admin, overview, refreshOverview, showToast }}>
      <div className="min-h-screen bg-[#F4F3F0] flex text-[#111317]">
        {/* Mobile Backdrop */}
        {sidebarOpen && (
          <div
            className="fixed inset-0 z-40 bg-black/60 lg:hidden"
            onClick={() => setSidebarOpen(false)}
          />
        )}

        {/* Left Carbon Sidebar */}
        <aside
          className={`fixed inset-y-0 left-0 z-50 w-66 bg-[#0B0D10] text-white flex flex-col border-r border-white/10 transition-transform duration-200 lg:static lg:translate-x-0 ${
            sidebarOpen ? "translate-x-0" : "-translate-x-full"
          }`}
        >
          {/* Brand Header */}
          <div className="h-20 px-5 flex items-center justify-between border-b border-white/10 shrink-0">
            <Link
              href="/admin"
              onClick={() => setSidebarOpen(false)}
              className="flex items-center gap-3"
            >
              <BrandLogo className="w-12 h-12 shrink-0" />
              <div>
                <div className="text-[13.5px] font-bold tracking-tight text-white leading-tight">
                  We The Car Buyers
                </div>
                <div className="text-[10.5px] font-mono uppercase tracking-[0.14em] text-[#E04840] mt-0.5">
                  Admin Portal
                </div>
              </div>
            </Link>
            <button
              type="button"
              onClick={() => setSidebarOpen(false)}
              className="lg:hidden p-1.5 rounded-lg text-white/70 hover:text-white hover:bg-white/10 cursor-pointer"
              aria-label="Close menu"
            >
              <X className="w-5 h-5" />
            </button>
          </div>

          {/* Primary Navigation */}
          <nav className="flex-1 px-3 py-5 space-y-1 overflow-y-auto">
            {navItems.map((item) => {
              const Icon = item.icon;
              const active = isActive(item);
              return (
                <Link
                  key={item.href}
                  href={item.href}
                  onClick={() => setSidebarOpen(false)}
                  className={`flex items-center justify-between px-3.5 py-2.5 rounded-xl text-[13.5px] font-semibold transition-colors ${
                    active
                      ? "bg-[#9C2F2A] text-white shadow-xs"
                      : "text-white/75 hover:text-white hover:bg-white/8"
                  }`}
                >
                  <span className="flex items-center gap-3">
                    <Icon className="w-4.5 h-4.5 shrink-0" />
                    <span>{item.label}</span>
                  </span>
                  {item.badge !== null && item.badge !== undefined && (
                    <span
                      className={`text-[11px] font-mono font-bold px-2 py-0.5 rounded-full tabular-nums ${
                        item.badgeTone === "alert"
                          ? active
                            ? "bg-white text-[#9C2F2A]"
                            : "bg-[#E04840] text-white"
                          : "bg-white/12 text-white/85"
                      }`}
                    >
                      {item.badge}
                    </span>
                  )}
                </Link>
              );
            })}
          </nav>

          {/* Bottom User & Actions */}
          <div className="p-4 border-t border-white/10 space-y-2.5 bg-[#080A0C]">
            <div className="px-2 py-1">
              <div className="text-[12.5px] font-semibold text-white truncate">
                {admin?.name || "Dealership Admin"}
              </div>
              <div className="text-[11px] text-white/55 truncate">
                {admin?.email}
              </div>
            </div>

            <div className="grid grid-cols-2 gap-2">
              <button
                type="button"
                onClick={() => setPasswordModalOpen(true)}
                className="inline-flex items-center justify-center gap-1.5 text-[12px] font-medium text-white/80 hover:text-white bg-white/8 hover:bg-white/14 py-2 px-2.5 rounded-lg transition-colors cursor-pointer"
              >
                <KeyRound className="w-3.5 h-3.5" />
                <span>Password</span>
              </button>
              <button
                type="button"
                onClick={handleLogout}
                className="inline-flex items-center justify-center gap-1.5 text-[12px] font-medium text-[#F87171] hover:text-white bg-white/8 hover:bg-[#9C2F2A] py-2 px-2.5 rounded-lg transition-colors cursor-pointer"
              >
                <LogOut className="w-3.5 h-3.5" />
                <span>Sign Out</span>
              </button>
            </div>
          </div>
        </aside>

        {/* Main Content Column */}
        <div className="flex-1 flex flex-col min-w-0">
          {/* Sticky Top Utility Bar */}
          <header className="sticky top-0 z-30 h-16 bg-white border-b border-[#E5E4DF] px-4 sm:px-6 lg:px-8 flex items-center justify-between gap-3">
            <div className="flex items-center gap-3">
              <button
                type="button"
                onClick={() => setSidebarOpen(true)}
                className="lg:hidden p-2 rounded-lg border border-[#DCDFE4] text-[#111317] hover:bg-[#F8F7F5] cursor-pointer"
                aria-label="Open admin navigation"
              >
                <Menu className="w-5 h-5" />
              </button>
              <div className="hidden sm:flex items-center gap-2 text-[12.5px] text-[#526071]">
                <span
                  className={`w-2 h-2 rounded-full ${
                    overview?.dbConfigured === false
                      ? "bg-amber-500"
                      : "bg-emerald-500"
                  }`}
                />
                <span>
                  {overview?.dbConfigured === false
                    ? "Local Fallback Mode (Configure MySQL for writes)"
                    : "MySQL Live Connected"}
                </span>
              </div>
            </div>

            <div className="flex items-center gap-2.5">
              <button
                type="button"
                onClick={handleClearCache}
                disabled={cacheClearing}
                title="Clears the shared in-memory cache immediately—useful after direct phpMyAdmin edits"
                className="inline-flex items-center gap-2 text-[12.5px] font-semibold text-[#111317] bg-[#F8F7F5] hover:bg-[#ECEAE4] border border-[#DCDFE4] px-3.5 py-2 rounded-lg transition-colors cursor-pointer disabled:opacity-60"
              >
                <RefreshCw
                  className={`w-3.5 h-3.5 text-[#9C2F2A] ${
                    cacheClearing ? "animate-spin" : ""
                  }`}
                />
                <span>
                  {cacheClearing ? "Refreshing..." : "Refresh Live Cache"}
                </span>
              </button>

              <Link
                href="/"
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-1.5 text-[12.5px] font-semibold text-white bg-[#111317] hover:bg-[#9C2F2A] px-3.5 py-2 rounded-lg transition-colors"
              >
                <span className="hidden sm:inline">View Live Site</span>
                <span className="sm:hidden">Live Site</span>
                <ExternalLink className="w-3.5 h-3.5" />
              </Link>
            </div>
          </header>

          {/* Toast Feedback Banner */}
          {toast && (
            <div className="fixed bottom-5 right-5 z-50 max-w-sm">
              <div
                className={`flex items-center gap-2.5 px-4 py-3 rounded-xl shadow-lg border text-[13px] font-semibold ${
                  toast.tone === "error"
                    ? "bg-[#FEF2F2] border-[#FECACA] text-[#991B1B]"
                    : "bg-[#111317] border-white/10 text-white"
                }`}
              >
                {toast.tone === "error" ? (
                  <AlertTriangle className="w-4 h-4 text-[#DC2626] shrink-0" />
                ) : (
                  <CheckCircle2 className="w-4 h-4 text-emerald-400 shrink-0" />
                )}
                <span>{toast.message}</span>
              </div>
            </div>
          )}

          {/* Page Content */}
          <main className="flex-1 p-4 sm:p-6 lg:p-8 max-w-360 w-full mx-auto">
            {children}
          </main>
        </div>
      </div>

      {/* Change Admin Password Modal */}
      {passwordModalOpen && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4"
          role="dialog"
          aria-modal="true"
        >
          <div className="bg-white rounded-2xl border border-[#E5E4DF] max-w-md w-full p-6 shadow-2xl relative">
            <button
              type="button"
              onClick={() => {
                setPasswordModalOpen(false);
                setPasswordError("");
              }}
              className="absolute top-4 right-4 p-1.5 rounded-lg text-[#64748B] hover:text-[#111317] hover:bg-[#F8F7F5] cursor-pointer"
              aria-label="Close password modal"
            >
              <X className="w-5 h-5" />
            </button>

            <h2 className="text-[18px] font-extrabold text-[#111317]">
              Change Admin Password
            </h2>
            <p className="text-[13px] text-[#526071] mt-1">
              Update the password for {admin?.email}.
            </p>

            {passwordError && (
              <div className="mt-4 rounded-lg bg-[#FEF2F2] border border-[#FECACA] px-3.5 py-2.5 text-[12.5px] font-medium text-[#991B1B]">
                {passwordError}
              </div>
            )}

            <form onSubmit={handlePasswordSubmit} className="mt-4 space-y-4">
              <div>
                <label className="block text-[12px] font-bold text-[#111317] mb-1">
                  Current Password
                </label>
                <input
                  type="password"
                  required
                  value={currentPassword}
                  onChange={(e) => setCurrentPassword(e.target.value)}
                  className="w-full rounded-lg border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
                />
              </div>
              <div>
                <label className="block text-[12px] font-bold text-[#111317] mb-1">
                  New Password (min. 8 characters)
                </label>
                <input
                  type="password"
                  required
                  minLength={8}
                  value={newPassword}
                  onChange={(e) => setNewPassword(e.target.value)}
                  className="w-full rounded-lg border border-[#DCDFE4] px-3.5 py-2.5 text-[13.5px] focus:outline-none focus:border-[#111317]"
                />
              </div>
              <div className="flex items-center justify-end gap-2.5 pt-2">
                <button
                  type="button"
                  onClick={() => setPasswordModalOpen(false)}
                  className="px-4 py-2 rounded-lg border border-[#DCDFE4] text-[13px] font-semibold text-[#4B5563] hover:bg-[#F8F7F5] cursor-pointer"
                >
                  Cancel
                </button>
                <button
                  type="submit"
                  disabled={passwordSaving}
                  className="px-4 py-2 rounded-lg bg-[#9C2F2A] hover:bg-[#7F231F] text-white text-[13px] font-semibold cursor-pointer disabled:opacity-60"
                >
                  {passwordSaving ? "Saving..." : "Update Password"}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}
    </AdminContext.Provider>
  );
}
