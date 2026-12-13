using System;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Pages
{
    public partial class Exercises : System.Web.UI.Page
    {
        private const int Size = 9;
        private int PageIndex { get { object o = ViewState["p"]; return o == null ? 1 : (int)o; } set { ViewState["p"] = value; } }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            ddlCat.DataSource = CategoryDAL.GetAll(true);
            ddlCat.DataTextField = "CategoryName"; ddlCat.DataValueField = "CategoryID"; ddlCat.DataBind();
            ddlCat.Items.Insert(0, new System.Web.UI.WebControls.ListItem("All categories", "0"));
            int c; if (int.TryParse(Request.QueryString["cat"], out c)) try { ddlCat.SelectedValue = c.ToString(); } catch { }
            Bind();
        }
        protected void btnSearch_Click(object sender, EventArgs e) { PageIndex = 1; Bind(); }
        protected void PageNav_Click(object sender, EventArgs e)
        {
            string arg = ((System.Web.UI.WebControls.Button)sender).CommandArgument;
            if (arg == "next") PageIndex++;
            else if (PageIndex > 1) PageIndex--;
            Bind();
        }
        private void Bind()
        {
            int cat = 0; int.TryParse(ddlCat.SelectedValue, out cat);
            int total = ExerciseDAL.GetPagedCount(txtK.Text.Trim(), cat, ddlDiff.SelectedValue, "", true);
            var dt = ExerciseDAL.GetPaged(txtK.Text.Trim(), cat, ddlDiff.SelectedValue, "", true, PageIndex, Size);
            rptEx.DataSource = dt; rptEx.DataBind();
            pnlEmpty.Visible = dt.Rows.Count == 0;
            int pages = Math.Max(1, (int)Math.Ceiling(total / (double)Size));
            if (PageIndex > pages) { PageIndex = pages; Bind(); return; }
            litPage.Text = "<span class='align-self-center'>Page " + PageIndex + " of " + pages + " (" + total + " exercises)</span>";
            btnPrev.Enabled = PageIndex > 1; btnNext.Enabled = PageIndex < pages;
        }
    }
}
