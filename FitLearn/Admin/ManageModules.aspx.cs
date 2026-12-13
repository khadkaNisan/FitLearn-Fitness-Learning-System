using System;
using System.Data;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Admin
{
    public partial class ManageModules : System.Web.UI.Page
    {
        private int EditId { get { object o = ViewState["eid"]; return o == null ? 0 : (int)o; } set { ViewState["eid"] = value; } }
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) Bind(); }
        private void Bind() { gvMods.DataSource = LearnDAL.Modules(false); gvMods.DataBind(); }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                LessonBLL.ValidateModule(txtTitle.Text, txtDesc.Text);
                int s; int.TryParse(txtSort.Text, out s);
                if (EditId == 0) { LearnDAL.ModuleAdd(txtTitle.Text.Trim(), txtDesc.Text.Trim(), ddlDiff.SelectedValue, s, chkPub.Checked); litMsg.Text = "<div class='alert alert-success'>Module created.</div>"; }
                else { LearnDAL.ModuleEdit(EditId, txtTitle.Text.Trim(), txtDesc.Text.Trim(), ddlDiff.SelectedValue, s, chkPub.Checked); litMsg.Text = "<div class='alert alert-success'>Module updated.</div>"; EditId = 0; btnCancel.Visible = false; }
                txtTitle.Text = txtDesc.Text = ""; Bind();
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
        }
        protected void gvMods_Cmd(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());
            try
            {
                if (e.CommandName == "editrow") { DataRow r = LearnDAL.ModuleById(id); EditId = id; txtTitle.Text = Convert.ToString(r["Title"]); txtDesc.Text = Convert.ToString(r["Description"]); ddlDiff.SelectedValue = Convert.ToString(r["DifficultyLevel"]); txtSort.Text = Convert.ToString(r["SortOrder"]); chkPub.Checked = (bool)r["IsPublished"]; btnCancel.Visible = true; }
                else if (e.CommandName == "del") { LearnDAL.ModuleRemove(id); litMsg.Text = "<div class='alert alert-success'>Module deleted.</div>"; Bind(); }
            }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
        }
        protected void btnCancel_Click(object sender, EventArgs e) { EditId = 0; btnCancel.Visible = false; txtTitle.Text = txtDesc.Text = ""; }
    }
}
