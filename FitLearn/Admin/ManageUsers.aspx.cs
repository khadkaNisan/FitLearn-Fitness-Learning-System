using System;
using System.Data;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Admin
{
    public partial class ManageUsers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) Bind(); }
        private void Bind()
        {
            gvUsers.DataSource = UserBLL.Search(txtQ.Text.Trim(), gvUsers.PageIndex + 1, 10);
            gvUsers.DataBind();
        }
        protected void btnSearch_Click(object sender, EventArgs e) { gvUsers.PageIndex = 0; Bind(); }
        protected void gvUsers_Page(object sender, System.Web.UI.WebControls.GridViewPageEventArgs e) { gvUsers.PageIndex = e.NewPageIndex; Bind(); }
        protected void gvUsers_Cmd(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            try
            {
                int id = int.Parse(e.CommandArgument.ToString());
                DataRow r = UserDAL.GetById(id);
                if (r == null) throw new ValidationException("User not found.");
                if (e.CommandName == "toggle") { UserBLL.SetActive(id, !(bool)r["IsActive"], AuthBLL.CurrentUserId); litMsg.Text = "<div class='alert alert-success'>User updated.</div>"; }
                else if (e.CommandName == "unlock")
                {
                    string name = Convert.ToString(r["FullName"]);
                    if (UserBLL.IsCurrentlyLocked(r["LockoutEndUtc"]))
                    {
                        UserBLL.Unlock(id);
                        litMsg.Text = "<div class='alert alert-success'>Account unlocked for " + Server.HtmlEncode(name) + ". They can log in immediately.</div>";
                    }
                    else litMsg.Text = "<div class='alert alert-info'>" + Server.HtmlEncode(name) + " is not locked. No action was needed.</div>";
                }
                else if (e.CommandName == "role")
                {
                    string cur = Convert.ToString(r["RoleName"]);
                    string next = cur == "Admin" ? "Member" : "Admin";
                    UserBLL.SetRole(id, next, AuthBLL.CurrentUserId);
                    litMsg.Text = "<div class='alert alert-success'>" + Server.HtmlEncode(Convert.ToString(r["FullName"])) + " is now " + next + ".</div>";
                }
                Bind();
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>Update failed.</div>"; }
        }
    }
}
