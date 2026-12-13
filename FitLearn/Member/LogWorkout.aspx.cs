using System;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Member
{
    public partial class LogWorkout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthBLL.RequireLogin();
            if (IsPostBack) return;
            txtDate.Text = DateTime.UtcNow.ToString("yyyy-MM-dd");
            ddlPlan.DataSource = PlanDAL.ByUser(AuthBLL.CurrentUserId);
            ddlPlan.DataTextField = "PlanName"; ddlPlan.DataValueField = "WorkoutPlanID"; ddlPlan.DataBind();
            ddlPlan.Items.Insert(0, new System.Web.UI.WebControls.ListItem("No plan / freestyle", ""));
            string pid = Request.QueryString["planId"];
            if (!string.IsNullOrEmpty(pid)) try { ddlPlan.SelectedValue = pid; } catch { }
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                DateTime date; if (!DateTime.TryParse(txtDate.Text, out date)) throw new ValidationException("Please enter a valid date.");
                int mins; if (!int.TryParse(txtMins.Text, out mins)) throw new ValidationException("Please enter duration in minutes.");
                int c; int? cals = int.TryParse(txtCals.Text, out c) ? (int?)c : null;
                LogBLL.Validate(date, mins, cals, txtNotes.Text);
                object planId = string.IsNullOrEmpty(ddlPlan.SelectedValue) ? (object)System.DBNull.Value : int.Parse(ddlPlan.SelectedValue);
                if (planId != System.DBNull.Value) PlanBLL.Owns(AuthBLL.CurrentUserId, (int)planId); // IDOR check
                LogDAL.Add(AuthBLL.CurrentUserId, planId, date, mins, cals.HasValue ? (object)cals.Value : System.DBNull.Value, txtNotes.Text.Trim());
                var badges = BadgeBLL.CheckAfterLog(AuthBLL.CurrentUserId);
                string extra = badges.Count > 0 ? " New badge(s): " + string.Join(", ", badges) + "." : "";
                litMsg.Text = "<div class='alert alert-success'>Workout logged successfully." + Server.HtmlEncode(extra) + " <a href='WorkoutHistory.aspx'>View history</a>.</div>";
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>Could not save workout.</div>"; }
        }
    }
}
