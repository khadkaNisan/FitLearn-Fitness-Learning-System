using System;
using System.Data;
using System.Web;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Member
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthBLL.RequireLogin();
            if (IsPostBack) return;
            int uid = AuthBLL.CurrentUserId;
            litWelcome.Text = "Welcome back, " + HttpUtility.HtmlEncode(AuthBLL.CurrentUserName);
            DataRow p = UserProfileDAL.GetByUser(uid);
            litGoal.Text = p == null ? "" : HttpUtility.HtmlEncode(Convert.ToString(p["FitnessGoal"]) + " - " + Convert.ToString(p["FitnessLevel"]));
            int done = LearnDAL.CompletedCount(uid), total = LearnDAL.TotalLessons();
            int pct = total == 0 ? 0 : done * 100 / total;
            litLearn.Text = pct + "%";
            DataTable logs = LogDAL.ByUser(uid, null, null, null);
            int mins = 0; foreach (DataRow r in logs.Rows) mins += Convert.ToInt32(r["DurationMinutes"]);
            litWorkouts.Text = logs.Rows.Count + " (" + mins + " min)";
            litQuiz.Text = Math.Round(QuizDAL.AvgPercent(uid), 1) + "%";
            DataTable badges = BadgeDAL.ByUser(uid);
            litBadges.Text = badges.Rows.Count.ToString();
            DataTable mods = LearnDAL.ModulesWithProgress(uid);
            DataTable top = mods.Clone(); for (int i = 0; i < Math.Min(3, mods.Rows.Count); i++) top.ImportRow(mods.Rows[i]);
            rptMods.DataSource = top; rptMods.DataBind();
            DataTable rl = logs.Clone(); for (int i = 0; i < Math.Min(4, logs.Rows.Count); i++) rl.ImportRow(logs.Rows[i]);
            rptLogs.DataSource = rl; rptLogs.DataBind(); pnlNoLogs.Visible = logs.Rows.Count == 0;
            DataTable plans = PlanDAL.ByUser(uid);
            rptPlans.DataSource = plans; rptPlans.DataBind(); pnlNoPlans.Visible = plans.Rows.Count == 0;
            rptBadges.DataSource = badges; rptBadges.DataBind(); pnlNoBadges.Visible = badges.Rows.Count == 0;
        }
    }
}
