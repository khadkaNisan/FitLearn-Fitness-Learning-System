using System;
using System.Data;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Admin
{
    public partial class ManageLessons : System.Web.UI.Page
    {
        private int EditId { get { object o = ViewState["eid"]; return o == null ? 0 : (int)o; } set { ViewState["eid"] = value; } }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            ddlMod.DataSource = LearnDAL.Modules(false);
            ddlMod.DataTextField = "Title"; ddlMod.DataValueField = "ModuleID"; ddlMod.DataBind();
            Bind();
        }
        private void Bind() { gvLessons.DataSource = LearnDAL.AllLessonsAdmin(); gvLessons.DataBind(); }
        protected void gv_Page(object sender, System.Web.UI.WebControls.GridViewPageEventArgs e) { gvLessons.PageIndex = e.NewPageIndex; Bind(); }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            try
            {
                int mins; int.TryParse(txtDur.Text, out mins); int s; int.TryParse(txtSort.Text, out s);
                LessonBLL.ValidateLesson(txtTitle.Text, txtContent.Text, mins);
                string video = string.IsNullOrWhiteSpace(txtVideo.Text) ? null : UploadHelper.SafeVideoUrl(txtVideo.Text);
                int mod = int.Parse(ddlMod.SelectedValue);
                if (EditId == 0) { LearnDAL.LessonAdd(mod, txtTitle.Text.Trim(), txtContent.Text.Trim(), video, s, mins, chkPub.Checked); litMsg.Text = "<div class='alert alert-success'>Lesson created.</div>"; }
                else { LearnDAL.LessonEdit(EditId, mod, txtTitle.Text.Trim(), txtContent.Text.Trim(), video, s, mins, chkPub.Checked); litMsg.Text = "<div class='alert alert-success'>Lesson updated.</div>"; EditId = 0; btnCancel.Visible = false; }
                txtTitle.Text = txtContent.Text = txtVideo.Text = ""; Bind();
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
        }
        protected void gv_Cmd(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());
            try
            {
                if (e.CommandName == "editrow") { DataRow r = LearnDAL.LessonById(id); EditId = id; ddlMod.SelectedValue = Convert.ToString(r["ModuleID"]); txtTitle.Text = Convert.ToString(r["Title"]); txtContent.Text = Convert.ToString(r["Content"]); txtVideo.Text = Convert.ToString(r["VideoUrl"]); txtSort.Text = Convert.ToString(r["SortOrder"]); txtDur.Text = Convert.ToString(r["DurationMinutes"]); chkPub.Checked = (bool)r["IsPublished"]; btnCancel.Visible = true; }
                else if (e.CommandName == "del") { LearnDAL.LessonRemove(id); litMsg.Text = "<div class='alert alert-success'>Lesson deleted.</div>"; Bind(); }
            }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>" + Server.HtmlEncode(SqlErrorHelper.FriendlyMessage(ex)) + "</div>"; }
        }
        protected void btnCancel_Click(object sender, EventArgs e) { EditId = 0; btnCancel.Visible = false; txtTitle.Text = txtContent.Text = ""; }
    }
}
