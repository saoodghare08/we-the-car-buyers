import { Suspense } from "react";
import { connection } from "next/server";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import PageHero from "@/components/PageHero";
import ReviewsBoard from "@/components/ReviewsBoard";
import PageCtaStrip from "@/components/PageCtaStrip";
import { getApprovedReviews } from "@/lib/repositories/reviewsRepo";

export const metadata = {
  title: "Customer Reviews | See & Add Reviews | We The Car Buyers",
  description:
    "Hear first-hand from happy customers how We The Car Buyers has simplified buying and selling cars in Dubai and across the UAE, or share your own review.",
};

async function LiveReviewsBoard() {
  await connection();
  const reviews = await getApprovedReviews(300);
  return <ReviewsBoard initialReviews={reviews} />;
}

export default function SeeAndAddReviewsPage() {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />

      <main className="flex-1">
        <PageHero
          eyebrow="4.9 / 5 Average Seller Rating • UAE"
          title="Customer Reviews"
          subtitle="Hear first-hand from happy customers how We The Car Buyers has simplified their experience of buying and selling cars across Dubai and the UAE."
          breadcrumbs={[{ label: "Customer Reviews" }]}
        />

        <section className="py-16 sm:py-20 bg-[#F8F7F5]">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
            <Suspense fallback={<ReviewsBoard />}>
              <LiveReviewsBoard />
            </Suspense>
          </div>
        </section>

        <PageCtaStrip />
      </main>

      <Footer />
    </div>
  );
}
