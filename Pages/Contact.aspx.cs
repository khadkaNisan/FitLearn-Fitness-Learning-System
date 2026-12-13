using System;
using FitLearn.BLL;
using FitLearn.Helpers;

namespace FitLearn.Pages
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void btnSend_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                int? uid = AuthBLL.IsLoggedIn ? (int?)AuthBLL.CurrentUserId : null;
                FeedbackBLL.Submit(uid, txtName.Text, txtEmail.Text, txtSubject.Text, txtMessage.Text);
                litMsg.Text = "<div class='alert alert-success'>Thank you. Your feedback was received.</div>";
                txtName.Text = txtEmail.Text = txtSubject.Text = txtMessage.Text = "";
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>Could not send feedback. Please try again.</div>"; }
        }
    }
}
