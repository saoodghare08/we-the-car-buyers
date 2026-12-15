"use client";

import Link from "next/link";
import {
  Car,
  FileText,
  MessageSquareQuote,
  Inbox,
  Plus,
  Phone,
  ArrowRight,
  Database,
  Zap,
} from "lucide-react";
import { useAdminContext } from "@/components/admin/AdminShell";
import { WhatsAppIcon } from "@/components/Icons";

function toWhatsAppHref(phone) {
  const digits = String(phone || "").replace(/\D/g, "");
  if (!digits) return null;
  const intl = digits.startsWith("0") ? `971${digits.slice(1)}` : digits;
  return `https://wa.me/${intl}`;
}

export default function AdminDashboardPage() {
  const { overview } = useAdminContext();

  const kpiCards = [
    {
      title: "Available Showroom Cars",
      value: overview?.availableCars ?? "—",
      sub: `${overview?.reservedCars ?? 0} reserved • ${overview?.soldCars ?? 0} sold (hidden publicly)`,
      icon: Car,
      href: "/admin/cars",
      actionLabel: "Manage Cars",
      quickAddHref: "/admin/cars/new",
      quickAddLabel: "+ Add Car",
    },
    {
      title: "Published Blog Guides",
      value: overview?.publishedBlogs ?? "—",
      sub: `${overview?.draftBlogs ?? 0} draft articles`,
      icon: FileText,
      href: "/admin/blogs",
      actionLabel: "Manage Blogs",
      quickAddHref: "/admin/blogs/new",
      quickAddLabel: "+ Write Post",
    },
    {
      title: "Pending Customer Reviews",
      value: overview?.pendingReviews ?? "—",
      sub: `${overview?.approvedReviews ?? 0} approved on website`,
      icon: MessageSquareQuote,
      href: "/admin/reviews",
      actionLabel: "Moderate Queue",
      highlight: (overview?.pendingReviews || 0) > 0,
    },
    {
      title: "New Seller Leads",
      value: overview?.newLeads ?? "—",
      sub: `${overview?.totalLeads ?? 0} total valuation & contact inquiries`,
      icon: Inbox,
      href: "/admin/leads",
      actionLabel: "Open Leads Inbox",
      highlight: (overview?.newLeads || 0) > 0,
    },
  ];

  const recentLeads = overview?.recentLeads || [];
  const cacheStats = overview?.cacheStats;

  return (
    <div className="space-y-7">
      {/* Page Heading */}
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
        <div>
          <span className="text-[11px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A]">
            Dealership Operations Overview
          </span>
          <h1 className="text-[26px] sm:text-[30px] font-extrabold text-[#111317] tracking-tight mt-0.5">
            Control Centre
          </h1>
        </div>

        <div className="flex flex-wrap items-center gap-2.5">
          <Link
            href="/admin/cars/new"
            className="inline-flex items-center gap-2 bg-[#9C2F2A] hover:bg-[#7F231F] text-white text-[13px] font-bold px-4 py-2.5 rounded-xl transition-colors"
          >
            <Plus className="w-4 h-4" />
            <span>Add Showroom Car</span>
          </Link>
          <Link
            href="/admin/blogs/new"
            className="inline-flex items-center gap-2 bg-white hover:bg-[#F8F7F5] border border-[#DCDFE4] text-[#111317] text-[13px] font-bold px-4 py-2.5 rounded-xl transition-colors"
          >
            <Plus className="w-4 h-4 text-[#9C2F2A]" />
            <span>New Blog Article</span>
          </Link>
        </div>
      </div>

      {/* Setup Banner if MySQL Not Connected Yet */}
      {overview?.dbConfigured === false && (
        <div className="rounded-2xl bg-amber-50 border border-amber-200 p-5 flex items-start gap-3.5">
          <Database className="w-5 h-5 text-amber-700 shrink-0 mt-0.5" />
          <div className="text-[13.5px] text-amber-950 leading-relaxed">
            <p className="font-bold">MySQL Database Not Configured Yet</p>
            <p className="mt-1 text-amber-900">
              Public pages are currently serving static seed data. To enable
              creating and editing records, configure{" "}
              <code className="font-mono bg-amber-100 px-1.5 py-0.5 rounded">
                .env.local
              </code>{" "}
              (or Namecheap cPanel Environment variables) and run{" "}
              <code className="font-mono bg-amber-100 px-1.5 py-0.5 rounded">
                npm run db:seed
              </code>
              .
            </p>
          </div>
        </div>
      )}

      {/* 4 KPI Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-4">
        {kpiCards.map((card) => {
          const Icon = card.icon;
          return (
            <div
              key={card.title}
              className={`rounded-2xl bg-white border p-5 flex flex-col justify-between transition-shadow hover:shadow-sm ${
                card.highlight
                  ? "border-[#9C2F2A]/50 ring-1 ring-[#9C2F2A]/15"
                  : "border-[#E5E4DF]"
              }`}
            >
              <div>
                <div className="flex items-center justify-between gap-2">
                  <span className="text-[12.5px] font-bold text-[#4B5563]">
                    {card.title}
                  </span>
                  <div className="w-9 h-9 rounded-xl bg-[#F8F7F5] border border-[#E6E5E1] flex items-center justify-center">
                    <Icon className="w-4.5 h-4.5 text-[#9C2F2A]" />
                  </div>
                </div>

                <div className="mt-3 text-[32px] font-extrabold text-[#111317] tracking-tight tabular-nums leading-none">
                  {card.value}
                </div>
                <p className="mt-2 text-[12px] text-[#64748B]">{card.sub}</p>
              </div>

              <div className="mt-5 pt-3.5 border-t border-[#F0EFEA] flex items-center justify-between gap-2">
                <Link
                  href={card.href}
                  className="inline-flex items-center gap-1 text-[12.5px] font-bold text-[#111317] hover:text-[#9C2F2A] transition-colors"
                >
                  <span>{card.actionLabel}</span>
                  <ArrowRight className="w-3.5 h-3.5" />
                </Link>
                {card.quickAddHref && (
                  <Link
                    href={card.quickAddHref}
                    className="text-[12px] font-semibold text-[#9C2F2A] hover:underline"
                  >
                    {card.quickAddLabel}
                  </Link>
                )}
              </div>
            </div>
          );
        })}
      </div>

      {/* Recent Seller Valuation & Contact Leads */}
      <div className="bg-white rounded-2xl border border-[#E5E4DF] overflow-hidden">
        <div className="px-5 sm:px-6 py-4 border-b border-[#E5E4DF] flex items-center justify-between gap-4">
          <div>
            <h2 className="text-[16.5px] font-extrabold text-[#111317]">
              Latest Seller Valuation & Contact Inquiries
            </h2>
            <p className="text-[12.5px] text-[#64748B] mt-0.5">
              Incoming submissions from the Valuation Bar and Contact Us page
            </p>
          </div>
          <Link
            href="/admin/leads"
            className="inline-flex items-center gap-1.5 text-[12.5px] font-bold text-[#9C2F2A] hover:text-[#111317] transition-colors shrink-0"
          >
            <span>View All Leads</span>
            <ArrowRight className="w-3.5 h-3.5" />
          </Link>
        </div>

        {recentLeads.length === 0 ? (
          <div className="px-6 py-12 text-center">
            <Inbox className="w-8 h-8 text-[#94A3B8] mx-auto mb-2.5" />
            <p className="text-[14px] font-semibold text-[#111317]">
              No seller inquiries recorded yet
            </p>
            <p className="text-[12.5px] text-[#64748B] mt-1">
              New car valuation and contact form submissions will appear here
              automatically.
            </p>
          </div>
        ) : (
          <div className="overflow-x-auto">
            <table className="w-full text-left border-collapse">
              <thead>
                <tr className="bg-[#F8F7F5] border-b border-[#E5E4DF] text-[11px] font-mono uppercase tracking-wider text-[#526071]">
                  <th className="py-3 px-5">Type</th>
                  <th className="py-3 px-4">Seller</th>
                  <th className="py-3 px-4">Vehicle / Subject</th>
                  <th className="py-3 px-4">Status</th>
                  <th className="py-3 px-5 text-right">Quick Contact</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-[#EFECE6] text-[13.5px]">
                {recentLeads.map((lead) => {
                  const waHref = toWhatsAppHref(lead.phone);
                  const carSummary = [
                    lead.carYear,
                    lead.carMake,
                    lead.carModel,
                  ]
                    .filter(Boolean)
                    .join(" ");
                  return (
                    <tr key={lead.id} className="hover:bg-[#FAF9F7]">
                      <td className="py-3.5 px-5">
                        <span
                          className={`inline-block text-[11px] font-bold uppercase px-2.5 py-0.5 rounded-md ${
                            lead.leadType === "valuation"
                              ? "bg-[#FDF5F4] text-[#9C2F2A]"
                              : "bg-[#F1F5F9] text-[#334155]"
                          }`}
                        >
                          {lead.leadType}
                        </span>
                      </td>
                      <td className="py-3.5 px-4">
                        <div className="font-bold text-[#111317]">
                          {lead.fullName}
                        </div>
                        <div className="text-[12px] text-[#64748B] tabular-nums">
                          {lead.phone}
                          {lead.emirate ? ` • ${lead.emirate}` : ""}
                        </div>
                      </td>
                      <td className="py-3.5 px-4">
                        <div className="font-semibold text-[#111317]">
                          {carSummary || lead.subject || "General Inquiry"}
                        </div>
                        {lead.mileageKm && (
                          <div className="text-[12px] text-[#64748B] tabular-nums">
                            {lead.mileageKm} km
                          </div>
                        )}
                      </td>
                      <td className="py-3.5 px-4">
                        <span
                          className={`inline-block text-[11.5px] font-bold capitalize px-2.5 py-0.5 rounded-full ${
                            lead.status === "new"
                              ? "bg-emerald-50 text-emerald-700 border border-emerald-200"
                              : "bg-[#F3F4F6] text-[#4B5563]"
                          }`}
                        >
                          {lead.status}
                        </span>
                      </td>
                      <td className="py-3.5 px-5 text-right">
                        <div className="inline-flex items-center gap-2">
                          <a
                            href={`tel:${lead.phone}`}
                            className="inline-flex items-center gap-1 text-[12px] font-semibold bg-[#F8F7F5] hover:bg-[#ECEAE4] border border-[#DCDFE4] text-[#111317] px-2.5 py-1.5 rounded-lg"
                          >
                            <Phone className="w-3.5 h-3.5 text-[#9C2F2A]" />
                            <span>Call</span>
                          </a>
                          {waHref && (
                            <a
                              href={waHref}
                              target="_blank"
                              rel="noopener noreferrer"
                              className="inline-flex items-center gap-1 text-[12px] font-semibold bg-[#111317] hover:bg-[#25D366] text-white px-2.5 py-1.5 rounded-lg transition-colors"
                            >
                              <WhatsAppIcon className="w-3.5 h-3.5" />
                              <span>WhatsApp</span>
                            </a>
                          )}
                        </div>
                      </td>
                    </tr>
                  );
                })}
              </tbody>
            </table>
          </div>
        )}
      </div>

      {/* Shared RAM Cache Status Strip */}
      {cacheStats && (
        <div className="bg-white rounded-2xl border border-[#E5E4DF] px-5 py-4 flex flex-wrap items-center justify-between gap-3 text-[12.5px] text-[#526071]">
          <div className="flex items-center gap-2.5">
            <Zap className="w-4 h-4 text-[#9C2F2A] shrink-0" />
            <span>
              <strong className="text-[#111317]">Shared In-Memory Cache:</strong>{" "}
              {cacheStats.activeEntries} active entries (auto-expires every{" "}
              {cacheStats.ttlSeconds}s and clears automatically on every Admin
              save)
            </span>
          </div>
          <div className="font-mono text-[11.5px] text-[#64748B] tabular-nums">
            Hits: {cacheStats.hits} • Misses: {cacheStats.misses} • Auto/Manual
            Clears: {cacheStats.invalidations}
          </div>
        </div>
      )}
    </div>
  );
}

