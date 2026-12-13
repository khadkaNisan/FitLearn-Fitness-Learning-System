using System;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Member
{
    public partial class Badges : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthBLL.RequireLogin();
            if (IsPostBack) return;
            var earned = BadgeDAL.ByUser(AuthBLL.CurrentUserId);
            rptEarned.DataSource = earned; rptEarned.DataBind();
            pnlNone.Visible = earned.Rows.Count == 0;
            rptAll.DataSource = BadgeDAL.All(true); rptAll.DataBind();
        }
    }
}
