using System;
using System.Data;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Account
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthBLL.RequireLogin();
            if (IsPostBack) return;
            DataRow u = UserDAL.GetById(AuthBLL.CurrentUserId);
            if (u == null) { Response.Redirect("~/Account/Login.aspx", false); Context.ApplicationInstance.CompleteRequest(); return; }
            txtName.Text = Convert.ToString(u["FullName"]);
            txtPhone.Text = Convert.ToString(u["Phone"]);
            txtEmail.Text = Convert.ToString(u["Email"]);
            DataRow p = UserProfileDAL.GetByUser(AuthBLL.CurrentUserId);
            if (p != null)
            {
                try { ddlAge.SelectedValue = Convert.ToString(p["AgeRange"]); } catch { }
                try { ddlGoal.SelectedValue = Convert.ToString(p["FitnessGoal"]); } catch { }
                try { ddlLevel.SelectedValue = Convert.ToString(p["FitnessLevel"]); } catch { }
                if (p["WeightKg"] != DBNull.Value) txtWeight.Text = Convert.ToString(p["WeightKg"]);
                if (p["HeightCm"] != DBNull.Value) txtHeight.Text = Convert.ToString(p["HeightCm"]);
            }
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try { UserBLL.UpdateProfile(AuthBLL.CurrentUserId, txtName.Text, txtPhone.Text); litMsg.Text = "<div class='alert alert-success'>Your profile was updated.</div>"; }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>Update failed.</div>"; }
        }
        protected void btnFit_Click(object sender, EventArgs e)
        {
            try { UserProfileBLL.Save(AuthBLL.CurrentUserId, ddlAge.SelectedValue, txtWeight.Text, txtHeight.Text, ddlGoal.SelectedValue, ddlLevel.SelectedValue); litMsg.Text = "<div class='alert alert-success'>Fitness profile saved.</div>"; }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>Save failed.</div>"; }
        }
        protected void btnPw_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try { UserBLL.ChangePassword(AuthBLL.CurrentUserId, txtCur.Text, txtNew.Text); litMsg.Text = "<div class='alert alert-success'>Password changed.</div>"; txtCur.Text = txtNew.Text = ""; }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>Password change failed.</div>"; }
        }
    }
}
