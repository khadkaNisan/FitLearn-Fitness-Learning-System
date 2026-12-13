using System;
using System.Data;
using System.Web;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Pages
{
    public partial class LearningModule : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int id; if (!int.TryParse(Request.QueryString["id"], out id)) { litMsg.Text = "<div class='alert alert-warning'>Invalid module link.</div>"; return; }
            DataRow m = LearnDAL.ModuleById(id);
            if (m == null || !(bool)m["IsPublished"]) { litMsg.Text = "<div class='alert alert-warning'>Module not available.</div>"; return; }
            litTitle.Text = HttpUtility.HtmlEncode(Convert.ToString(m["Title"]));
            litDesc.Text = HttpUtility.HtmlEncode(Convert.ToString(m["Description"]));
            rptLessons.DataSource = LearnDAL.Lessons(id, true);
            rptLessons.DataBind();
            DataTable all = QuizDAL.Quizzes(true);
            DataTable mine = all.Clone();
            foreach (DataRow r in all.Rows) if (r["ModuleID"] != DBNull.Value && (int)r["ModuleID"] == id) mine.ImportRow(r);
            rptQuiz.DataSource = mine; rptQuiz.DataBind();
            pnlNoQuiz.Visible = mine.Rows.Count == 0;
        }
    }
}
