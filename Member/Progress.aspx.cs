using System;
using System.Data;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Member
{
    public partial class Progress : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthBLL.RequireLogin();
            if (IsPostBack) return;
            int uid = AuthBLL.CurrentUserId;
            int done = LearnDAL.CompletedCount(uid), total = LearnDAL.TotalLessons();
            litLearn.Text = (total == 0 ? 0 : done * 100 / total) + "%";
            DataTable logs = LogDAL.ByUser(uid, null, null, null);
            int mins = 0; foreach (DataRow r in logs.Rows) mins += Convert.ToInt32(r["DurationMinutes"]);
            litW.Text = logs.Rows.Count.ToString(); litM.Text = mins.ToString();
            litQ.Text = Math.Round(QuizDAL.AvgPercent(uid), 1) + "%";
            litB.Text = BadgeDAL.ByUser(uid).Rows.Count.ToString();
            gvWeek.DataSource = LogDAL.Weekly(uid); gvWeek.DataBind();
            DataTable rec = logs.Clone(); for (int i = 0; i < Math.Min(8, logs.Rows.Count); i++) rec.ImportRow(logs.Rows[i]);
            gvRecent.DataSource = rec; gvRecent.DataBind();
        }
    }
}
