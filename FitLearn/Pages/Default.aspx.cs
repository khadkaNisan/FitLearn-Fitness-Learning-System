using System;
using FitLearn.Data_Access_Layer;

namespace FitLearn.Pages
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            rptCats.DataSource = CategoryDAL.GetAll(true);
            rptCats.DataBind();
            rptEx.DataSource = ExerciseDAL.Featured(6);
            rptEx.DataBind();
            var mods = LearnDAL.Modules(true);
            // take up to 3
            if (mods.Rows.Count > 3) { var top = mods.Clone(); for (int i = 0; i < 3; i++) top.ImportRow(mods.Rows[i]); mods = top; }
            rptMod.DataSource = mods;
            rptMod.DataBind();
        }
    }
}
