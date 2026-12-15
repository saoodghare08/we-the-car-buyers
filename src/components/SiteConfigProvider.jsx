"use client";

import { createContext, useContext, useState, useEffect } from "react";
import {
  CAR_MAKES_MODELS,
  CAR_YEARS,
  UAE_EMIRATES,
  REQUIRED_DOCUMENTS,
} from "@/data/carsData";
import { COMPANY_CONTACT_INFO } from "@/data/sitePagesData";

const DEFAULT_CONFIG = {
  contact: {
    ...COMPANY_CONTACT_INFO,
    whatsappNumber: "971525818404",
    whatsappDefaultMessage:
      "Hi We The Car Buyers, I would like assistance with buying or selling a car in Dubai.",
    googleMapsUrl:
      COMPANY_CONTACT_INFO.googleMapsUrl ||
      "https://maps.app.goo.gl/nNYceeGEc3CMfYC68?g_st=ic",
    googleMapEmbedUrl:
      "https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3612.3562669554767!2d55.2107187!3d25.123643400000002!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3e5f43c94a1fee61%3A0x274c60fbd2a8e735!2sWETHECARBUYERS.COM!5e0!3m2!1sen!2sae!4v1795499924787!5m2!1sen!2sae",
    instagramUrl: "",
    facebookUrl: "",
    tiktokUrl: "",
    linkedinUrl: "",
    requiredDocuments: REQUIRED_DOCUMENTS,
  },
  valuation: {
    makesModels: CAR_MAKES_MODELS,
    makesList: Object.keys(CAR_MAKES_MODELS),
    yearStart: 2014,
    yearEnd: 2026,
    years: CAR_YEARS,
    emirates: UAE_EMIRATES,
  },
};

const SiteConfigContext = createContext(DEFAULT_CONFIG);

export function useSiteConfig() {
  return useContext(SiteConfigContext);
}

export default function SiteConfigProvider({ children }) {
  const [config, setConfig] = useState(DEFAULT_CONFIG);

  useEffect(() => {
    let cancelled = false;

    (async () => {
      try {
        // Server handles 24h RAM caching; `no-store` ensures browser always reads the latest RAM snapshot immediately after Admin edits
        const res = await fetch("/api/site-config", { cache: "no-store" });
        if (!res.ok) return;
        const data = await res.json();
        if (!cancelled && data?.contact && data?.valuation) {
          setConfig(data);
        }
      } catch {
        // Keep seed defaults if offline
      }
    })();

    return () => {
      cancelled = true;
    };
  }, []);

  return (
    <SiteConfigContext.Provider value={config}>
      {children}
    </SiteConfigContext.Provider>
  );
}
