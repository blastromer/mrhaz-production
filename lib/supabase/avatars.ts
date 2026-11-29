import { createClient } from "@/lib/supabase/client";

const MAX_BYTES = 5 * 1024 * 1024;
const ALLOWED_TYPES = new Set(["image/jpeg", "image/png", "image/webp", "image/gif"]);

function extensionFor(file: File) {
  if (file.type === "image/png") return "png";
  if (file.type === "image/webp") return "webp";
  if (file.type === "image/gif") return "gif";
  return "jpg";
}

export async function uploadAvatar(file: File): Promise<{ publicUrl: string } | { error: string }> {
  if (!ALLOWED_TYPES.has(file.type)) {
    return { error: "Profile photo must be a JPG, PNG, WebP, or GIF." };
  }
  if (file.size > MAX_BYTES) {
    return { error: "Profile photo must be 5MB or smaller." };
  }

  const supabase = createClient();
  const {
    data: { user },
    error: userError,
  } = await supabase.auth.getUser();

  if (userError || !user) {
    return { error: "You must be signed in to upload a photo." };
  }

  const path = `${user.id}/avatar.${extensionFor(file)}`;

  const { error: uploadError } = await supabase.storage.from("avatars").upload(path, file, {
    upsert: true,
    cacheControl: "3600",
    contentType: file.type,
  });

  if (uploadError) {
    return { error: uploadError.message || "Unable to upload profile photo." };
  }

  const {
    data: { publicUrl },
  } = supabase.storage.from("avatars").getPublicUrl(path);

  // Bust CDN/browser cache after overwrite
  const versionedUrl = `${publicUrl}?v=${Date.now()}`;

  const { error: profileError } = await supabase
    .from("profiles")
    .update({ avatar_url: versionedUrl })
    .eq("id", user.id);

  if (profileError) {
    return { error: profileError.message || "Photo uploaded, but profile update failed." };
  }

  return { publicUrl: versionedUrl };
}
