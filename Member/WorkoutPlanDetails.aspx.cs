using System;
using System.Data;
using System.Web;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Member
{
    public partial class WorkoutPlanDetails : System.Web.UI.Page
    {
        private int PlanId { get { int v; int.TryParse(Request.QueryString["id"], out v); return v; } }
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthBLL.RequireLogin();
            try { PlanBLL.Owns(AuthBLL.CurrentUserId, PlanId); }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; return; }
            if (IsPostBack) return;
            Bind();
        }
        private void Bind()
        {
            DataRow r = PlanDAL.ById(PlanId);
            litName.Text = HttpUtility.HtmlEncode(Convert.ToString(r["PlanName"]));
            litMeta.Text = HttpUtility.HtmlEncode(Convert.ToString(r["Goal"]) + " - " + Convert.ToString(r["FitnessLevel"]) + " - " + r["DaysPerWeek"] + " days/week");
            gvItems.DataSource = PlanDAL.Items(PlanId); gvItems.DataBind();
            DataTable ex = ExerciseDAL.GetPaged("", 0, "", "", true, 1, 200);
            ddlEx.DataSource = ex; ddlEx.DataTextField = "ExerciseName"; ddlEx.DataValueField = "ExerciseID"; ddlEx.DataBind();
            DataRow p = UserProfileDAL.GetByUser(AuthBLL.CurrentUserId);
            string lvl = "", goal = "";
            if (p != null) { lvl = Convert.ToString(p["FitnessLevel"]); goal = Convert.ToString(p["FitnessGoal"]); }
            rptRec.DataSource = ExerciseDAL.Recommend(lvl, goal, 8); rptRec.DataBind();
        }
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                PlanBLL.Owns(AuthBLL.CurrentUserId, PlanId);
                int? sets = ParseOpt(txtSets.Text), reps = ParseOpt(txtReps.Text), rest = ParseOpt(txtRest.Text);
                PlanBLL.ValidateItem(sets, reps, null, rest);
                DataTable items = PlanDAL.Items(PlanId);
                PlanDAL.ItemAdd(PlanId, int.Parse(ddlEx.SelectedValue), items.Rows.Count + 1,
                    sets.HasValue ? (object)sets.Value : DBNull.Value, reps.HasValue ? (object)reps.Value : DBNull.Value,
                    DBNull.Value, rest.HasValue ? (object)rest.Value : DBNull.Value, null);
                litMsg.Text = "<div class='alert alert-success'>Exercise added to plan.</div>";
                Bind();
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>Could not add exercise.</div>"; }
        }
        private int? ParseOpt(string s) { int v; return int.TryParse(s, out v) ? (int?)v : null; }
        protected void gvItems_Cmd(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName != "del") return;
            try
            {
                PlanBLL.Owns(AuthBLL.CurrentUserId, PlanId);
                int itemId = int.Parse(e.CommandArgument.ToString());
                DataRow it = PlanDAL.ItemById(itemId);
                if (it == null || (int)it["WorkoutPlanID"] != PlanId) throw new ValidationException("Item not found in this plan.");
                PlanDAL.ItemRemove(itemId);
                litMsg.Text = "<div class='alert alert-success'>Exercise removed.</div>";
                Bind();
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
        }
    }
}
