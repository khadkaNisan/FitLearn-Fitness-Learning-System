<%@ Page Title="Progress" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Progress.aspx.cs" Inherits="FitLearn.Member.Progress" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Progress</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>My progress</h1>
    <div class="stat-cards mb-3">
        <div class="stat"><div class="n"><asp:Literal ID="litLearn" runat="server" /></div><div class="l">Learning</div></div>
        <div class="stat"><div class="n"><asp:Literal ID="litW" runat="server" /></div><div class="l">Workouts</div></div>
        <div class="stat"><div class="n"><asp:Literal ID="litM" runat="server" /></div><div class="l">Minutes</div></div>
        <div class="stat"><div class="n"><asp:Literal ID="litQ" runat="server" /></div><div class="l">Quiz avg</div></div>
        <div class="stat"><div class="n"><asp:Literal ID="litB" runat="server" /></div><div class="l">Badges</div></div>
    </div>
    <h2>Last 7 days</h2>
    <div class="table-wrap mb-3"><asp:GridView ID="gvWeek" runat="server" AutoGenerateColumns="false" CssClass="table" EmptyDataText="No workouts in the last 7 days."><Columns><asp:BoundField DataField="D" HeaderText="Date" DataFormatString="{0:dd MMM}" /><asp:BoundField DataField="Cnt" HeaderText="Workouts" /><asp:BoundField DataField="Mins" HeaderText="Minutes" /></Columns></asp:GridView></div>
    <h2>Recent workouts</h2>
    <div class="table-wrap"><asp:GridView ID="gvRecent" runat="server" AutoGenerateColumns="false" CssClass="table" EmptyDataText="No workouts yet."><Columns><asp:BoundField DataField="WorkoutDate" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" /><asp:BoundField DataField="PlanName" HeaderText="Plan" /><asp:BoundField DataField="DurationMinutes" HeaderText="Mins" /><asp:BoundField DataField="CaloriesBurned" HeaderText="Kcal" /></Columns></asp:GridView></div>
</asp:Content>
