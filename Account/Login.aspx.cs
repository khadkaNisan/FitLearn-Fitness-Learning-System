using System;
using FitLearn.BLL;

namespace FitLearn.Account
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && AuthBLL.IsLoggedIn) { Response.Redirect("~/Member/Dashboard.aspx", false); Context.ApplicationInstance.CompleteRequest(); return; }
        }
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            string err = AuthBLL.Login(txtEmail.Text, txtPassword.Text);
            if (err == null)
            {
                string ret = Request.QueryString["returnUrl"];
                string url = "~/Member/Dashboard.aspx";
                if (!string.IsNullOrEmpty(ret) && ret.StartsWith("/", StringComparison.Ordinal)) url = ret;
                else if (AuthBLL.IsAdmin) url = "~/Admin/Dashboard.aspx";
                Response.Redirect(url, false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }
            else litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(err) + "</div>";
        }
    }
}
