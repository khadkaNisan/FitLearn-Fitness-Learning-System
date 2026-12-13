using System;
using System.Data;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Pages
{
    public partial class Learning : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            DataTable dt;
            if (AuthBLL.IsLoggedIn)
            {
                dt = LearnDAL.ModulesWithProgress(AuthBLL.CurrentUserId);
                litHint.Text = "Your progress is saved automatically.";
            }
            else
            {
                dt = LearnDAL.Modules(true);
                dt.Columns.Add("CompletedLessons", typeof(int));
                litHint.Text = "<a href='../Account/Register.aspx'>Create an account to track progress</a>.";
            }
            dt.Columns.Add("Pct", typeof(int));
            foreach (DataRow r in dt.Rows)
            {
                int total = Convert.ToInt32(r["LessonCount"]); int done = 0;
                try { done = Convert.ToInt32(r["CompletedLessons"]); } catch { }
                r["Pct"] = total == 0 ? 0 : (done * 100 / total);
            }
            rptMods.DataSource = dt; rptMods.DataBind();
        }
    }
}
