import Link from "next/link";
import { ChevronRight } from "lucide-react";

export default function PageHero({
  eyebrow,
  title,
  subtitle,
  breadcrumbs = [],
  actions = null,
  extraBottomSpace = false,
}) {
  return (
    <section className="relative bg-[#0B0D10] text-white border-b-2 border-[#9C2F2A] overflow-hidden">
      {/* Subtle architectural grid hairline accent */}
      <div
        aria-hidden="true"
        className="pointer-events-none absolute inset-0 opacity-[0.04]"
        style={{
          backgroundImage:
            "linear-gradient(to right, #ffffff 1px, transparent 1px), linear-gradient(to bottom, #ffffff 1px, transparent 1px)",
          backgroundSize: "64px 64px",
        }}
      />

      <div
        className={`relative z-10 max-w-335 mx-auto px-4 sm:px-6 lg:px-8 pt-12 sm:pt-15 lg:pt-17 ${extraBottomSpace
            ? "pb-38 sm:pb-30 md:pb-26 lg:pb-24 xl:pb-20"
            : "pb-12 sm:pb-15 lg:pb-17"
          }`}
      >
        {/* Breadcrumb Trail */}
        <nav
          aria-label="Breadcrumb"
          className="flex flex-wrap items-center gap-1.5 text-[12.5px] text-white/60 mb-5"
        >
          <Link href="/" className="hover:text-white transition-colors">
            Home
          </Link>
          {breadcrumbs.map((crumb, idx) => {
            const isLast = idx === breadcrumbs.length - 1;
            return (
              <span key={crumb.label} className="inline-flex items-center gap-1.5">
                <ChevronRight className="w-3.5 h-3.5 text-white/40 shrink-0" />
                {crumb.href && !isLast ? (
                  <Link
                    href={crumb.href}
                    className="hover:text-white transition-colors"
                  >
                    {crumb.label}
                  </Link>
                ) : (
                  <span className="text-white/90 font-medium">{crumb.label}</span>
                )}
              </span>
            );
          })}
        </nav>

        <div className="max-w-3xl">
          {eyebrow && (
            <span className="inline-block text-[11.5px] font-mono font-semibold uppercase tracking-[0.15em] text-[#E04840] mb-2.5">
              {eyebrow}
            </span>
          )}

          <h1 className="text-[32px] sm:text-[42px] lg:text-[48px] font-extrabold tracking-tight leading-[1.1] text-white">
            {title}
          </h1>

          {subtitle && (
            <p className="mt-4 text-[15.5px] sm:text-[17px] text-white/80 leading-relaxed max-w-2xl">
              {subtitle}
            </p>
          )}

          {actions && <div className="mt-7 flex flex-wrap items-center gap-4">{actions}</div>}
        </div>
      </div>
    </section>
  );
}
