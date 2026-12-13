using System;
using System.Data;
using System.Web;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Pages
{
    public partial class ExerciseDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int id; if (!int.TryParse(Request.QueryString["id"], out id)) { ShowError("Invalid exercise link."); return; }
            DataRow r = ExerciseDAL.GetById(id);
            if (r == null || !(bool)r["IsPublished"]) { ShowError("This exercise is not available."); return; }
            litName.Text = HttpUtility.HtmlEncode(Convert.ToString(r["ExerciseName"]));
            litBadges.Text = "<span class='badge-cat'>" + HttpUtility.HtmlEncode(Convert.ToString(r["CategoryName"])) + "</span> <span class='badge-green'>" + HttpUtility.HtmlEncode(Convert.ToString(r["DifficultyLevel"])) + "</span>";
            imgEx.ImageUrl = string.IsNullOrEmpty(Convert.ToString(r["ImagePath"])) ? "~/Content/assets/exercises/placeholder.svg" : Convert.ToString(r["ImagePath"]);
            imgEx.AlternateText = Convert.ToString(r["ExerciseName"]);
            litDesc.Text = Helpers.TextHelper.ToParagraphs(Convert.ToString(r["DetailedDescription"]));
            litTarget.Text = HttpUtility.HtmlEncode(Convert.ToString(r["TargetArea"]));
            litEquip.Text = HttpUtility.HtmlEncode(Convert.ToString(r["Equipment"]));
            litInstr.Text = Helpers.TextHelper.ToOrderedList(Convert.ToString(r["Instructions"]));
            litSafety.Text = Helpers.TextHelper.ToParagraphs(Convert.ToString(r["SafetyNotes"]));
            string v = Convert.ToString(r["VideoUrl"]);
            if (!string.IsNullOrWhiteSpace(v)) { lnkVideo.Visible = true; lnkVideo.NavigateUrl = v; }
            rptRel.DataSource = ExerciseDAL.Related(id, (int)r["CategoryID"]);
            rptRel.DataBind();
        }
        private void ShowError(string m) { pnlMain.Visible = false; litMsg.Text = "<div class='alert alert-warning'>" + HttpUtility.HtmlEncode(m) + "</div>"; }
    }
}
