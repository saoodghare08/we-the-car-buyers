"use client";

import { Suspense, useState, useEffect, useRef } from "react";
import Link from "next/link";
import { usePathname } from "next/navigation";
import { ChevronDown, Menu, X } from "lucide-react";
import { BrandLogo, UaeFlagIcon, WhatsAppIcon } from "./Icons";
import { useSiteConfig } from "./SiteConfigProvider";

const PRIMARY_NAV_ITEMS = [
  { label: "Sell Your Car", href: "/sell-your-car" },
  { label: "Buy a Car", href: "/motors" },
  { label: "How It Works", href: "/how-it-works" },
  { label: "Why Choose Us", href: "/why-choose-us" },
  { label: "Contact Us", href: "/contact-us" },
];

const MORE_NAV_ITEMS = [
  {
    label: "About Us",
    href: "/about-us",
    hint: "Licensed UAE car buyers since 2015",
  },
  {
    label: "Customer Reviews",
    href: "/see-and-add-reviews",
    hint: "Read verified reviews or share yours",
  },
  {
    label: "FAQs",
    href: "/frequently-asked-questions",
    hint: "RTA transfer, loans & payout answers",
  },
  {
    label: "Blogs & Insights",
    href: "/blog",
    hint: "UAE car selling & market value guides",
  },
];

const LEGAL_NAV_ITEMS = [
  { label: "Terms & Conditions", href: "/terms-conditions" },
  { label: "Privacy Policy", href: "/privacy-policy" },
];

function NavbarContent() {
  const pathname = usePathname() || "/";
  const { contact } = useSiteConfig();
  const [currency, setCurrency] = useState("AED");
  const [currencyOpen, setCurrencyOpen] = useState(false);
  const [moreOpen, setMoreOpen] = useState(false);
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [isVisible, setIsVisible] = useState(true);
  const [isScrolled, setIsScrolled] = useState(false);

  const lastScrollY = useRef(0);
  const ticking = useRef(false);
  const moreDropdownRef = useRef(null);
  const currencyDropdownRef = useRef(null);

  const isRouteActive = (href) => {
    if (href === "/") return pathname === "/";
    return pathname === href || pathname.startsWith(`${href}/`);
  };

  const isMoreSectionActive = [...MORE_NAV_ITEMS, ...LEGAL_NAV_ITEMS].some(
    (item) => isRouteActive(item.href)
  );

  // Close popovers on outside click or Escape key
  useEffect(() => {
    const handlePointerDown = (e) => {
      if (
        moreDropdownRef.current &&
        !moreDropdownRef.current.contains(e.target)
      ) {
        setMoreOpen(false);
      }
      if (
        currencyDropdownRef.current &&
        !currencyDropdownRef.current.contains(e.target)
      ) {
        setCurrencyOpen(false);
      }
    };

    const handleKeyDown = (e) => {
      if (e.key === "Escape") {
        setMoreOpen(false);
        setCurrencyOpen(false);
        setMobileMenuOpen(false);
      }
    };

    document.addEventListener("mousedown", handlePointerDown);
    document.addEventListener("keydown", handleKeyDown);
    return () => {
      document.removeEventListener("mousedown", handlePointerDown);
      document.removeEventListener("keydown", handleKeyDown);
    };
  }, []);

  useEffect(() => {
    lastScrollY.current = Math.max(0, window.scrollY);

    const updateNavbar = () => {
      const currentY = Math.max(0, window.scrollY);
      const delta = currentY - lastScrollY.current;

      setIsScrolled(currentY > 20);

      if (currentY <= 40 || mobileMenuOpen) {
        setIsVisible(true);
        lastScrollY.current = currentY;
        ticking.current = false;
        return;
      }

      if (delta > 12 && currentY > 120) {
        setIsVisible(false);
        setCurrencyOpen(false);
        setMoreOpen(false);
        lastScrollY.current = currentY;
      } else if (delta < -10) {
        setIsVisible(true);
        lastScrollY.current = currentY;
      }

      ticking.current = false;
    };

    const onScroll = () => {
      if (!ticking.current) {
        window.requestAnimationFrame(updateNavbar);
        ticking.current = true;
      }
    };

    window.addEventListener("scroll", onScroll, { passive: true });
    return () => window.removeEventListener("scroll", onScroll);
  }, [mobileMenuOpen]);

  const valuationCtaHref =
    pathname === "/" || pathname === "/sell-your-car"
      ? "#valuation-bar"
      : "/sell-your-car#valuation-bar";

  return (
    <>
      {/* Exact height flow spacer so fixed GPU-animated header causes zero layout shift */}
      <div className="h-19 sm:h-21 lg:h-22 shrink-0" aria-hidden="true" />

      <header
        style={{
          transform: isVisible
            ? "translate3d(0, 0, 0)"
            : "translate3d(0, -102%, 0)",
          transition:
            "transform 480ms cubic-bezier(0.33, 1, 0.68, 1), background-color 300ms ease",
        }}
        className="fixed top-0 left-0 right-0 z-50 bg-white/98 backdrop-blur-md border-b border-[#E6E5E1] will-change-transform"
      >
        <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8 h-19 sm:h-21 lg:h-22 flex items-center justify-between gap-4">
          {/* Left: Official Crest Logo */}
          <Link
            href="/"
            onClick={() => {
              setMoreOpen(false);
              setMobileMenuOpen(false);
            }}
            className="shrink-0 py-1 focus:outline-none transition-transform duration-200 hover:scale-[1.02]"
            aria-label="We The Car Buyers Home"
          >
            <BrandLogo size="navbar" />
          </Link>

          {/* Center: Core Business Running Links + "More" Dropdown */}
          <nav
            aria-label="Main navigation"
            className="hidden lg:flex items-center gap-7 xl:gap-8 text-[14.5px]"
          >
            {PRIMARY_NAV_ITEMS.map((item) => {
              const isActive = isRouteActive(item.href);
              return (
                <Link
                  key={item.href}
                  href={item.href}
                  onClick={() => setMoreOpen(false)}
                  className={`relative py-2 whitespace-nowrap transition-colors duration-150 ${
                    isActive
                      ? "text-[#111317] font-bold"
                      : "text-[#374151] hover:text-[#9C2F2A] font-medium"
                  }`}
                >
                  {item.label}
                  {isActive && (
                    <span className="absolute left-0 right-0 -bottom-0.5 h-[2.5px] bg-[#9C2F2A] rounded-full" />
                  )}
                </Link>
              );
            })}

            {/* More Dropdown */}
            <div
              ref={moreDropdownRef}
              className="relative"
              onMouseEnter={() => setMoreOpen(true)}
              onMouseLeave={() => setMoreOpen(false)}
            >
              <button
                type="button"
                onClick={() => setMoreOpen((prev) => !prev)}
                aria-expanded={moreOpen}
                aria-haspopup="menu"
                className={`relative inline-flex items-center gap-1 py-2 whitespace-nowrap transition-colors duration-150 cursor-pointer ${
                  isMoreSectionActive || moreOpen
                    ? "text-[#111317] font-bold"
                    : "text-[#374151] hover:text-[#9C2F2A] font-medium"
                }`}
              >
                <span>More</span>
                <ChevronDown
                  className={`w-3.75 h-3.75 transition-transform duration-150 ${
                    moreOpen ? "rotate-180 text-[#9C2F2A]" : "text-[#4B5563]"
                  }`}
                />
                {isMoreSectionActive && (
                  <span className="absolute left-0 right-0 -bottom-0.5 h-[2.5px] bg-[#9C2F2A] rounded-full" />
                )}
              </button>

              {moreOpen && (
                <div className="absolute left-1/2 -translate-x-1/2 pt-2.5 w-72 z-50">
                  <div
                    role="menu"
                    className="rounded-xl bg-white border border-[#DCDFE4] shadow-[0_18px_40px_-10px_rgba(17,19,23,0.16)] p-2"
                  >
                    <div className="space-y-0.5">
                      {MORE_NAV_ITEMS.map((subItem) => {
                        const subActive = isRouteActive(subItem.href);
                        return (
                          <Link
                            key={subItem.href}
                            href={subItem.href}
                            role="menuitem"
                            onClick={() => setMoreOpen(false)}
                            className={`block rounded-lg px-3.5 py-2.5 transition-colors ${
                              subActive
                                ? "bg-[#FDF6F5] text-[#9C2F2A]"
                                : "hover:bg-[#F8F7F5] text-[#111317]"
                            }`}
                          >
                            <div className="text-[13.5px] font-bold leading-snug flex items-center justify-between">
                              <span>{subItem.label}</span>
                              {subActive && (
                                <span className="w-1.5 h-1.5 rounded-full bg-[#9C2F2A]" />
                              )}
                            </div>
                            <div className="text-[11.5px] text-[#64748B] mt-0.5">
                              {subItem.hint}
                            </div>
                          </Link>
                        );
                      })}
                    </div>

                    <div className="my-1.5 border-t border-[#ECEBE7]" />

                    <div className="grid grid-cols-2 gap-1 px-1 py-0.5">
                      {LEGAL_NAV_ITEMS.map((legalItem) => {
                        const legalActive = isRouteActive(legalItem.href);
                        return (
                          <Link
                            key={legalItem.href}
                            href={legalItem.href}
                            role="menuitem"
                            onClick={() => setMoreOpen(false)}
                            className={`rounded-md px-2.5 py-1.5 text-[12px] font-medium transition-colors ${
                              legalActive
                                ? "text-[#9C2F2A] bg-[#FDF6F5] font-semibold"
                                : "text-[#64748B] hover:text-[#111317] hover:bg-[#F8F7F5]"
                            }`}
                          >
                            {legalItem.label}
                          </Link>
                        );
                      })}
                    </div>
                  </div>
                </div>
              )}
            </div>
          </nav>

          {/* Right: Currency, Arabic, WhatsApp, Get Valuation CTA */}
          <div className="hidden sm:flex items-center gap-3.5">
            {/* Currency Selector */}
            <div ref={currencyDropdownRef} className="relative">
              <button
                type="button"
                onClick={() => setCurrencyOpen((prev) => !prev)}
                className="inline-flex items-center gap-1.5 text-[13.5px] font-semibold text-[#111317] hover:text-[#9C2F2A] py-1.5 px-1 rounded transition-colors cursor-pointer"
                aria-expanded={currencyOpen}
                aria-label="Select currency"
              >
                <UaeFlagIcon className="w-4.75 h-3.25" />
                <span>{currency}</span>
                <ChevronDown className="w-3.5 h-3.5 text-[#4B5563]" />
              </button>

              {currencyOpen && (
                <div className="absolute right-0 mt-2 w-36 bg-white rounded-lg border border-[#DCDFE4] shadow-lg py-1 z-50">
                  {["AED", "USD"].map((curr) => (
                    <button
                      key={curr}
                      type="button"
                      onClick={() => {
                        setCurrency(curr);
                        setCurrencyOpen(false);
                      }}
                      className={`w-full text-left px-3.5 py-2 text-xs font-semibold flex items-center justify-between hover:bg-[#F8F7F5] cursor-pointer ${
                        currency === curr ? "text-[#111317]" : "text-[#64748B]"
                      }`}
                    >
                      <span>{curr}</span>
                      {currency === curr && (
                        <span className="w-1.5 h-1.5 rounded-full bg-[#9C2F2A]" />
                      )}
                    </button>
                  ))}
                </div>
              )}
            </div>

            <span className="h-4 w-px bg-[#E2E4E8]" aria-hidden="true" />

            {/* Arabic Switch */}
            <Link
              href="/contact-us"
              className="text-[14px] font-semibold text-[#111317] hover:text-[#9C2F2A] transition-colors px-0.5"
              lang="ar"
              title="Arabic assistance available"
            >
              عربي
            </Link>

            <span className="h-4 w-px bg-[#E2E4E8]" aria-hidden="true" />

            {/* Direct WhatsApp */}
            <a
              href={contact.whatsappUrl}
              target="_blank"
              rel="noopener noreferrer"
              className="p-1 rounded-full hover:bg-emerald-50 transition-colors"
              aria-label="Chat on WhatsApp"
              title="Chat with our car experts on WhatsApp"
            >
              <WhatsAppIcon className="w-5.5 h-5.5" />
            </a>

            {/* Primary Header Button */}
            <Link
              href={valuationCtaHref}
              className="inline-flex items-center justify-center bg-[#111317] hover:bg-[#9C2F2A] active:scale-[0.98] text-white text-[13.5px] font-semibold px-5 py-2.5 rounded-lg transition-all duration-150 shadow-xs whitespace-nowrap"
            >
              Get Valuation
            </Link>
          </div>

          {/* Mobile Menu Trigger */}
          <div className="flex items-center gap-3 lg:hidden">
            <a
              href={contact.whatsappUrl}
              target="_blank"
              rel="noopener noreferrer"
              className="sm:hidden p-1.5"
              aria-label="WhatsApp"
            >
              <WhatsAppIcon className="w-5 h-5" />
            </a>
            <button
              type="button"
              onClick={() => setMobileMenuOpen((prev) => !prev)}
              className="p-2 rounded-lg border border-[#DCDFE4] text-[#111317] hover:bg-[#F8F7F5] transition-colors cursor-pointer"
              aria-label="Toggle navigation menu"
              aria-expanded={mobileMenuOpen}
            >
              {mobileMenuOpen ? (
                <X className="w-5 h-5" />
              ) : (
                <Menu className="w-5 h-5" />
              )}
            </button>
          </div>
        </div>

        {/* Mobile Navigation Drawer */}
        {mobileMenuOpen && (
          <div className="lg:hidden border-t border-[#E6E5E1] bg-white px-4 pt-3 pb-6 space-y-4 shadow-xl max-h-[calc(100vh-76px)] overflow-y-auto">
            <nav className="flex flex-col space-y-1">
              {PRIMARY_NAV_ITEMS.map((item) => {
                const active = isRouteActive(item.href);
                return (
                  <Link
                    key={item.href}
                    href={item.href}
                    onClick={() => setMobileMenuOpen(false)}
                    className={`px-3 py-2.5 rounded-lg text-[15px] font-semibold transition-colors ${
                      active
                        ? "bg-[#FDF6F5] text-[#9C2F2A] border-l-3 border-[#9C2F2A]"
                        : "text-[#111317] hover:bg-[#F8F7F5]"
                    }`}
                  >
                    {item.label}
                  </Link>
                );
              })}

              <div className="pt-2 pb-1 px-3 text-[11px] font-mono font-semibold uppercase tracking-wider text-[#64748B]">
                More Pages &amp; Resources
              </div>

              <div className="grid grid-cols-2 gap-1.5">
                {[...MORE_NAV_ITEMS, ...LEGAL_NAV_ITEMS].map((item) => {
                  const active = isRouteActive(item.href);
                  return (
                    <Link
                      key={item.href}
                      href={item.href}
                      onClick={() => setMobileMenuOpen(false)}
                      className={`px-3 py-2 rounded-lg text-[13.5px] font-medium transition-colors ${
                        active
                          ? "bg-[#FDF6F5] text-[#9C2F2A] font-semibold"
                          : "text-[#374151] bg-[#F8F7F5]/70 hover:bg-[#F8F7F5]"
                      }`}
                    >
                      {item.label}
                    </Link>
                  );
                })}
              </div>
            </nav>

            <div className="pt-3 border-t border-[#E6E5E1] flex items-center justify-between px-2">
              <div className="flex items-center gap-3">
                <span className="inline-flex items-center gap-1.5 text-sm font-semibold text-[#111317]">
                  <UaeFlagIcon /> {currency}
                </span>
                <span className="text-slate-300">|</span>
                <Link
                  href="/contact-us"
                  onClick={() => setMobileMenuOpen(false)}
                  className="text-sm font-semibold text-[#111317]"
                  lang="ar"
                >
                  عربي
                </Link>
              </div>
              <Link
                href={valuationCtaHref}
                onClick={() => setMobileMenuOpen(false)}
                className="bg-[#9C2F2A] text-white text-sm font-semibold px-4 py-2.5 rounded-lg"
              >
                Get Valuation
              </Link>
            </div>
          </div>
        )}

        {/* GPU-composited soft elevation shadow fade */}
        <div
          aria-hidden="true"
          className={`pointer-events-none absolute inset-x-0 -bottom-5 h-5 bg-linear-to-b from-[#111317]/6 to-transparent transition-opacity duration-500 ${
            isScrolled && isVisible ? "opacity-100" : "opacity-0"
          }`}
        />
      </header>
    </>
  );
}

export default function Navbar() {
  return (
    <Suspense
      fallback={
        <div
          aria-hidden="true"
          className="h-19 sm:h-21 lg:h-22 bg-white border-b border-[#ECEBE8]"
        />
      }
    >
      <NavbarContent />
    </Suspense>
  );
}
