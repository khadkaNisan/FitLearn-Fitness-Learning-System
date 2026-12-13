using System;
using System.Collections.Generic;
using System.Data;
using System.Web;
using System.Web.UI.WebControls;
using FitLearn.BLL;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.Member
{
    public partial class QuizPage : System.Web.UI.Page
    {
        private int QuizId { get { int v; int.TryParse(Request.QueryString["id"], out v); return v; } }
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthBLL.RequireLogin();
            if (IsPostBack) return;
            DataRow q = QuizDAL.QuizById(QuizId);
            if (q == null || !(bool)q["IsPublished"]) { litMsg.Text = "<div class='alert alert-warning'>Quiz not available.</div>"; pnlQuiz.Visible = false; return; }
            litTitle.Text = HttpUtility.HtmlEncode(Convert.ToString(q["Title"]));
            litMeta.Text = "Pass mark: " + q["PassingScorePercent"] + "%";
            rptQ.DataSource = QuizDAL.Questions(QuizId);
            rptQ.DataBind();
        }
        protected void rptQ_Bound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem) return;
            DataRowView row = (DataRowView)e.Item.DataItem;
            int qid = (int)row["QuestionID"];
            string type = Convert.ToString(row["QuestionType"]);
            DataTable opts = QuizDAL.Options(qid);
            CheckBoxList cbl = (CheckBoxList)e.Item.FindControl("cbl");
            RadioButtonList rbl = (RadioButtonList)e.Item.FindControl("rbl");
            if (type == "MultipleChoice")
            {
                rbl.Visible = false;
                foreach (DataRow o in opts.Rows) cbl.Items.Add(new ListItem(Convert.ToString(o["OptionText"]), Convert.ToString(o["OptionID"])));
            }
            else
            {
                cbl.Visible = false;
                foreach (DataRow o in opts.Rows) rbl.Items.Add(new ListItem(Convert.ToString(o["OptionText"]), Convert.ToString(o["OptionID"])));
            }
        }
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                var answers = new Dictionary<int, List<int>>();
                foreach (RepeaterItem item in rptQ.Items)
                {
                    int qid = int.Parse(((HiddenField)item.FindControl("hfQ")).Value);
                    string type = ((HiddenField)item.FindControl("hfT")).Value;
                    var list = new List<int>();
                    if (type == "MultipleChoice")
                    {
                        CheckBoxList cbl = (CheckBoxList)item.FindControl("cbl");
                        foreach (ListItem li in cbl.Items) if (li.Selected) list.Add(int.Parse(li.Value));
                    }
                    else
                    {
                        RadioButtonList rbl = (RadioButtonList)item.FindControl("rbl");
                        if (!string.IsNullOrEmpty(rbl.SelectedValue)) list.Add(int.Parse(rbl.SelectedValue));
                    }
                    answers[qid] = list;
                }
                QuizResult r = QuizBLL.Grade(QuizId, AuthBLL.CurrentUserId, answers);
                pnlQuiz.Visible = false; pnlResult.Visible = true;
                string badgeTxt = r.NewBadges.Count > 0 ? "<br/>New badge(s): " + HttpUtility.HtmlEncode(string.Join(", ", r.NewBadges)) : "";
                litResult.Text = (r.Passed ? "Passed! " : "Not passed yet - keep practising. ") + "Score: " + r.Score + "/" + r.MaxScore + " (" + r.Percent + "%)" + badgeTxt;
            }
            catch (ValidationException vex) { litMsg.Text = "<div class='alert alert-warning'>" + Server.HtmlEncode(vex.Message) + "</div>"; }
            catch (Exception ex) { ErrorLogger.Log(ex); litMsg.Text = "<div class='alert alert-danger'>Could not grade quiz.</div>"; }
        }
    }
}
