import { Suspense } from "react";
import { connection } from "next/server";
import Image from "next/image";
import Link from "next/link";
import { notFound } from "next/navigation";
import { ArrowLeft, ArrowRight, Calendar, Clock } from "lucide-react";
import Navbar from "@/components/Navbar";
import Footer from "@/components/Footer";
import PageHero from "@/components/PageHero";
import PageCtaStrip from "@/components/PageCtaStrip";
import {
  getPublishedBlogs,
  getPublishedBlogBySlug,
} from "@/lib/repositories/blogsRepo";

export async function generateMetadata({ params }) {
  await connection();
  const { slug } = await params;
  const post = await getPublishedBlogBySlug(slug);
  if (!post) {
    return { title: "Article Not Found | We The Car Buyers" };
  }
  return {
    title: post.metaTitle || `${post.title} | We The Car Buyers Blog`,
    description: post.metaDescription || post.excerpt,
  };
}

async function BlogArticleBody({ params }) {
  await connection();
  const { slug } = await params;
  const post = await getPublishedBlogBySlug(slug);

  if (!post) {
    notFound();
  }

  const allPosts = await getPublishedBlogs();
  const relatedPosts = allPosts
    .filter((p) => p.slug !== post.slug)
    .slice(0, 3);

  return (
    <main className="flex-1">
      <PageHero
        eyebrow={`${post.category} • ${post.readTime}`}
        title={post.title}
        subtitle={post.excerpt}
        breadcrumbs={[
          { label: "Blogs & Industry Insights", href: "/blog" },
          { label: post.category },
        ]}
      />

      <article className="py-14 sm:py-18 bg-white border-b border-[#E6E5E1]">
        <div className="max-w-225 mx-auto px-4 sm:px-6 lg:px-8">
          <div className="flex flex-wrap items-center justify-between gap-4 pb-6 mb-8 border-b border-[#ECEBE7] text-[13px] text-[#64748B]">
            <div className="flex items-center gap-4">
              <span className="inline-flex items-center gap-1.5">
                <Calendar className="w-4 h-4 text-[#9C2F2A]" />
                {post.date}
              </span>
              <span className="inline-flex items-center gap-1.5">
                <Clock className="w-4 h-4 text-[#9C2F2A]" />
                {post.readTime}
              </span>
            </div>

            <Link
              href="/blog"
              className="inline-flex items-center gap-1.5 font-semibold text-[#111317] hover:text-[#9C2F2A]"
            >
              <ArrowLeft className="w-4 h-4" />
              <span>All Articles</span>
            </Link>
          </div>

          <div className="relative aspect-video rounded-2xl overflow-hidden border border-[#E4E3DE] mb-10 bg-[#111317]">
            <Image
              src={post.image}
              alt={post.title}
              fill
              sizes="(max-width: 900px) 100vw, 860px"
              className="object-cover"
            />
          </div>

          <div className="space-y-8">
            {post.sections.map((section, idx) => (
              <section
                key={`${section.heading || "sec"}-${idx}`}
                className="space-y-3"
              >
                {section.heading && (
                  <h2 className="text-[22px] sm:text-[25px] font-extrabold text-[#111317] tracking-tight">
                    {section.heading}
                  </h2>
                )}
                <p className="text-[15.5px] text-[#374151] leading-[1.78] whitespace-pre-line">
                  {section.body}
                </p>
              </section>
            ))}
          </div>

          {/* Inline Valuation Box */}
          <div className="mt-12 rounded-2xl bg-[#F8F7F5] border border-[#E4E3DE] p-6 sm:p-8 flex flex-col sm:flex-row sm:items-center justify-between gap-5">
            <div>
              <h3 className="text-[19px] font-extrabold text-[#111317]">
                Want to know your car&apos;s exact cash value today?
              </h3>
              <p className="text-[14px] text-[#4B5563] mt-1">
                Get a free 20-minute evaluation at our Al Quoz Car Buying Centre
                in Dubai.
              </p>
            </div>
            <Link
              href="/sell-your-car"
              className="inline-flex items-center gap-2 bg-[#9C2F2A] hover:bg-[#822420] text-white font-bold text-[14px] px-6 py-3.25 rounded-lg shrink-0 transition-colors"
            >
              <span>Value My Car</span>
              <ArrowRight className="w-4 h-4" />
            </Link>
          </div>
        </div>
      </article>

      {/* Related Articles */}
      {relatedPosts.length > 0 && (
        <section className="py-14 sm:py-16 bg-[#F8F7F5]">
          <div className="max-w-335 mx-auto px-4 sm:px-6 lg:px-8">
            <h2 className="text-[23px] font-extrabold text-[#111317] mb-6">
              More UAE Car Selling Guides
            </h2>
            <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
              {relatedPosts.map((rel) => (
                <Link
                  key={rel.slug}
                  href={`/blog/${rel.slug}`}
                  className="group rounded-xl bg-white border border-[#E4E3DE] p-5 hover:border-[#9C2F2A]/50 transition-colors flex flex-col justify-between"
                >
                  <div>
                    <span className="text-[11px] font-mono font-bold uppercase tracking-wider text-[#9C2F2A]">
                      {rel.category}
                    </span>
                    <h3 className="mt-2 text-[16.5px] font-bold text-[#111317] group-hover:text-[#9C2F2A] transition-colors">
                      {rel.title}
                    </h3>
                  </div>
                  <span className="mt-4 inline-flex items-center gap-1 text-[13px] font-semibold text-[#64748B] group-hover:text-[#9C2F2A]">
                    <span>Read Guide</span>
                    <ArrowRight className="w-3.5 h-3.5" />
                  </span>
                </Link>
              ))}
            </div>
          </div>
        </section>
      )}

      <PageCtaStrip />
    </main>
  );
}

export default function BlogArticlePage({ params }) {
  return (
    <div className="min-h-screen flex flex-col bg-white">
      <Navbar />
      <Suspense
        fallback={
          <main className="flex-1 bg-[#F8F7F5] py-24 text-center text-[14px] text-[#64748B]">
            Loading article...
          </main>
        }
      >
        <BlogArticleBody params={params} />
      </Suspense>
      <Footer />
    </div>
  );
}
