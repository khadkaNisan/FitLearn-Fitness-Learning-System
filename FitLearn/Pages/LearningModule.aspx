<%@ Page Title="Module" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="LearningModule.aspx.cs" Inherits="FitLearn.Pages.LearningModule" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Module</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Literal ID="litMsg" runat="server" />
    <h1><asp:Literal ID="litTitle" runat="server" /></h1>
    <p class="text-muted"><asp:Literal ID="litDesc" runat="server" /></p>
    <asp:Repeater ID="rptLessons" runat="server"><ItemTemplate><div class="card-fl mb-2"><div class="pad">
        <h5><%# Eval("Title") %> <small class="text-muted">(<%# Eval("DurationMinutes") %> min)</small></h5>
        <a class="btn btn-fl btn-sm" href='<%# "LessonDetails.aspx?id=" + Eval("LessonID") %>'>Read Lesson</a>
        <a class="btn btn-outline-dark btn-sm" href='<%# "../Member/Lesson.aspx?id=" + Eval("LessonID") %>'>Track Progress</a>
    </div></div></ItemTemplate></asp:Repeater>
    <div class="fl-sec"><h2>Module quiz</h2><asp:Repeater ID="rptQuiz" runat="server"><ItemTemplate><div class="card-fl"><div class="pad"><h5><%# Eval("Title") %></h5><a class="btn btn-outline-dark btn-sm" href='<%# "../Member/Quiz.aspx?id=" + Eval("QuizID") %>'>Take Quiz</a></div></div></ItemTemplate></asp:Repeater>
    <asp:Panel ID="pnlNoQuiz" runat="server" CssClass="empty" Visible="false">No published quiz for this module yet.</asp:Panel></div>
</asp:Content>
