using System;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Admin
{
    public partial class ViewFeedback : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) Bind(); }
        private void Bind() { gvFb.DataSource = FeedbackDAL.All(); gvFb.DataBind(); }
        protected void gv_Cmd(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());
            if (e.CommandName == "read") FeedbackDAL.MarkRead(id, true);
            else if (e.CommandName == "del") FeedbackDAL.Remove(id);
            litMsg.Text = "<div class='alert alert-success'>Feedback updated.</div>";
            Bind();
        }
    }
}
