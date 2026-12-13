using System;
using System.Data;
using System.Web;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Member
{
    public partial class LessonPage : System.Web.UI.Page
    {
        private int LessonId { get { int v; int.TryParse(Request.QueryString["id"], out v); return v; } }
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthBLL.RequireLogin();
            if (IsPostBack) return;
            DataRow r = LearnDAL.LessonById(LessonId);
            if (r == null || !(bool)r["IsPublished"]) { litMsg.Text = "<div class='alert alert-warning'>Lesson not available.</div>"; btnComplete.Visible = false; return; }
            litTitle.Text = HttpUtility.HtmlEncode(Convert.ToString(r["Title"]));
            litMeta.Text = HttpUtility.HtmlEncode(Convert.ToString(r["ModuleTitle"])) + " - " + r["DurationMinutes"] + " min";
            litBody.Text = Helpers.TextHelper.ToParagraphs(Convert.ToString(r["Content"]));
            if (LearnDAL.IsComplete(AuthBLL.CurrentUserId, LessonId)) { btnComplete.Enabled = false; btnComplete.Text = "Lesson Completed"; }
        }
        protected void btnComplete_Click(object sender, EventArgs e)
        {
            try
            {
                LessonBLL.CompleteLesson(AuthBLL.CurrentUserId, LessonId);
                litMsg.Text = "<div class='alert alert-success'>Lesson marked complete. Keep going!</div>";
                btnComplete.Enabled = false; btnComplete.Text = "Lesson Completed";
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>Could not save progress.</div>"; }
        }
    }
}
