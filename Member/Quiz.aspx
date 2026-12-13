<%@ Page Title="Take Quiz" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Quiz.aspx.cs" Inherits="FitLearn.Member.QuizPage" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Take Quiz</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1><asp:Literal ID="litTitle" runat="server" /></h1>
    <p class="text-muted"><asp:Literal ID="litMeta" runat="server" /></p>
    <asp:Literal ID="litMsg" runat="server" />
    <asp:Panel ID="pnlQuiz" runat="server"><asp:Repeater ID="rptQ" runat="server" OnItemDataBound="rptQ_Bound"><ItemTemplate><div class="card-fl mb-2"><div class="pad"><p><strong><%# Eval("QuestionText") %></strong> <small>(<%# Eval("Marks") %> marks)</small></p><asp:HiddenField ID="hfQ" runat="server" Value='<%# Eval("QuestionID") %>' /><asp:HiddenField ID="hfT" runat="server" Value='<%# Eval("QuestionType") %>' /><asp:CheckBoxList ID="cbl" runat="server" CssClass="quiz-opt" /><asp:RadioButtonList ID="rbl" runat="server" CssClass="quiz-opt" /></div></div></ItemTemplate></asp:Repeater>
    <asp:Button ID="btnSubmit" runat="server" Text="Submit Quiz Answers" CssClass="btn btn-fl" OnClick="btnSubmit_Click" /></asp:Panel>
    <asp:Panel ID="pnlResult" runat="server" Visible="false" CssClass="card-fl mt-3"><div class="pad"><h2>Result</h2><p><asp:Literal ID="litResult" runat="server" /></p><a class="btn btn-outline-dark btn-sm" href="Quizzes.aspx">Back to Quizzes</a> <a class="btn btn-fl btn-sm" href="MyLearning.aspx">View History</a></div></div></asp:Panel>
</asp:Content>
