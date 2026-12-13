using System;
using System.Text;
using System.Web;

namespace FitLearn.Helpers
{
    /// <summary>Converts plain-text newlines (real or literal "\n") into safe HTML.</summary>
    public static class TextHelper
    {
        public static string Normalize(string text)
        {
            if (string.IsNullOrEmpty(text)) return "";
            return text.Replace("\r\n", "\n").Replace("\r", "\n").Replace("\\n", "\n");
        }

        public static string ToParagraphs(string text)
        {
            return HttpUtility.HtmlEncode(Normalize(text)).Replace("\n", "<br/>");
        }

        /// <summary>Renders "1. ... 2. ..." step text as a real ordered list.</summary>
        public static string ToOrderedList(string text)
        {
            string norm = Normalize(text);
            string[] lines = norm.Split(new[] { '\n' }, StringSplitOptions.RemoveEmptyEntries);
            StringBuilder sb = new StringBuilder();
            sb.Append("<ol class=\"fl-steps\">");
            foreach (string raw in lines)
            {
                string line = raw.Trim();
                int dot = line.IndexOf('.');
                // Strip leading "1. ", "2. " markers so the browser numbers items.
                if (dot > 0 && dot <= 3)
                {
                    bool numeric = true;
                    for (int i = 0; i < dot; i++) if (!char.IsDigit(line[i])) numeric = false;
                    if (numeric) line = line.Substring(dot + 1).Trim();
                }
                if (line.Length == 0) continue;
                sb.Append("<li>").Append(HttpUtility.HtmlEncode(line)).Append("</li>");
            }
            sb.Append("</ol>");
            return sb.ToString();
        }
    }
}
