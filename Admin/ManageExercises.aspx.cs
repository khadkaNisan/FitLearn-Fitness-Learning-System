using System;
using System.Data;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Admin
{
    public partial class ManageExercises : System.Web.UI.Page
    {
        private int EditId { get { object o = ViewState["eid"]; return o == null ? 0 : (int)o; } set { ViewState["eid"] = value; } }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            ddlFilterCat.DataSource = CategoryDAL.GetAll(false);
            ddlFilterCat.DataTextField = "CategoryName"; ddlFilterCat.DataValueField = "CategoryID"; ddlFilterCat.DataBind();
            ddlFilterCat.Items.Insert(0, new System.Web.UI.WebControls.ListItem("All categories", "0"));
            ddlCat.DataSource = CategoryDAL.GetAll(false);
            ddlCat.DataTextField = "CategoryName"; ddlCat.DataValueField = "CategoryID"; ddlCat.DataBind();
            if (Request.QueryString["new"] == "1") { pnlForm.Visible = true; }
            Bind();
        }
        private void Bind()
        {
            int cat = 0; int.TryParse(ddlFilterCat.SelectedValue, out cat);
            gvEx.DataSource = ExerciseDAL.GetPaged(txtQ.Text.Trim(), cat, "", "", false, gvEx.PageIndex + 1, 10);
            gvEx.DataBind();
        }
        protected void btnSearch_Click(object sender, EventArgs e) { gvEx.PageIndex = 0; Bind(); }
        protected void gvEx_Page(object sender, System.Web.UI.WebControls.GridViewPageEventArgs e) { gvEx.PageIndex = e.NewPageIndex; Bind(); }
        protected void gvEx_Cmd(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());
            if (e.CommandName == "editrow")
            {
                DataRow r = ExerciseDAL.GetById(id);
                EditId = id; pnlForm.Visible = true; litForm.Text = "Edit exercise";
                txtName.Text = Convert.ToString(r["ExerciseName"]); ddlCat.SelectedValue = Convert.ToString(r["CategoryID"]);
                ddlDiff.SelectedValue = Convert.ToString(r["DifficultyLevel"]); txtShort.Text = Convert.ToString(r["ShortDescription"]);
                txtTarget.Text = Convert.ToString(r["TargetArea"]); txtEquip.Text = Convert.ToString(r["Equipment"]);
                txtDetail.Text = Convert.ToString(r["DetailedDescription"]); txtInstr.Text = Convert.ToString(r["Instructions"]);
                txtSafety.Text = Convert.ToString(r["SafetyNotes"]); txtVideo.Text = Convert.ToString(r["VideoUrl"]);
                chkPub.Checked = (bool)r["IsPublished"];
            }
            else if (e.CommandName == "del")
            {
                try { ExerciseDAL.Remove(id); litMsg.Text = "<div class='alert alert-success'>Exercise deleted.</div>"; Bind(); }
                catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
            }
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                ExerciseBLL.Validate(txtName.Text, txtShort.Text, txtDetail.Text, ddlDiff.SelectedValue, txtTarget.Text, txtEquip.Text, txtInstr.Text, txtSafety.Text);
                string video = string.IsNullOrWhiteSpace(txtVideo.Text) ? null : UploadHelper.SafeVideoUrl(txtVideo.Text);
                string img = null;
                if (fuImg.HasFile) img = UploadHelper.SaveExerciseImage(fuImg.PostedFile, Server);
                int cat = int.Parse(ddlCat.SelectedValue);
                if (EditId == 0) { ExerciseDAL.Add(cat, txtName.Text.Trim(), txtShort.Text.Trim(), txtDetail.Text.Trim(), ddlDiff.SelectedValue, txtTarget.Text.Trim(), txtEquip.Text.Trim(), txtInstr.Text.Trim(), txtSafety.Text.Trim(), video, img, chkPub.Checked); litMsg.Text = "<div class='alert alert-success'>Exercise created.</div>"; }
                else { ExerciseDAL.Edit(EditId, cat, txtName.Text.Trim(), txtShort.Text.Trim(), txtDetail.Text.Trim(), ddlDiff.SelectedValue, txtTarget.Text.Trim(), txtEquip.Text.Trim(), txtInstr.Text.Trim(), txtSafety.Text.Trim(), video, img, chkPub.Checked); litMsg.Text = "<div class='alert alert-success'>Exercise updated.</div>"; EditId = 0; }
                pnlForm.Visible = false; Bind();
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
        }
        protected void btnCancel_Click(object sender, EventArgs e) { EditId = 0; pnlForm.Visible = false; }
    }
}
