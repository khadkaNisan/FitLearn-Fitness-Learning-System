using System;
using FitLearn.BLL;

namespace FitLearn.Masterpages
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            bool logged = AuthBLL.IsLoggedIn;
            phGuest.Visible = !logged;
            phAuth.Visible = logged;
            phMember.Visible = logged;
            phAdminLink.Visible = logged && AuthBLL.IsAdmin;
        }
    }
}
