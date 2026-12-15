import Image from "next/image";
import newLogoImage from "../../public/images/new-logo.png";

export function BrandLogo({
  className = "",
  size = "navbar",
}) {
  const sizeClass =
    size === "footer"
      ? "h-22 w-22 sm:h-25 sm:w-25"
      : "h-14 w-14 sm:h-16 sm:w-16 lg:h-17 lg:w-17";

  return (
    <div className={`inline-flex items-center select-none ${className}`}>
      <Image
        src={newLogoImage}
        alt="We The Car Buyers Official Crest Logo"
        sizes={size === "footer" ? "100px" : "68px"}
        loading={size === "navbar" ? "eager" : "lazy"}
        className={`${sizeClass} rounded-full object-contain drop-shadow-[0_2px_6px_rgba(17,19,23,0.16)]`}
      />
    </div>
  );
}

export function UaeFlagIcon({ className = "w-5 h-3.5" }) {
  return (
    <svg
      viewBox="0 0 24 16"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      className={`rounded-xs shadow-[0_0_0_1px_rgba(0,0,0,0.08)] shrink-0 ${className}`}
      aria-label="UAE Flag"
    >
      <rect width="24" height="16" fill="#FFFFFF" />
      <rect x="6.5" y="0" width="17.5" height="5.33" fill="#00843D" />
      <rect x="6.5" y="5.33" width="17.5" height="5.33" fill="#FFFFFF" />
      <rect x="6.5" y="10.66" width="17.5" height="5.34" fill="#111317" />
      <rect x="0" y="0" width="6.5" height="16" fill="#C8102E" />
    </svg>
  );
}

export function WhatsAppIcon({ className = "w-5 h-5" }) {
  return (
    <svg
      viewBox="0 0 24 24"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      className={className}
      aria-hidden="true"
    >
      <path
        d="M12.04 2C6.58 2 2.13 6.45 2.13 11.91C2.13 13.66 2.59 15.36 3.45 16.86L2.05 22L7.3 20.62C8.75 21.41 10.38 21.83 12.04 21.83C17.5 21.83 21.95 17.38 21.95 11.92C21.95 9.27 20.92 6.78 19.05 4.91C17.18 3.03 14.69 2 12.04 2Z"
        fill="#25D366"
      />
      <path
        d="M17.16 14.38C16.88 14.24 15.5 13.56 15.25 13.47C14.99 13.37 14.81 13.33 14.62 13.61C14.43 13.89 13.9 14.52 13.73 14.71C13.57 14.89 13.4 14.92 13.12 14.78C12.84 14.64 11.94 14.34 10.87 13.39C10.04 12.65 9.48 11.73 9.31 11.45C9.15 11.17 9.29 11.02 9.44 10.88C9.56 10.75 9.72 10.55 9.86 10.39C10 10.22 10.05 10.11 10.14 9.92C10.24 9.73 10.19 9.57 10.12 9.43C10.05 9.29 9.49 7.91 9.25 7.35C9.03 6.81 8.79 6.88 8.62 6.87H8.08C7.89 6.87 7.59 6.94 7.33 7.22C7.07 7.5 6.35 8.18 6.35 9.56C6.35 10.94 7.36 12.28 7.5 12.46C7.64 12.65 9.48 15.49 12.3 16.71C12.97 17 13.49 17.17 13.9 17.3C14.57 17.51 15.18 17.48 15.67 17.41C16.21 17.33 17.34 16.73 17.57 16.07C17.81 15.42 17.81 14.86 17.74 14.74C17.67 14.62 17.44 14.52 17.16 14.38Z"
        fill="#FFFFFF"
      />
    </svg>
  );
}

export function CarValuationEmblem({ className = "w-12 h-12" }) {
  return (
    <svg
      viewBox="0 0 48 48"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      className={className}
      aria-hidden="true"
    >
      {/* Outer crimson crest circle */}
      <circle
        cx="24"
        cy="24"
        r="21"
        stroke="#9C2F2A"
        strokeWidth="1.75"
        fill="#FDF6F5"
      />
      {/* Stylized car silhouette in carbon black */}
      <path
        d="M13.5 26.5L15.8 19.5C16.3 18.2 17.5 17.3 18.9 17.3H29.1C30.5 17.3 31.7 18.2 32.2 19.5L34.5 26.5"
        stroke="#111317"
        strokeWidth="1.65"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
      <rect
        x="12"
        y="25.5"
        width="24"
        height="7.5"
        rx="2.5"
        stroke="#111317"
        strokeWidth="1.65"
        fill="#FDF6F5"
      />
      <circle cx="16.5" cy="29.2" r="1.35" fill="#9C2F2A" />
      <circle cx="31.5" cy="29.2" r="1.35" fill="#9C2F2A" />
      <path
        d="M21 29.2H27"
        stroke="#9C2F2A"
        strokeWidth="1.5"
        strokeLinecap="round"
      />
      <path
        d="M14.5 33V35C14.5 35.6 15 36 15.5 36H17.5C18 36 18.5 35.6 18.5 35V33"
        stroke="#111317"
        strokeWidth="1.65"
      />
      <path
        d="M29.5 33V35C29.5 35.6 30 36 30.5 36H32.5C33 36 33.5 35.6 33.5 35V33"
        stroke="#111317"
        strokeWidth="1.65"
      />
      {/* Top valuation check spark in brand crimson */}
      <path
        d="M21.5 13L23.3 14.8L27 11.2"
        stroke="#9C2F2A"
        strokeWidth="1.85"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
    </svg>
  );
}

export function ShieldLicensedIcon({ className = "w-7 h-7" }) {
  return (
    <svg
      viewBox="0 0 32 32"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      className={className}
      aria-hidden="true"
    >
      <path
        d="M16 3.5L6.5 7.4V15.2C6.5 21.8 10.6 27.4 16 29.2C21.4 27.4 25.5 21.8 25.5 15.2V7.4L16 3.5Z"
        stroke="#111317"
        strokeWidth="1.65"
        strokeLinejoin="round"
      />
      <path
        d="M12.2 16.2L14.9 18.9L20.2 13.6"
        stroke="#111317"
        strokeWidth="1.75"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
    </svg>
  );
}

export function CalendarEstablishedIcon({ className = "w-7 h-7" }) {
  return (
    <svg
      viewBox="0 0 32 32"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      className={className}
      aria-hidden="true"
    >
      <rect
        x="5"
        y="6.8"
        width="22"
        height="20.2"
        rx="2.6"
        stroke="#111317"
        strokeWidth="1.65"
      />
      <path d="M5 12.8H27" stroke="#111317" strokeWidth="1.65" />
      <path
        d="M11 4.2V8.5"
        stroke="#111317"
        strokeWidth="1.75"
        strokeLinecap="round"
      />
      <path
        d="M21 4.2V8.5"
        stroke="#111317"
        strokeWidth="1.75"
        strokeLinecap="round"
      />
      <circle cx="16" cy="17.5" r="1.15" fill="#111317" />
      <circle cx="21" cy="17.5" r="1.15" fill="#111317" />
      <circle cx="11" cy="22.2" r="1.15" fill="#111317" />
      <circle cx="16" cy="22.2" r="1.15" fill="#111317" />
      <circle cx="21" cy="22.2" r="1.15" fill="#111317" />
    </svg>
  );
}

export function TrustCarInspectionIcon({ className = "w-7 h-7" }) {
  return (
    <svg
      viewBox="0 0 32 32"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      className={className}
      aria-hidden="true"
    >
      {/* Cabin & windshield */}
      <path
        d="M6.8 16.2L8.9 9.8C9.3 8.6 10.4 7.8 11.7 7.8H20.3C21.6 7.8 22.7 8.6 23.1 9.8L25.2 16.2"
        stroke="#111317"
        strokeWidth="1.65"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
      {/* Side mirror ticks */}
      <path
        d="M5 14.5H7.2M24.8 14.5H27"
        stroke="#111317"
        strokeWidth="1.65"
        strokeLinecap="round"
      />
      {/* Main front bumper body */}
      <rect
        x="5"
        y="16"
        width="22"
        height="7.5"
        rx="2.3"
        stroke="#111317"
        strokeWidth="1.65"
      />
      {/* Headlights & grille */}
      <circle cx="9.3" cy="19.8" r="1.25" fill="#111317" />
      <circle cx="22.7" cy="19.8" r="1.25" fill="#111317" />
      <path
        d="M13.3 19.8H18.7"
        stroke="#111317"
        strokeWidth="1.55"
        strokeLinecap="round"
      />
      {/* Tires */}
      <path
        d="M7.2 23.5V25.8C7.2 26.3 7.6 26.7 8.1 26.7H9.9C10.4 26.7 10.8 26.3 10.8 25.8V23.5"
        stroke="#111317"
        strokeWidth="1.65"
      />
      <path
        d="M21.2 23.5V25.8C21.2 26.3 21.6 26.7 22.1 26.7H23.9C24.4 26.7 24.8 26.3 24.8 25.8V23.5"
        stroke="#111317"
        strokeWidth="1.65"
      />
    </svg>
  );
}

export function TrustHandshakeIcon({ className = "w-7 h-7" }) {
  return (
    <svg
      viewBox="0 0 34 32"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      className={className}
      aria-hidden="true"
    >
      {/* Left & right angled cuffs */}
      <path
        d="M3 14.5L8.2 9.3L12.8 13.8L7.6 19L3 14.5Z"
        stroke="#111317"
        strokeWidth="1.6"
        strokeLinejoin="round"
      />
      <path
        d="M31 14.5L25.8 9.3L21.2 13.8L26.4 19L31 14.5Z"
        stroke="#111317"
        strokeWidth="1.6"
        strokeLinejoin="round"
      />
      {/* Clasped top thumb & palm bridge */}
      <path
        d="M11.2 12.2L14.6 9.8C15.7 9 17.2 9 18.3 9.8L21.2 13.8"
        stroke="#111317"
        strokeWidth="1.6"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
      <path
        d="M20.5 11.2L16.3 14.8C15.5 15.5 14.2 15.5 13.5 14.7C12.8 14 12.9 12.8 13.7 12.1L16.5 9.6"
        stroke="#111317"
        strokeWidth="1.6"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
      {/* Interlocking fingers & lower palm */}
      <path
        d="M9.4 17.4L15.8 23.6C16.5 24.3 17.7 24.3 18.4 23.6L25 17.4"
        stroke="#111317"
        strokeWidth="1.6"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
      <path
        d="M17.2 15.2L22.6 20.4M15.2 17.2L20.6 22.4M13.2 19.2L18.4 24.1"
        stroke="#111317"
        strokeWidth="1.5"
        strokeLinecap="round"
      />
    </svg>
  );
}

export function StepDetailsDocIcon({ className = "w-8 h-8" }) {
  return (
    <svg
      viewBox="0 0 32 32"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      className={className}
      aria-hidden="true"
    >
      <path
        d="M8 4.5H19.5L24.5 9.5V26.5C24.5 27.3 23.8 28 23 28H8C7.2 28 6.5 27.3 6.5 26.5V6C6.5 5.2 7.2 4.5 8 4.5Z"
        stroke="#111317"
        strokeWidth="1.6"
        strokeLinejoin="round"
      />
      <path
        d="M19 4.5V10H24.5"
        stroke="#111317"
        strokeWidth="1.6"
        strokeLinejoin="round"
      />
      <rect
        x="10"
        y="13"
        width="3.5"
        height="3.5"
        rx="0.6"
        stroke="#9C2F2A"
        strokeWidth="1.5"
      />
      <path
        d="M16 14.8H21"
        stroke="#111317"
        strokeWidth="1.5"
        strokeLinecap="round"
      />
      <path
        d="M10 20H21"
        stroke="#111317"
        strokeWidth="1.5"
        strokeLinecap="round"
      />
      <path
        d="M10 23.5H17.5"
        stroke="#111317"
        strokeWidth="1.5"
        strokeLinecap="round"
      />
    </svg>
  );
}

export function StepCarOfferIcon({ className = "w-8 h-8" }) {
  return (
    <svg
      viewBox="0 0 32 32"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      className={className}
      aria-hidden="true"
    >
      <path
        d="M6.5 17.5L8.8 10.8C9.2 9.7 10.2 9 11.4 9H20.6C21.8 9 22.8 9.7 23.2 10.8L25.5 17.5"
        stroke="#111317"
        strokeWidth="1.6"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
      <rect
        x="5"
        y="17"
        width="22"
        height="7.5"
        rx="2.2"
        stroke="#111317"
        strokeWidth="1.6"
      />
      <circle cx="9.5" cy="20.8" r="1.25" fill="#9C2F2A" />
      <circle cx="22.5" cy="20.8" r="1.25" fill="#9C2F2A" />
      <path
        d="M13.5 20.8H18.5"
        stroke="#9C2F2A"
        strokeWidth="1.5"
        strokeLinecap="round"
      />
      <path d="M7.5 24.5V26.8H10.5V24.5" stroke="#111317" strokeWidth="1.6" />
      <path d="M21.5 24.5V26.8H24.5V24.5" stroke="#111317" strokeWidth="1.6" />
    </svg>
  );
}

export function StepHandPaidIcon({ className = "w-8 h-8" }) {
  return (
    <svg
      viewBox="0 0 32 32"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      className={className}
      aria-hidden="true"
    >
      <circle cx="18" cy="10.5" r="4.8" stroke="#9C2F2A" strokeWidth="1.6" />
      <path
        d="M18 8.2V12.8M16.5 9.6H19.2M16.5 11.4H19.2"
        stroke="#9C2F2A"
        strokeWidth="1.35"
        strokeLinecap="round"
      />
      <path
        d="M5.5 22.5L10.5 20C12 19.3 13.8 19.5 15.2 20.2L19.5 21.5C20.5 21.8 21.2 21 20.8 20.1C20.4 19.3 19.3 19 18 19H14.5"
        stroke="#111317"
        strokeWidth="1.6"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
      <path
        d="M6.5 26L12.8 25.5C15.2 25.3 17.5 24.7 19.8 23.6L25.5 20.8C26.4 20.3 26.8 19.3 26.2 18.6C25.6 18 24.5 18.1 23.6 18.6L20.5 20.3"
        stroke="#111317"
        strokeWidth="1.6"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
    </svg>
  );
}
