using System;
using System.Data;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Admin
{
    public partial class ManageBadges : System.Web.UI.Page
    {
        private int EditId { get { object o = ViewState["eid"]; return o == null ? 0 : (int)o; } set { ViewState["eid"] = value; } }
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) Bind(); }
        private void Bind() { gvBadges.DataSource = BadgeDAL.All(false); gvBadges.DataBind(); }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            if (string.IsNullOrWhiteSpace(txtName.Text)) return;
            try
            {
                if (EditId == 0) { BadgeDAL.Add(txtName.Text.Trim(), txtDesc.Text.Trim(), txtIcon.Text.Trim(), txtCrit.Text.Trim(), chkActive.Checked); litMsg.Text = "<div class='alert alert-success'>Badge created.</div>"; }
                else { BadgeDAL.Edit(EditId, txtName.Text.Trim(), txtDesc.Text.Trim(), txtIcon.Text.Trim(), txtCrit.Text.Trim(), chkActive.Checked); litMsg.Text = "<div class='alert alert-success'>Badge updated.</div>"; EditId = 0; btnCancel.Visible = false; }
                txtName.Text = txtDesc.Text = txtCrit.Text = ""; Bind();
            }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
        }
        protected void gv_Cmd(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());
            try
            {
                if (e.CommandName == "editrow") { DataRow r = BadgeDAL.ById(id); EditId = id; txtName.Text = Convert.ToString(r["BadgeName"]); txtDesc.Text = Convert.ToString(r["Description"]); txtIcon.Text = Convert.ToString(r["IconClass"]); txtCrit.Text = Convert.ToString(r["Criteria"]); chkActive.Checked = (bool)r["IsActive"]; btnCancel.Visible = true; }
                else if (e.CommandName == "del") { BadgeDAL.Remove(id); litMsg.Text = "<div class='alert alert-success'>Badge deleted.</div>"; Bind(); }
            }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
        }
        protected void btnCancel_Click(object sender, EventArgs e) { EditId = 0; btnCancel.Visible = false; }
    }
}
