using System;
using System.Data;
using System.Web;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Pages
{
    public partial class LessonDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int id; if (!int.TryParse(Request.QueryString["id"], out id)) { litMsg.Text = "<div class='alert alert-warning'>Invalid lesson link.</div>"; return; }
            DataRow r = LearnDAL.LessonById(id);
            if (r == null || !(bool)r["IsPublished"]) { litMsg.Text = "<div class='alert alert-warning'>Lesson not available.</div>"; return; }
            litTitle.Text = HttpUtility.HtmlEncode(Convert.ToString(r["Title"]));
            litMeta.Text = HttpUtility.HtmlEncode(Convert.ToString(r["ModuleTitle"])) + " &middot; " + r["DurationMinutes"] + " min";
            litBody.Text = Helpers.TextHelper.ToParagraphs(Convert.ToString(r["Content"]));
            string v = Convert.ToString(r["VideoUrl"]);
            if (!string.IsNullOrWhiteSpace(v)) { lnkVideo.Visible = true; lnkVideo.NavigateUrl = v; }
            lnkTrack.HRef = "../Member/Lesson.aspx?id=" + id;
        }
    }
}
