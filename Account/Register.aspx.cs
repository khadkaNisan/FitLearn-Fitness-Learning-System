using System;
using FitLearn.BLL;
using FitLearn.Helpers;

namespace FitLearn.Account
{
    public partial class Register : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                AuthBLL.Register(txtName.Text, txtEmail.Text, txtPassword.Text, txtPhone.Text);
                string err = AuthBLL.Login(txtEmail.Text, txtPassword.Text);
                string url;
                if (err == null) url = "~/Member/Dashboard.aspx";
                else url = "~/Account/Login.aspx";
                Response.Redirect(url, false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
        }
    }
}
