using System;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            litUsers.Text = StatsDAL.Count("SELECT COUNT(*) FROM Users").ToString();
            litEx.Text = StatsDAL.Count("SELECT COUNT(*) FROM Exercises").ToString();
            litMod.Text = StatsDAL.Count("SELECT COUNT(*) FROM LearningModules").ToString();
            litQuiz.Text = StatsDAL.Count("SELECT COUNT(*) FROM Quizzes").ToString();
            litPlans.Text = StatsDAL.Count("SELECT COUNT(*) FROM WorkoutPlans").ToString();
            litLogs.Text = StatsDAL.Count("SELECT COUNT(*) FROM ProgressLogs").ToString();
            gvUsers.DataSource = UserDAL.Recent(6); gvUsers.DataBind();
            gvLogs.DataSource = LogDAL.Recent(6); gvLogs.DataBind();
            gvQuiz.DataSource = QuizDAL.RecentAttempts(6); gvQuiz.DataBind();
        }
    }
}
