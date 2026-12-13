<%@ Page Title="Plan Details" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="WorkoutPlanDetails.aspx.cs" Inherits="FitLearn.Member.WorkoutPlanDetails" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Plan Details</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Literal ID="litMsg" runat="server" />
    <h1><asp:Literal ID="litName" runat="server" /></h1>
    <p class="text-muted"><asp:Literal ID="litMeta" runat="server" /></p>
    <h2>Exercises in this plan</h2>
    <div class="table-wrap"><asp:GridView ID="gvItems" runat="server" AutoGenerateColumns="false" CssClass="table" OnRowCommand="gvItems_Cmd" EmptyDataText="No exercises yet. Add your first exercise below."><Columns>
        <asp:BoundField DataField="ExerciseName" HeaderText="Exercise" /><asp:BoundField DataField="Sets" HeaderText="Sets" /><asp:BoundField DataField="Repetitions" HeaderText="Reps" /><asp:BoundField DataField="DurationSeconds" HeaderText="Secs" /><asp:BoundField DataField="RestSeconds" HeaderText="Rest" />
        <asp:TemplateField HeaderText="Action"><ItemTemplate><asp:LinkButton runat="server" CommandName="del" CommandArgument='<%# Eval("PlanExerciseID") %>' Text="Remove" CssClass="btn btn-outline-danger btn-sm" CausesValidation="false" data-confirm="Remove this exercise from the plan?" /></ItemTemplate></asp:TemplateField>
    </Columns></asp:GridView></div>
    <div class="form-fl mt-3">
        <h2>Add exercise</h2>
        <div class="row g-2">
            <div class="col-md-6"><asp:Label runat="server" AssociatedControlID="ddlEx" Text="Exercise" /><asp:DropDownList ID="ddlEx" runat="server" CssClass="form-select" /></div>
            <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="txtSets" Text="Sets" /><asp:TextBox ID="txtSets" runat="server" CssClass="form-control" TextMode="Number" Text="3" /></div>
            <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="txtReps" Text="Reps" /><asp:TextBox ID="txtReps" runat="server" CssClass="form-control" TextMode="Number" Text="10" /></div>
            <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="txtRest" Text="Rest (s)" /><asp:TextBox ID="txtRest" runat="server" CssClass="form-control" TextMode="Number" Text="60" /></div>
        </div>
        <p class="mt-2"><asp:Button ID="btnAdd" runat="server" Text="Add Exercise to Plan" CssClass="btn btn-fl" OnClick="btnAdd_Click" /></p>
        <h2 class="mt-3">Recommended for you</h2>
        <asp:Repeater ID="rptRec" runat="server"><ItemTemplate><span class="badge-cat"><%# Eval("ExerciseName") %></span> </ItemTemplate></asp:Repeater>
    </div>
</asp:Content>
