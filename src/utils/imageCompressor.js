/**
 * Compresses and converts browser File images (e.g. heavy 5MB WhatsApp photos)
 * into lightweight `.webp` files before uploading to `/api/admin/upload`.
 */
export async function compressImageToWebp(
  file,
  { maxWidth = 1600, maxHeight = 1200, quality = 0.84 } = {}
) {
  if (typeof window === "undefined" || !file || !file.type?.startsWith("image/")) {
    return file;
  }

  // Already a small WebP (< 350 KB) — keep as-is
  if (file.type === "image/webp" && file.size < 350 * 1024) {
    return file;
  }

  return new Promise((resolve) => {
    const objectUrl = URL.createObjectURL(file);
    const img = new window.Image();

    img.onload = () => {
      URL.revokeObjectURL(objectUrl);
      try {
        let targetWidth = img.naturalWidth || img.width;
        let targetHeight = img.naturalHeight || img.height;

        if (targetWidth > maxWidth || targetHeight > maxHeight) {
          const ratio = Math.min(
            maxWidth / targetWidth,
            maxHeight / targetHeight
          );
          targetWidth = Math.max(1, Math.round(targetWidth * ratio));
          targetHeight = Math.max(1, Math.round(targetHeight * ratio));
        }

        const canvas = document.createElement("canvas");
        canvas.width = targetWidth;
        canvas.height = targetHeight;

        const ctx = canvas.getContext("2d");
        if (!ctx) {
          resolve(file);
          return;
        }

        ctx.drawImage(img, 0, 0, targetWidth, targetHeight);

        canvas.toBlob(
          (blob) => {
            if (!blob) {
              resolve(file);
              return;
            }
            const cleanBaseName = (file.name || "photo")
              .replace(/\.[^.]+$/, "")
              .slice(0, 60);
            const webpFile = new File([blob], `${cleanBaseName}.webp`, {
              type: "image/webp",
              lastModified: Date.now(),
            });
            resolve(webpFile);
          },
          "image/webp",
          quality
        );
      } catch {
        resolve(file);
      }
    };

    img.onerror = () => {
      URL.revokeObjectURL(objectUrl);
      resolve(file);
    };

    img.src = objectUrl;
  });
}

export async function uploadCompressedImages(fileList, folder = "cars") {
  const filesArray = Array.from(fileList || []);
  if (filesArray.length === 0) return [];

  const compressed = await Promise.all(
    filesArray.map((f) => compressImageToWebp(f))
  );

  const formData = new FormData();
  for (const item of compressed) {
    formData.append("files", item);
  }

  const res = await fetch(`/api/admin/upload?folder=${encodeURIComponent(folder)}`, {
    method: "POST",
    credentials: "include",
    body: formData,
  });

  const data = await res.json().catch(() => ({}));
  if (!res.ok) {
    throw new Error(data.error || "Failed to upload images.");
  }

  return Array.isArray(data.files) ? data.files : [];
}

