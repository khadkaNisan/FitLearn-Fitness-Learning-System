using System;
using System.Data;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Member
{
    public partial class MyLearning : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthBLL.RequireLogin();
            if (IsPostBack) return;
            int uid = AuthBLL.CurrentUserId;
            int done = LearnDAL.CompletedCount(uid), total = LearnDAL.TotalLessons();
            litDone.Text = done + " / " + total;
            litPct.Text = (total == 0 ? 0 : done * 100 / total) + "%";
            litQuiz.Text = Math.Round(QuizDAL.AvgPercent(uid), 1) + "%";
            DataTable mods = LearnDAL.ModulesWithProgress(uid);
            mods.Columns.Add("Pct", typeof(int));
            foreach (DataRow r in mods.Rows) { int t = Convert.ToInt32(r["LessonCount"]), d = Convert.ToInt32(r["CompletedLessons"]); r["Pct"] = t == 0 ? 0 : d * 100 / t; }
            rptMods.DataSource = mods; rptMods.DataBind();
            gvQuiz.DataSource = QuizDAL.AttemptsByUser(uid); gvQuiz.DataBind();
        }
    }
}
