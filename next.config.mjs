/** @type {import('next').NextConfig} */
const nextConfig = {
  cacheComponents: true,
  partialPrefetching: true,
  images: {
    unoptimized: true,
  },
  turbopack: {
    rules: {
      "*.css": {
        loaders: ["@tailwindcss/turbopack"],
        as: "*.css",
      },
    },
  },
  async redirects() {
    return [
      { source: "/homepage", destination: "/", permanent: true },
      { source: "/home-inspection", destination: "/sell-your-car", permanent: true },
      { source: "/faqs", destination: "/frequently-asked-questions", permanent: true },
      { source: "/faq", destination: "/frequently-asked-questions", permanent: true },
      { source: "/reviews", destination: "/see-and-add-reviews", permanent: true },
      { source: "/about", destination: "/about-us", permanent: true },
      { source: "/contact", destination: "/contact-us", permanent: true },
      { source: "/terms", destination: "/terms-conditions", permanent: true },
      { source: "/privacy", destination: "/privacy-policy", permanent: true },
      // Legacy WordPress root-level blog article URLs -> /blog/[slug]
      { source: "/cash-for-cars-uae", destination: "/blog/cash-for-cars-uae", permanent: true },
      { source: "/sell-car-under-loan-uae", destination: "/blog/sell-car-under-loan-uae", permanent: true },
      { source: "/best-selling-cars-uae-2025", destination: "/blog/best-selling-cars-uae-2025", permanent: true },
      { source: "/avoid-scams-selling-car-dubai", destination: "/blog/avoid-scams-selling-car-dubai", permanent: true },
      {
        source: "/documents-required-to-sell-a-used-car-in-the-uae",
        destination: "/blog/documents-required-to-sell-a-used-car-in-the-uae",
        permanent: true,
      },
      {
        source: "/how-to-sell-your-car-for-cash-in-the-uae-the-ultimate-guide",
        destination: "/blog/how-to-sell-your-car-for-cash-in-the-uae-the-ultimate-guide",
        permanent: true,
      },
    ];
  },
};

export default nextConfig;
