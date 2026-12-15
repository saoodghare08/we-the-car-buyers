import { Suspense } from "react";
import { connection } from "next/server";
import Image from "next/image";
import Link from "next/link";
import { ArrowRight, Calendar, Clock } from "lucide-react";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import PageHero from "@/components/PageHero";
import PageCtaStrip from "@/components/PageCtaStrip";
import { getPublishedBlogs } from "@/lib/repositories/blogsRepo";

export const metadata = {
  title:
    "Car Selling Tips Dubai | Blogs & Industry Insights | We The Car Buyers",
  description:
    "Practical UAE car selling guides, RTA transfer checklists, bank loan clearance walkthroughs, and Dubai resale value insights from We The Car Buyers.",
};

async function LiveBlogArticlesGrid() {
  await connection();
  const posts = await getPublishedBlogs();
  const [featuredPost, ...remainingPosts] = posts;

  if (!featuredPost) {
    return (
      <div className="rounded-2xl bg-white border border-[#E4E3DE] py-16 px-6 text-center">
        <p className="text-[15px] font-bold text-[#111317]">
          New UAE automotive guides coming soon.
        </p>
      </div>
    );
  }

  return (
    <div className="space-y-12">
      {/* Featured Lead Article */}
      <Link
        href={`/blog/${featuredPost.slug}`}
        className="group rounded-2xl bg-white border border-[#E4E3DE] overflow-hidden shadow-[0_10px_30px_-10px_rgba(17,19,23,0.08)] hover:border-[#9C2F2A]/50 transition-all grid grid-cols-1 lg:grid-cols-12"
      >
        <div className="lg:col-span-6 relative aspect-16/10 lg:aspect-auto lg:min-h-80 overflow-hidden bg-[#111317]">
          <Image
            src={featuredPost.image}
            alt={featuredPost.title}
            fill
            sizes="(max-width: 1024px) 100vw, 50vw"
            className="object-cover group-hover:scale-[1.03] transition-transform duration-300"
          />
        </div>
        <div className="lg:col-span-6 p-6 sm:p-9 lg:p-11 flex flex-col justify-between">
          <div>
            <div className="flex flex-wrap items-center gap-3 text-[12px] text-[#64748B]">
              <span className="px-2.5 py-1 rounded-md bg-[#FDF6F5] border border-[#9C2F2A]/20 text-[#9C2F2A] font-mono font-bold uppercase tracking-wider text-[11px]">
                {featuredPost.category}
              </span>
              <span className="inline-flex items-center gap-1">
                <Calendar className="w-3.5 h-3.5" />
                {featuredPost.date}
              </span>
              <span className="inline-flex items-center gap-1">
                <Clock className="w-3.5 h-3.5" />
                {featuredPost.readTime}
              </span>
            </div>

            <h2 className="mt-4 text-[24px] sm:text-[29px] font-extrabold text-[#111317] group-hover:text-[#9C2F2A] transition-colors leading-tight tracking-tight">
              {featuredPost.title}
            </h2>

            <p className="mt-3 text-[15px] text-[#4B5563] leading-relaxed">
              {featuredPost.excerpt}
            </p>
          </div>

          <div className="mt-6 pt-4 border-t border-[#ECEBE7] inline-flex items-center gap-2 text-[14px] font-bold text-[#9C2F2A]">
            <span>Read Full Guide</span>
            <ArrowRight className="w-4 h-4 group-hover:translate-x-1 transition-transform" />
          </div>
        </div>
      </Link>

      {/* Remaining Articles Grid */}
      {remainingPosts.length > 0 && (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {remainingPosts.map((post) => (
            <Link
              key={post.slug}
              href={`/blog/${post.slug}`}
              className="group rounded-2xl bg-white border border-[#E4E3DE] overflow-hidden shadow-[0_6px_22px_-8px_rgba(17,19,23,0.06)] hover:border-[#9C2F2A]/45 hover:-translate-y-0.5 transition-all flex flex-col"
            >
              <div className="relative aspect-16/10 overflow-hidden bg-[#111317]">
                <Image
                  src={post.image}
                  alt={post.title}
                  fill
                  sizes="(max-width: 768px) 100vw, 33vw"
                  className="object-cover group-hover:scale-[1.03] transition-transform duration-300"
                />
                <span className="absolute top-3 left-3 px-2.5 py-1 rounded-md bg-[#111317]/88 text-white text-[11px] font-mono font-semibold">
                  {post.category}
                </span>
              </div>

              <div className="p-6 flex-1 flex flex-col justify-between">
                <div>
                  <div className="flex items-center gap-3 text-[12px] text-[#64748B]">
                    <span>{post.date}</span>
                    <span>•</span>
                    <span>{post.readTime}</span>
                  </div>

                  <h3 className="mt-2.5 text-[18px] font-bold text-[#111317] group-hover:text-[#9C2F2A] transition-colors leading-snug">
                    {post.title}
                  </h3>

                  <p className="mt-2 text-[13.5px] text-[#4B5563] leading-relaxed">
                    {post.excerpt}
                  </p>
                </div>

                <div className="mt-5 pt-3.5 border-t border-[#F0EFEA] inline-flex items-center gap-1.5 text-[13px] font-bold text-[#111317] group-hover:text-[#9C2F2A] transition-colors">
                  <span>Read Article</span>
                  <ArrowRight className="w-3.75 h-3.75 group-hover:translate-x-0.5 transition-transform" />
                </div>
              </div>
            </Link>
          ))}
        </div>
      )}
    </div>
  );
}

export default function BlogIndexPage() {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />

      <main className="flex-1">
        <PageHero
          eyebrow="UAE Automotive Guides & Market Intelligence"
          title="Blogs & Industry Insights"
          subtitle="Expert advice on getting the highest cash value for your car in Dubai, settling active bank loans, preparing RTA documents, and avoiding private-sale scams."
          breadcrumbs={[{ label: "Blogs & Industry Insights" }]}
        />

        <section className="py-16 sm:py-20 bg-[#F8F7F5]">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
            <Suspense
              fallback={
                <div className="rounded-2xl bg-white border border-[#E4E3DE] py-16 text-center text-[14px] text-[#64748B]">
                  Loading UAE automotive guides...
                </div>
              }
            >
              <LiveBlogArticlesGrid />
            </Suspense>
          </div>
        </section>

        <PageCtaStrip />
      </main>

      <Footer />
    </div>
  );
}
