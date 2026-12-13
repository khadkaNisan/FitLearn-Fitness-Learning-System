using System;
using System.Data;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Admin
{
    public partial class ManageQuizzes : System.Web.UI.Page
    {
        private int EditQuiz { get { object o = ViewState["eq"]; return o == null ? 0 : (int)o; } set { ViewState["eq"] = value; } }
        private int SelQuiz { get { object o = ViewState["sq"]; return o == null ? 0 : (int)o; } set { ViewState["sq"] = value; } }
        private int SelQ { get { object o = ViewState["sqq"]; return o == null ? 0 : (int)o; } set { ViewState["sqq"] = value; } }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            ddlMod.DataSource = LearnDAL.Modules(false);
            ddlMod.DataTextField = "Title"; ddlMod.DataValueField = "ModuleID"; ddlMod.DataBind();
            ddlMod.Items.Insert(0, new System.Web.UI.WebControls.ListItem("No module", ""));
            BindQuiz();
        }
        private void BindQuiz() { gvQuiz.DataSource = QuizDAL.Quizzes(false); gvQuiz.DataBind(); }
        private void BindQ() { gvQ.DataSource = QuizDAL.Questions(SelQuiz); gvQ.DataBind(); }
        private void BindO() { gvO.DataSource = QuizDAL.Options(SelQ); gvO.DataBind(); }
        protected void btnSaveQuiz_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                int pass; int.TryParse(txtPass.Text, out pass);
                QuizBLL.ValidateQuiz(txtTitle.Text, pass);
                int? mod = string.IsNullOrEmpty(ddlMod.SelectedValue) ? (int?)null : int.Parse(ddlMod.SelectedValue);
                if (EditQuiz == 0) { QuizDAL.QuizAdd(mod, txtTitle.Text.Trim(), txtDesc.Text.Trim(), pass, chkPub.Checked); litMsg.Text = "<div class='alert alert-success'>Quiz created.</div>"; }
                else { QuizDAL.QuizEdit(EditQuiz, mod, txtTitle.Text.Trim(), txtDesc.Text.Trim(), pass, chkPub.Checked); litMsg.Text = "<div class='alert alert-success'>Quiz updated.</div>"; EditQuiz = 0; btnCancelQuiz.Visible = false; }
                txtTitle.Text = txtDesc.Text = ""; BindQuiz();
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
        }
        protected void btnCancelQuiz_Click(object sender, EventArgs e) { EditQuiz = 0; btnCancelQuiz.Visible = false; txtTitle.Text = txtDesc.Text = ""; }
        protected void gvQuiz_Cmd(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());
            if (e.CommandName == "editrow") { DataRow r = QuizDAL.QuizById(id); EditQuiz = id; txtTitle.Text = Convert.ToString(r["Title"]); txtDesc.Text = Convert.ToString(r["Description"]); txtPass.Text = Convert.ToString(r["PassingScorePercent"]); chkPub.Checked = (bool)r["IsPublished"]; if (r["ModuleID"] != DBNull.Value) ddlMod.SelectedValue = Convert.ToString(r["ModuleID"]); btnCancelQuiz.Visible = true; }
            else if (e.CommandName == "del") { QuizDAL.QuizRemove(id); litMsg.Text = "<div class='alert alert-success'>Quiz deleted.</div>"; BindQuiz(); }
            else if (e.CommandName == "qs") { SelQuiz = id; DataRow r = QuizDAL.QuizById(id); litQName.Text = Server.HtmlEncode(Convert.ToString(r["Title"])); pnlQ.Visible = true; BindQ(); }
        }
        protected void btnAddQ_Click(object sender, EventArgs e)
        {
            if (SelQuiz == 0 || !Page.IsValid) return;
            try
            {
                int marks; int.TryParse(txtMarks.Text, out marks);
                QuizBLL.ValidateQuestion(txtQText.Text, marks);
                DataTable qs = QuizDAL.Questions(SelQuiz);
                int qid = QuizDAL.QuestionAdd(SelQuiz, txtQText.Text.Trim(), ddlQType.SelectedValue, marks, qs.Rows.Count + 1);
                if (ddlQType.SelectedValue == "TrueFalse")
                {
                    QuizDAL.OptionAdd(qid, "True", false, 1);
                    QuizDAL.OptionAdd(qid, "False", false, 2);
                }
                txtQText.Text = ""; BindQ();
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
        }
        protected void gvQ_Cmd(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());
            if (e.CommandName == "del") { QuizDAL.QuestionRemove(id); BindQ(); }
            else if (e.CommandName == "opts") { SelQ = id; pnlO.Visible = true; BindO(); }
        }
        protected void btnAddOpt_Click(object sender, EventArgs e)
        {
            if (SelQ == 0 || string.IsNullOrWhiteSpace(txtOpt.Text)) return;
            DataTable o = QuizDAL.Options(SelQ);
            QuizDAL.OptionAdd(SelQ, txtOpt.Text.Trim(), chkCorrect.Checked, o.Rows.Count + 1);
            txtOpt.Text = ""; chkCorrect.Checked = false; BindO();
        }
        protected void gvO_Cmd(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());
            if (e.CommandName == "del") QuizDAL.OptionRemove(id);
            else if (e.CommandName == "toggle")
            {
                DataTable o = QuizDAL.Options(SelQ);
                foreach (DataRow r in o.Rows) if ((int)r["OptionID"] == id) QuizDAL.OptionSetCorrect(id, !(bool)r["IsCorrect"]);
            }
            BindO();
        }
    }
}
