using System;
using System.Data;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Member
{
    public partial class WorkoutPlans : System.Web.UI.Page
    {
        private int EditId { get { object o = ViewState["eid"]; return o == null ? 0 : (int)o; } set { ViewState["eid"] = value; } }
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthBLL.RequireLogin();
            if (IsPostBack) return;
            DataRow p = UserProfileDAL.GetByUser(AuthBLL.CurrentUserId);
            if (p != null) { try { ddlGoal.SelectedValue = Convert.ToString(p["FitnessGoal"]); } catch { } try { ddlLevel.SelectedValue = Convert.ToString(p["FitnessLevel"]); } catch { } }
            Bind();
        }
        private void Bind()
        {
            DataTable dt = PlanDAL.ByUser(AuthBLL.CurrentUserId);
            rptPlans.DataSource = dt; rptPlans.DataBind();
            pnlEmpty.Visible = dt.Rows.Count == 0;
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                int days, dur;
                if (!int.TryParse(txtDays.Text, out days)) days = 3;
                if (!int.TryParse(txtDur.Text, out dur)) dur = 30;
                PlanBLL.Validate(txtName.Text, days, dur);
                if (EditId == 0)
                {
                    int id = PlanDAL.Add(AuthBLL.CurrentUserId, txtName.Text.Trim(), txtDesc.Text.Trim(), ddlGoal.SelectedValue, ddlLevel.SelectedValue, days, dur, chkActive.Checked);
                    BadgeBLL.CheckAfterPlan(AuthBLL.CurrentUserId);
                    litMsg.Text = "<div class='alert alert-success'>Workout plan created successfully.</div>";
                    Response.Redirect("WorkoutPlanDetails.aspx?id=" + id, false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }
                else
                {
                    PlanBLL.Owns(AuthBLL.CurrentUserId, EditId);
                    PlanDAL.Edit(EditId, txtName.Text.Trim(), txtDesc.Text.Trim(), ddlGoal.SelectedValue, ddlLevel.SelectedValue, days, dur, chkActive.Checked);
                    litMsg.Text = "<div class='alert alert-success'>Workout plan updated.</div>";
                    EditId = 0; btnCancel.Visible = false; litForm.Text = "Create a new plan"; btnSave.Text = "Create Workout Plan";
                    txtName.Text = txtDesc.Text = "";
                    Bind();
                }
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
        }
        protected void rptPlans_Cmd(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());
            try
            {
                PlanBLL.Owns(AuthBLL.CurrentUserId, id);
                if (e.CommandName == "del") { PlanDAL.Remove(id); litMsg.Text = "<div class='alert alert-success'>Workout plan deleted.</div>"; Bind(); }
                else if (e.CommandName == "editrow")
                {
                    DataRow r = PlanDAL.ById(id);
                    EditId = id; txtName.Text = Convert.ToString(r["PlanName"]); txtDesc.Text = Convert.ToString(r["Description"]);
                    ddlGoal.SelectedValue = Convert.ToString(r["Goal"]); ddlLevel.SelectedValue = Convert.ToString(r["FitnessLevel"]);
                    txtDays.Text = Convert.ToString(r["DaysPerWeek"]); txtDur.Text = Convert.ToString(r["EstimatedDurationMinutes"]);
                    chkActive.Checked = (bool)r["IsActive"];
                    litForm.Text = "Edit plan"; btnSave.Text = "Save Changes"; btnCancel.Visible = true;
                }
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
        }
        protected void btnCancel_Click(object sender, EventArgs e) { EditId = 0; btnCancel.Visible = false; litForm.Text = "Create a new plan"; btnSave.Text = "Create Workout Plan"; txtName.Text = txtDesc.Text = ""; }
    }
}
