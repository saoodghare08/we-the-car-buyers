import fs from "node:fs";
import path from "node:path";
import crypto from "node:crypto";
import { Router } from "express";
import multer from "multer";
import { requireAdminAuth } from "../middleware/auth.js";
import { slugifyText } from "../../src/lib/slugify.js";

const ALLOWED_MIME_TO_EXT = {
  "image/webp": ".webp",
  "image/jpeg": ".jpg",
  "image/jpg": ".jpg",
  "image/png": ".png",
  "image/avif": ".avif",
};

const VALID_FOLDERS = ["cars", "blogs", "reviews"];

export function getUploadRootDir() {
  const configured = (process.env.UPLOAD_DIR || "./uploads").trim();
  return path.resolve(process.cwd(), configured);
}

export function ensureUploadDirectories() {
  const root = getUploadRootDir();
  for (const sub of VALID_FOLDERS) {
    fs.mkdirSync(path.join(root, sub), { recursive: true });
  }
  return root;
}

export function isGenuineImageFile(filePath) {
  try {
    const fd = fs.openSync(filePath, "r");
    const buf = Buffer.alloc(16);
    const bytesRead = fs.readSync(fd, buf, 0, 16, 0);
    fs.closeSync(fd);
    if (bytesRead < 12) return false;

    // JPEG: FF D8 FF
    if (buf[0] === 0xff && buf[1] === 0xd8 && buf[2] === 0xff) {
      return true;
    }
    // PNG: 89 50 4E 47 0D 0A 1A 0A
    if (
      buf[0] === 0x89 &&
      buf[1] === 0x50 &&
      buf[2] === 0x4e &&
      buf[3] === 0x47
    ) {
      return true;
    }
    // WebP: RIFF....WEBP
    if (
      buf.subarray(0, 4).toString("ascii") === "RIFF" &&
      buf.subarray(8, 12).toString("ascii") === "WEBP"
    ) {
      return true;
    }
    // AVIF / HEIF ISO BMFF container: ....ftyp(avif|avis|mif1|msf1)
    if (buf.subarray(4, 8).toString("ascii") === "ftyp") {
      const brand = buf.subarray(8, 12).toString("ascii");
      if (["avif", "avis", "mif1", "msf1"].includes(brand)) {
        return true;
      }
    }

    return false;
  } catch {
    return false;
  }
}

export function safeUnlinkFile(filePath) {
  try {
    if (filePath && fs.existsSync(filePath)) {
      fs.unlinkSync(filePath);
    }
  } catch {
    // Ignore cleanup errors
  }
}

export function cleanupReviewUploadUrls(urls = []) {
  if (!Array.isArray(urls) || urls.length === 0) return;
  const reviewsDir = path.join(getUploadRootDir(), "reviews");

  for (const rawUrl of urls) {
    const url = String(rawUrl || "").trim();
    if (!url.startsWith("/uploads/reviews/")) continue;
    const filename = path.basename(url);
    if (!filename || filename.includes("..")) continue;
    const candidatePath = path.resolve(reviewsDir, filename);
    if (!candidatePath.startsWith(reviewsDir)) continue;
    safeUnlinkFile(candidatePath);
  }
}

function buildDiskStorage(forcedFolder = null) {
  return multer.diskStorage({
    destination(req, _file, cb) {
      try {
        const root = ensureUploadDirectories();
        const rawFolder = forcedFolder
          ? forcedFolder
          : String(req.query.folder || req.body?.folder || "cars")
              .trim()
              .toLowerCase();
        const safeFolder = VALID_FOLDERS.includes(rawFolder)
          ? rawFolder
          : "cars";
        req._uploadFolder = safeFolder;
        cb(null, path.join(root, safeFolder));
      } catch (err) {
        cb(err);
      }
    },
    filename(_req, file, cb) {
      const ext = ALLOWED_MIME_TO_EXT[file.mimetype] || ".webp";
      const baseWithoutExt = path.basename(
        file.originalname || "photo",
        path.extname(file.originalname || "")
      );
      const cleanBase =
        slugifyText(baseWithoutExt).slice(0, 50) || "customer-photo";
      const shortRand = crypto.randomBytes(4).toString("hex");
      cb(null, `${Date.now()}-${shortRand}-${cleanBase}${ext}`);
    },
  });
}

function imageFileFilter(_req, file, cb) {
  if (!ALLOWED_MIME_TO_EXT[file.mimetype]) {
    return cb(
      new Error(
        "Unsupported file format. Only WebP, JPEG, PNG, and AVIF images are allowed."
      )
    );
  }
  return cb(null, true);
}

const adminUploadMiddleware = multer({
  storage: buildDiskStorage(null),
  limits: {
    fileSize: 8 * 1024 * 1024, // 8 MB per image
    files: 15, // Up to 15 showroom gallery photos per batch
  },
  fileFilter: imageFileFilter,
});

const publicReviewUploadMiddleware = multer({
  storage: buildDiskStorage("reviews"),
  limits: {
    fileSize: 5 * 1024 * 1024, // 5 MB max per review photo (client compresses to WebP)
    files: 3, // Max 3 photos per customer review
  },
  fileFilter: imageFileFilter,
});

export function parsePublicReviewMultipart(req, res, next) {
  const contentType = String(req.headers["content-type"] || "").toLowerCase();
  if (!contentType.startsWith("multipart/form-data")) {
    return next();
  }

  publicReviewUploadMiddleware.array("images", 3)(req, res, (err) => {
    const cleanupAnySaved = () => {
      const files = Array.isArray(req.files) ? req.files : [];
      for (const f of files) safeUnlinkFile(f.path);
    };

    if (err instanceof multer.MulterError) {
      cleanupAnySaved();
      if (err.code === "LIMIT_FILE_SIZE") {
        return res
          .status(400)
          .json({ error: "Each review photo must be smaller than 5 MB." });
      }
      if (err.code === "LIMIT_FILE_COUNT" || err.code === "LIMIT_UNEXPECTED_FILE") {
        return res
          .status(400)
          .json({ error: "You can attach up to 3 photos per review." });
      }
      return res.status(400).json({ error: err.message });
    }
    if (err) {
      cleanupAnySaved();
      return res.status(400).json({ error: err.message });
    }

    const uploadedFiles = Array.isArray(req.files) ? req.files : [];
    for (const file of uploadedFiles) {
      if (!isGenuineImageFile(file.path)) {
        cleanupAnySaved();
        return res.status(400).json({
          error: "Invalid image file detected. Please upload genuine JPG, PNG, or WebP photos.",
        });
      }
    }

    return next();
  });
}

const router = Router();

router.post(
  "/",
  requireAdminAuth,
  (req, res, next) => {
    adminUploadMiddleware.array("files", 15)(req, res, (err) => {
      const cleanupAnySaved = () => {
        const files = Array.isArray(req.files) ? req.files : [];
        for (const f of files) safeUnlinkFile(f.path);
      };

      if (err instanceof multer.MulterError) {
        cleanupAnySaved();
        if (err.code === "LIMIT_FILE_SIZE") {
          return res
            .status(400)
            .json({ error: "Each image must be smaller than 8 MB." });
        }
        return res.status(400).json({ error: err.message });
      }
      if (err) {
        cleanupAnySaved();
        return res.status(400).json({ error: err.message });
      }

      const uploadedFiles = Array.isArray(req.files) ? req.files : [];
      for (const file of uploadedFiles) {
        if (!isGenuineImageFile(file.path)) {
          cleanupAnySaved();
          return res.status(400).json({
            error: "Invalid image file detected.",
          });
        }
      }

      return next();
    });
  },
  (req, res) => {
    const uploadedFiles = Array.isArray(req.files) ? req.files : [];
    if (uploadedFiles.length === 0) {
      return res.status(400).json({ error: "No image files were received." });
    }

    const folder = req._uploadFolder || "cars";
    const files = uploadedFiles.map((file) => ({
      url: `/uploads/${folder}/${file.filename}`,
      filename: file.filename,
      size: file.size,
      mimetype: file.mimetype,
    }));

    return res.status(201).json({ files });
  }
);

export default router;
