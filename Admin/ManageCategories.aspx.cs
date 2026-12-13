using System;
using System.Data;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Admin
{
    public partial class ManageCategories : System.Web.UI.Page
    {
        private int EditId { get { object o = ViewState["eid"]; return o == null ? 0 : (int)o; } set { ViewState["eid"] = value; } }
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) Bind(); }
        private void Bind() { gvCats.DataSource = CategoryDAL.GetAll(false); gvCats.DataBind(); }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                CategoryBLL.Validate(txtName.Text);
                if (EditId == 0) { CategoryDAL.Add(txtName.Text.Trim(), txtDesc.Text.Trim(), chkActive.Checked); litMsg.Text = "<div class='alert alert-success'>Category created.</div>"; }
                else { CategoryDAL.Edit(EditId, txtName.Text.Trim(), txtDesc.Text.Trim(), chkActive.Checked); litMsg.Text = "<div class='alert alert-success'>Category updated.</div>"; EditId = 0; btnCancel.Visible = false; }
                txtName.Text = txtDesc.Text = ""; Bind();
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
        }
        protected void gvCats_Cmd(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());
            try
            {
                if (e.CommandName == "editrow") { DataRow r = CategoryDAL.GetById(id); EditId = id; txtName.Text = Convert.ToString(r["CategoryName"]); txtDesc.Text = Convert.ToString(r["Description"]); chkActive.Checked = (bool)r["IsActive"]; btnCancel.Visible = true; }
                else if (e.CommandName == "del") { CategoryDAL.Remove(id); litMsg.Text = "<div class='alert alert-success'>Category deleted.</div>"; Bind(); }
            }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
        }
        protected void btnCancel_Click(object sender, EventArgs e) { EditId = 0; btnCancel.Visible = false; txtName.Text = txtDesc.Text = ""; }
    }
}
