using System;
using System.Data;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Member
{
    public partial class WorkoutHistory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthBLL.RequireLogin();
            if (IsPostBack) return;
            Bind();
        }
        protected void btnFilter_Click(object sender, EventArgs e) { Bind(); }
        private void Bind()
        {
            object from = string.IsNullOrEmpty(txtFrom.Text) ? null : (object)DateTime.Parse(txtFrom.Text);
            object to = string.IsNullOrEmpty(txtTo.Text) ? null : (object)DateTime.Parse(txtTo.Text);
            DataTable dt = LogDAL.ByUser(AuthBLL.CurrentUserId, from, to, null);
            gvLogs.DataSource = dt; gvLogs.DataBind();
            int mins = 0, cals = 0;
            foreach (DataRow r in dt.Rows) { mins += Convert.ToInt32(r["DurationMinutes"]); if (r["CaloriesBurned"] != DBNull.Value) cals += Convert.ToInt32(r["CaloriesBurned"]); }
            litCount.Text = dt.Rows.Count.ToString(); litMins.Text = mins.ToString(); litCals.Text = cals.ToString();
        }
        protected void gvLogs_Cmd(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName != "del") return;
            int id = int.Parse(e.CommandArgument.ToString());
            DataRow r = LogDAL.ById(id);
            if (r == null || (int)r["UserID"] != AuthBLL.CurrentUserId) { litMsg.Text = "<div class='alert alert-warning'>You cannot delete that record.</div>"; return; } // IDOR
            LogDAL.Remove(id);
            litMsg.Text = "<div class='alert alert-success'>Workout log deleted.</div>";
            Bind();
        }
    }
}
