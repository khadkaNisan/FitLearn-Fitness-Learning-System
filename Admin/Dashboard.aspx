<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Masterpages/Admin.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="FitLearn.Admin.Dashboard" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Admin Dashboard</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Admin dashboard</h1>
    <div class="stat-cards mb-3">
        <div class="stat"><div class="n"><asp:Literal ID="litUsers" runat="server" /></div><div class="l">Users</div></div>
        <div class="stat"><div class="n"><asp:Literal ID="litEx" runat="server" /></div><div class="l">Exercises</div></div>
        <div class="stat"><div class="n"><asp:Literal ID="litMod" runat="server" /></div><div class="l">Modules</div></div>
        <div class="stat"><div class="n"><asp:Literal ID="litQuiz" runat="server" /></div><div class="l">Quizzes</div></div>
        <div class="stat"><div class="n"><asp:Literal ID="litPlans" runat="server" /></div><div class="l">Plans</div></div>
        <div class="stat"><div class="n"><asp:Literal ID="litLogs" runat="server" /></div><div class="l">Workouts</div></div>
    </div>
    <div class="row">
        <div class="col-md-6"><div class="admin-card"><h2>Recent registrations</h2><asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false" CssClass="table table-sm"><Columns><asp:BoundField DataField="FullName" HeaderText="Name" /><asp:BoundField DataField="Email" HeaderText="Email" /><asp:BoundField DataField="CreatedAt" HeaderText="Joined" DataFormatString="{0:dd MMM}" /></Columns></asp:GridView></div></div>
        <div class="col-md-6"><div class="admin-card"><h2>Recent workouts</h2><asp:GridView ID="gvLogs" runat="server" AutoGenerateColumns="false" CssClass="table table-sm"><Columns><asp:BoundField DataField="FullName" HeaderText="Member" /><asp:BoundField DataField="DurationMinutes" HeaderText="Mins" /><asp:BoundField DataField="CreatedAt" HeaderText="When" DataFormatString="{0:dd MMM}" /></Columns></asp:GridView></div></div>
    </div>
    <div class="admin-card"><h2>Recent quiz attempts</h2><asp:GridView ID="gvQuiz" runat="server" AutoGenerateColumns="false" CssClass="table table-sm"><Columns><asp:BoundField DataField="FullName" HeaderText="Member" /><asp:BoundField DataField="QuizTitle" HeaderText="Quiz" /><asp:BoundField DataField="Percent" HeaderText="%" /><asp:BoundField DataField="Passed" HeaderText="Pass" /></Columns></asp:GridView></div>
</asp:Content>
