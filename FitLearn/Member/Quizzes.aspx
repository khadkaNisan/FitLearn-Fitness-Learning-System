<%@ Page Title="Quizzes" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Quizzes.aspx.cs" Inherits="FitLearn.Member.Quizzes" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Quizzes</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Self-assessment quizzes</h1>
    <div class="fl-grid"><asp:Repeater ID="rptQ" runat="server"><ItemTemplate><div class="card-fl"><div class="pad"><h5><%# Eval("Title") %></h5><p class="text-muted"><small><%# Eval("ModuleTitle") %> &middot; <%# Eval("QuestionCount") %> questions &middot; pass <%# Eval("PassingScorePercent") %>%</small></p><a class="btn btn-fl btn-sm" href='<%# "Quiz.aspx?id=" + Eval("QuizID") %>'>Start Quiz</a></div></div></ItemTemplate></asp:Repeater></div>
</asp:Content>
