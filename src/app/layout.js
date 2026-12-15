import { Plus_Jakarta_Sans, JetBrains_Mono } from "next/font/google";
import SiteConfigProvider from "@/components/SiteConfigProvider";
import "./globals.css";

const jakarta = Plus_Jakarta_Sans({
  variable: "--font-jakarta",
  subsets: ["latin"],
  weight: ["400", "500", "600", "700", "800"],
  display: "swap",
});

const jetbrainsMono = JetBrains_Mono({
  variable: "--font-jetbrains",
  subsets: ["latin"],
  weight: ["500", "600", "700"],
  display: "swap",
});

export const metadata = {
  title: "We The Car Buyers | Sell Your Car in 20 Minutes in Dubai & UAE",
  description:
    "Free expert car valuation, secure RTA paperwork, and instant payment on the spot. A licensed UAE car buying business established in 2015.",
  openGraph: {
    title: "We The Car Buyers | Sell Your Car in 20 Minutes",
    description:
      "Free expert valuation. Secure paperwork. Get paid on the spot in cash or bank transfer.",
    type: "website",
    locale: "en_AE",
  },
};

export default function RootLayout({ children }) {
  return (
    <html
      lang="en"
      className={`${jakarta.variable} ${jetbrainsMono.variable} h-full antialiased`}
    >
      <body className="min-h-full flex flex-col bg-white text-[#111317]">
        <SiteConfigProvider>{children}</SiteConfigProvider>
      </body>
    </html>
  );
}
