using System;
using FitLearn.BLL;

namespace FitLearn.Account
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { AuthBLL.Logout(); }
    }
}
