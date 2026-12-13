<%@ Page Title="Log Workout" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="LogWorkout.aspx.cs" Inherits="FitLearn.Member.LogWorkout" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Log Workout</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Log a workout</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="form-fl">
        <div class="row g-2">
            <div class="col-md-6"><asp:Label runat="server" AssociatedControlID="ddlPlan" Text="Workout plan (optional)" /><asp:DropDownList ID="ddlPlan" runat="server" CssClass="form-select" /></div>
            <div class="col-md-6"><asp:Label runat="server" AssociatedControlID="txtDate" Text="Workout date" /><asp:TextBox ID="txtDate" runat="server" CssClass="form-control" TextMode="Date" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtDate" ErrorMessage="Date required." CssClass="text-danger" Display="Dynamic" /></div>
            <div class="col-md-6"><asp:Label runat="server" AssociatedControlID="txtMins" Text="Duration (minutes)" /><asp:TextBox ID="txtMins" runat="server" CssClass="form-control" TextMode="Number" Text="30" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtMins" ErrorMessage="Duration required." CssClass="text-danger" Display="Dynamic" /></div>
            <div class="col-md-6"><asp:Label runat="server" AssociatedControlID="txtCals" Text="Calories burned (optional)" /><asp:TextBox ID="txtCals" runat="server" CssClass="form-control" TextMode="Number" /></div>
            <div class="col-12"><asp:Label runat="server" AssociatedControlID="txtNotes" Text="Notes" /><asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="How did it feel? What did you do?" /></div>
        </div>
        <p class="mt-2"><asp:Button ID="btnSave" runat="server" Text="Save Workout Log" CssClass="btn btn-fl" OnClick="btnSave_Click" /></p>
    </div>
</asp:Content>
