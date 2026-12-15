import { Router } from "express";
import { requireAdminAuth } from "../middleware/auth.js";
import {
  getPublishedBlogs,
  getPublishedBlogBySlug,
  listAdminBlogs,
  getAdminBlogById,
  createBlog,
  updateBlog,
  deleteBlog,
} from "../../src/lib/repositories/blogsRepo.js";

export const publicBlogsRouter = Router();
export const adminBlogsRouter = Router();

// --- Public Blog Endpoints (`status = 'published'`) ---
publicBlogsRouter.get("/", async (_req, res) => {
  const posts = await getPublishedBlogs();
  return res.json({ posts });
});

publicBlogsRouter.get("/:slug", async (req, res) => {
  const post = await getPublishedBlogBySlug(req.params.slug);
  if (!post) {
    return res.status(404).json({ error: "Article not found." });
  }
  return res.json({ post });
});

// --- Admin Blog Management Endpoints (`/api/admin/blogs/*`) ---
adminBlogsRouter.use(requireAdminAuth);

adminBlogsRouter.get("/", async (req, res) => {
  const posts = await listAdminBlogs({
    search: req.query.search || "",
    status: req.query.status || "all",
  });
  return res.json({ posts });
});

adminBlogsRouter.get("/:id", async (req, res) => {
  const post = await getAdminBlogById(req.params.id);
  if (!post) {
    return res.status(404).json({ error: "Article not found." });
  }
  return res.json({ post });
});

adminBlogsRouter.post("/", async (req, res) => {
  try {
    const post = await createBlog(req.body || {});
    return res.status(201).json({ post });
  } catch (err) {
    return res.status(400).json({ error: err.message });
  }
});

adminBlogsRouter.put("/:id", async (req, res) => {
  try {
    const post = await updateBlog(req.params.id, req.body || {});
    if (!post) {
      return res.status(404).json({ error: "Article not found." });
    }
    return res.json({ post });
  } catch (err) {
    return res.status(400).json({ error: err.message });
  }
});

adminBlogsRouter.delete("/:id", async (req, res) => {
  const deleted = await deleteBlog(req.params.id);
  if (!deleted) {
    return res.status(404).json({ error: "Article not found." });
  }
  return res.json({ ok: true });
});

