using System;
using FitLearn.BLL;

namespace FitLearn.Masterpages
{
    public partial class Admin : System.Web.UI.MasterPage
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            // Central RBAC: every Admin/* page inherits this check. No reliance on hidden links.
            if (!AuthBLL.IsLoggedIn || !AuthBLL.IsAdmin)
            {
                Response.Redirect("~/Account/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl), false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }
    }
}
