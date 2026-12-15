import { Fragment } from "react";
import {
  ShieldLicensedIcon,
  CalendarEstablishedIcon,
  TrustCarInspectionIcon,
  TrustHandshakeIcon,
} from "./Icons";

const TRUST_PILLARS = [
  {
    icon: ShieldLicensedIcon,
    title: "Licensed in the UAE",
  },
  {
    icon: CalendarEstablishedIcon,
    title: "Established in 2015",
  },
  {
    icon: TrustCarInspectionIcon,
    title: "Free Expert Valuation & Inspection",
  },
  {
    icon: TrustHandshakeIcon,
    title: "Secure Payment & Paperwork",
  },
];

export default function TrustBar() {
  return (
    <div className="pt-2 pb-8 sm:pt-3 sm:pb-9">
      <div className="max-w-315 mx-auto px-4 sm:px-8 lg:px-12">
        {/* Desktop Horizontal Strip with Centered Short Vertical Dividers */}
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:flex lg:items-center lg:justify-between gap-y-5 gap-x-6">
          {TRUST_PILLARS.map((item, idx) => {
            const IconComponent = item.icon;
            const isLast = idx === TRUST_PILLARS.length - 1;

            return (
              <Fragment key={item.title}>
                <div className="flex items-center gap-3">
                  <IconComponent className="w-6.75 h-6.75 shrink-0" />
                  <span className="text-[14px] sm:text-[14.5px] font-medium text-[#111317] tracking-[-0.01em] leading-snug">
                    {item.title}
                  </span>
                </div>

                {!isLast && (
                  <span
                    className="hidden lg:block h-7 w-px bg-[#CEC9BE] shrink-0"
                    aria-hidden="true"
                  />
                )}
              </Fragment>
            );
          })}
        </div>
      </div>
    </div>
  );
}