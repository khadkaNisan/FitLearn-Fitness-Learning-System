using System;
using System.IO;
using System.Text.RegularExpressions;
using System.Web;

namespace FitLearn.Helpers
{
    public static class UploadHelper
    {
        private static readonly string[] ImageExts = { ".jpg", ".jpeg", ".png", ".webp" };
        public static string SaveExerciseImage(HttpPostedFile file, HttpServerUtility server)
        {
            if (file == null || file.ContentLength == 0) return null;
            if (file.ContentLength > 2 * 1024 * 1024) throw new BLL.ValidationException("Image must be under 2 MB.");
            string ext = Path.GetExtension(file.FileName ?? "").ToLowerInvariant();
            bool ok = false;
            foreach (string e in ImageExts) if (e == ext) ok = true;
            if (!ok) throw new BLL.ValidationException("Only .jpg, .jpeg, .png or .webp images are allowed.");
            string name = "ex_" + Guid.NewGuid().ToString("N") + ext;
            string dir = server.MapPath("~/Content/assets/exercises/");
            Directory.CreateDirectory(dir);
            file.SaveAs(Path.Combine(dir, name));
            return "~/Content/assets/exercises/" + name;
        }
        public static string SafeVideoUrl(string url)
        {
            if (string.IsNullOrWhiteSpace(url)) return null;
            url = url.Trim();
            if (url.StartsWith("https://www.youtube.com/", StringComparison.OrdinalIgnoreCase)
                || url.StartsWith("https://youtu.be/", StringComparison.OrdinalIgnoreCase)
                || url.StartsWith("https://player.vimeo.com/", StringComparison.OrdinalIgnoreCase)) return url;
            throw new BLL.ValidationException("Video URL must be a YouTube or Vimeo link.");
        }
    }

    public static class UiHelper
    {
        public static string DifficultyClass(string d)
        {
            d = (d ?? "").ToLowerInvariant();
            if (d == "beginner") return "badge-green";
            if (d == "intermediate") return "badge-amber";
            return "badge-red";
        }
    }
}
