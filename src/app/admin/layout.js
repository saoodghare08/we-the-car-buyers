import { Suspense } from "react";
import AdminShell from "@/components/admin/AdminShell";

export const metadata = {
  title: "Dealership Admin Portal | We The Car Buyers",
  robots: {
    index: false,
    follow: false,
  },
};

export default function AdminLayout({ children }) {
  return (
    <Suspense
      fallback={
        <div className="min-h-screen bg-[#0B0D10] flex items-center justify-center text-white text-[13.5px]">
          Loading Dealership Portal...
        </div>
      }
    >
      <AdminShell>{children}</AdminShell>
    </Suspense>
  );
}

