<%@ Page Title="Workout History" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="WorkoutHistory.aspx.cs" Inherits="FitLearn.Member.WorkoutHistory" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Workout History</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Workout history</h1>
    <div class="stat-cards mb-3"><div class="stat"><div class="n"><asp:Literal ID="litCount" runat="server" /></div><div class="l">Workouts</div></div><div class="stat"><div class="n"><asp:Literal ID="litMins" runat="server" /></div><div class="l">Minutes</div></div><div class="stat"><div class="n"><asp:Literal ID="litCals" runat="server" /></div><div class="l">Calories</div></div></div>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="form-fl mb-3"><div class="row g-2">
        <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="txtFrom" Text="From" /><asp:TextBox ID="txtFrom" runat="server" CssClass="form-control" TextMode="Date" /></div>
        <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="txtTo" Text="To" /><asp:TextBox ID="txtTo" runat="server" CssClass="form-control" TextMode="Date" /></div>
        <div class="col-md-4 d-flex align-items-end"><asp:Button ID="btnFilter" runat="server" Text="Filter History" CssClass="btn btn-fl" OnClick="btnFilter_Click" CausesValidation="false" /></div>
    </div></div>
    <div class="table-wrap"><asp:GridView ID="gvLogs" runat="server" AutoGenerateColumns="false" CssClass="table table-striped" OnRowCommand="gvLogs_Cmd" EmptyDataText="No workout history yet. Log your first workout."><Columns>
        <asp:BoundField DataField="WorkoutDate" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" /><asp:BoundField DataField="PlanName" HeaderText="Plan" /><asp:BoundField DataField="DurationMinutes" HeaderText="Mins" /><asp:BoundField DataField="CaloriesBurned" HeaderText="Kcal" /><asp:BoundField DataField="Notes" HeaderText="Notes" />
        <asp:TemplateField HeaderText="Action"><ItemTemplate><asp:LinkButton runat="server" CommandName="del" CommandArgument='<%# Eval("ProgressLogID") %>' Text="Delete" CssClass="btn btn-outline-danger btn-sm" CausesValidation="false" data-confirm="Delete this workout log?" /></ItemTemplate></asp:TemplateField>
    </Columns></asp:GridView></div>
</asp:Content>
