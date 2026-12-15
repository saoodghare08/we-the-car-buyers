"use client";

import { useState, useEffect } from "react";
import Image from "next/image";
import Link from "next/link";
import {
  Plus,
  Search,
  Pencil,
  Trash2,
  ExternalLink,
  FileText,
} from "lucide-react";
import { useAdminContext } from "@/components/admin/AdminShell";

export default function AdminBlogsListPage() {
  const { refreshOverview, showToast } = useAdminContext();
  const [posts, setPosts] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const [search, setSearch] = useState("");
  const [statusFilter, setStatusFilter] = useState("all");

  useEffect(() => {
    let cancelled = false;

    (async () => {
      try {
        const params = new URLSearchParams();
        if (search.trim()) params.set("search", search.trim());
        if (statusFilter !== "all") params.set("status", statusFilter);

        const res = await fetch(`/api/admin/blogs?${params.toString()}`, {
          credentials: "include",
        });
        const data = await res.json().catch(() => ({}));
        if (!res.ok) {
          throw new Error(data.error || "Unable to load blog posts.");
        }
        if (!cancelled) {
          setPosts(data.posts || []);
          setError("");
        }
      } catch (err) {
        if (!cancelled) setError(err.message);
      } finally {
        if (!cancelled) setLoading(false);
      }
    })();

    return () => {
      cancelled = true;
    };
  }, [search, statusFilter]);

  const handleToggleStatus = async (post) => {
    const nextStatus = post.status === "published" ? "draft" : "published";
    try {
      const res = await fetch(`/api/admin/blogs/${post.id}`, {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        credentials: "include",
        body: JSON.stringify({ ...post, status: nextStatus }),
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Update failed.");

      setPosts((prev) =>
        prev.map((p) => (p.id === post.id ? data.post : p))
      );
      await refreshOverview();
      showToast(
        nextStatus === "published"
          ? `Published "${post.title}"`
          : `Moved "${post.title}" to drafts`
      );
    } catch (err) {
      showToast(err.message, "error");
    }
  };

  const handleDelete = async (post) => {
    if (!window.confirm(`Permanently delete blog post "${post.title}"?`)) {
      return;
    }

    try {
      const res = await fetch(`/api/admin/blogs/${post.id}`, {
        method: "DELETE",
        credentials: "include",
      });
      const data = await res.json().catch(() => ({}));
      if (!res.ok) throw new Error(data.error || "Delete failed.");

      setPosts((prev) => prev.filter((p) => p.id !== post.id));
      await refreshOverview();
      showToast("Blog article deleted.");
    } catch (err) {
      showToast(err.message, "error");
    }
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
        <div>
          <span className="text-[11px] font-mono font-semibold uppercase tracking-[0.14em] text-[#9C2F2A]">
            Content & SEO
          </span>
          <h1 className="text-[26px] font-extrabold text-[#111317] tracking-tight">
            Blogs & UAE Guides
          </h1>
          <p className="text-[13px] text-[#64748B] mt-0.5">
            Write and publish UAE car-selling articles for `/blog`.
          </p>
        </div>

        <Link
          href="/admin/blogs/new"
          className="inline-flex items-center gap-2 bg-[#9C2F2A] hover:bg-[#7F231F] text-white text-[13.5px] font-bold px-5 py-2.5 rounded-xl transition-colors self-start sm:self-auto"
        >
          <Plus className="w-4 h-4" />
          <span>Write New Article</span>
        </Link>
      </div>

      {/* Filters */}
      <div className="bg-white rounded-2xl border border-[#E5E4DF] p-4 flex flex-col sm:flex-row items-stretch sm:items-center justify-between gap-3">
        <div className="flex items-center gap-1.5">
          {[
            { id: "all", label: "All Articles" },
            { id: "published", label: "Published" },
            { id: "draft", label: "Drafts" },
          ].map((tab) => (
            <button
              key={tab.id}
              type="button"
              onClick={() => setStatusFilter(tab.id)}
              className={`px-3.5 py-1.5 rounded-lg text-[12.5px] font-bold transition-colors cursor-pointer ${
                statusFilter === tab.id
                  ? "bg-[#111317] text-white"
                  : "bg-[#F8F7F5] text-[#4B5563] hover:bg-[#ECEAE4]"
              }`}
            >
              {tab.label}
            </button>
          ))}
        </div>

        <div className="relative sm:w-72">
          <Search className="w-4 h-4 text-[#64748B] absolute left-3.5 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            placeholder="Search articles..."
            className="w-full rounded-xl border border-[#DCDFE4] pl-9 pr-3.5 py-2 text-[13px] focus:outline-none focus:border-[#111317]"
          />
        </div>
      </div>

      {error && (
        <div className="rounded-xl bg-[#FEF2F2] border border-[#FECACA] px-4 py-3 text-[13px] font-medium text-[#991B1B]">
          {error}
        </div>
      )}

      <div className="bg-white rounded-2xl border border-[#E5E4DF] overflow-hidden">
        {loading ? (
          <div className="py-14 text-center text-[13.5px] text-[#64748B]">
            Loading articles...
          </div>
        ) : posts.length === 0 ? (
          <div className="py-14 px-6 text-center">
            <FileText className="w-9 h-9 text-[#94A3B8] mx-auto mb-2.5" />
            <p className="text-[14.5px] font-bold text-[#111317]">
              No blog articles found
            </p>
          </div>
        ) : (
          <div className="overflow-x-auto">
            <table className="w-full text-left border-collapse">
              <thead>
                <tr className="bg-[#F8F7F5] border-b border-[#E5E4DF] text-[11px] font-mono uppercase tracking-wider text-[#526071]">
                  <th className="py-3 px-5">Article</th>
                  <th className="py-3 px-4">Category</th>
                  <th className="py-3 px-4">Date & Read Time</th>
                  <th className="py-3 px-4">Status</th>
                  <th className="py-3 px-5 text-right">Actions</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-[#EFECE6] text-[13.5px]">
                {posts.map((post) => (
                  <tr key={post.id} className="hover:bg-[#FAF9F7]">
                    <td className="py-3.5 px-5">
                      <div className="flex items-center gap-3.5 max-w-md">
                        <div className="relative w-16 h-11 rounded-lg overflow-hidden bg-[#0B0D10] shrink-0 border border-[#E5E4DF]">
                          <Image
                            src={post.image}
                            alt={post.title}
                            fill
                            className="object-cover"
                          />
                        </div>
                        <div className="min-w-0">
                          <div className="font-extrabold text-[#111317] truncate">
                            {post.title}
                          </div>
                          <div className="text-[11.5px] font-mono text-[#64748B] truncate">
                            /blog/{post.slug}
                          </div>
                        </div>
                      </div>
                    </td>

                    <td className="py-3.5 px-4">
                      <span className="inline-block text-[12px] font-semibold bg-[#F8F7F5] border border-[#E5E4DF] px-2.5 py-1 rounded-md">
                        {post.category}
                      </span>
                    </td>

                    <td className="py-3.5 px-4 text-[12.5px] text-[#526071]">
                      <div>{post.date}</div>
                      <div className="text-[#94A3B8]">{post.readTime}</div>
                    </td>

                    <td className="py-3.5 px-4">
                      <button
                        type="button"
                        onClick={() => handleToggleStatus(post)}
                        className={`px-3 py-1 rounded-full text-[11.5px] font-bold cursor-pointer border ${
                          post.status === "published"
                            ? "bg-emerald-50 border-emerald-200 text-emerald-800"
                            : "bg-amber-50 border-amber-200 text-amber-800"
                        }`}
                        title="Click to toggle Published / Draft"
                      >
                        {post.status === "published" ? "Published" : "Draft"}
                      </button>
                    </td>

                    <td className="py-3.5 px-5 text-right">
                      <div className="inline-flex items-center gap-1.5">
                        {post.status === "published" && (
                          <Link
                            href={`/blog/${post.slug}`}
                            target="_blank"
                            rel="noopener noreferrer"
                            className="p-2 rounded-lg border border-[#E5E4DF] text-[#4B5563] hover:text-[#111317] hover:bg-[#F8F7F5]"
                            title="View live article"
                          >
                            <ExternalLink className="w-4 h-4" />
                          </Link>
                        )}
                        <Link
                          href={`/admin/blogs/${post.id}`}
                          className="p-2 rounded-lg border border-[#E5E4DF] text-[#111317] hover:bg-[#F8F7F5]"
                          title="Edit article"
                        >
                          <Pencil className="w-4 h-4" />
                        </Link>
                        <button
                          type="button"
                          onClick={() => handleDelete(post)}
                          className="p-2 rounded-lg border border-[#FECACA] text-[#DC2626] hover:bg-[#FEF2F2] cursor-pointer"
                          title="Delete article"
                        >
                          <Trash2 className="w-4 h-4" />
                        </button>
                      </div>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </div>
    </div>
  );
}
