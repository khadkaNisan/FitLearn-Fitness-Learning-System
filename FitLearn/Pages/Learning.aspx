<%@ Page Title="Learning" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Learning.aspx.cs" Inherits="FitLearn.Pages.Learning" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Learning</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Fitness learning</h1>
    <p class="text-muted">Structured modules with short lessons and quizzes. <asp:Literal ID="litHint" runat="server" /></p>
    <div class="fl-grid"><asp:Repeater ID="rptMods" runat="server"><ItemTemplate><div class="card-fl"><div class="pad">
        <span class="badge-cat"><%# Eval("DifficultyLevel") %></span><h5><%# Eval("Title") %></h5>
        <p class="text-muted"><%# Eval("Description") %></p>
        <p><small><%# Eval("LessonCount") %> lessons &middot; <%# Eval("TotalMinutes") %> min</small></p>
        <div class="prog mb-2"><div data-w='<%# Eval("Pct") %>'></div></div>
        <a class="btn btn-fl btn-sm" href='<%# "LearningModule.aspx?id=" + Eval("ModuleID") %>'>Open Module</a>
    </div></div></ItemTemplate></asp:Repeater></div>
</asp:Content>
