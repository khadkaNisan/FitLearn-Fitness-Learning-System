using System;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Member
{
    public partial class Quizzes : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthBLL.RequireLogin();
            if (IsPostBack) return;
            rptQ.DataSource = QuizDAL.Quizzes(true);
            rptQ.DataBind();
        }
    }
}
