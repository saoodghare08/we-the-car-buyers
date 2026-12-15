"use client";

import { useState, useEffect } from "react";
import { useParams } from "next/navigation";
import Link from "next/link";
import BlogForm from "@/components/admin/BlogForm";

export default function EditBlogAdminPage() {
  const params = useParams();
  const blogId = params?.id;

  const [post, setPost] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  useEffect(() => {
    if (!blogId) return;
    let cancelled = false;

    (async () => {
      try {
        const res = await fetch(`/api/admin/blogs/${blogId}`, {
          credentials: "include",
        });
        const data = await res.json().catch(() => ({}));
        if (!res.ok) {
          throw new Error(data.error || "Article not found.");
        }
        if (!cancelled) setPost(data.post);
      } catch (err) {
        if (!cancelled) setError(err.message);
      } finally {
        if (!cancelled) setLoading(false);
      }
    })();

    return () => {
      cancelled = true;
    };
  }, [blogId]);

  if (loading) {
    return (
      <div className="bg-white rounded-2xl border border-[#E5E4DF] p-12 text-center text-[13.5px] text-[#64748B]">
        Loading article...
      </div>
    );
  }

  if (error || !post) {
    return (
      <div className="bg-white rounded-2xl border border-[#E5E4DF] p-8 text-center space-y-3">
        <p className="text-[15px] font-bold text-[#991B1B]">
          {error || "Article not found"}
        </p>
        <Link
          href="/admin/blogs"
          className="inline-block text-[13px] font-bold text-[#9C2F2A] hover:underline"
        >
          Return to Blogs & Guides
        </Link>
      </div>
    );
  }

  return <BlogForm mode="edit" initialPost={post} />;
}
