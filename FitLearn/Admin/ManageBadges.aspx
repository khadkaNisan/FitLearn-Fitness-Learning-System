<%@ Page Title="Manage Badges" Language="C#" MasterPageFile="~/Masterpages/Admin.Master" AutoEventWireup="true" CodeBehind="ManageBadges.aspx.cs" Inherits="FitLearn.Admin.ManageBadges" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Manage Badges</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Manage badges</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="admin-card"><div class="row g-2">
        <div class="col-md-3"><asp:Label runat="server" AssociatedControlID="txtName" Text="Badge name" /><asp:TextBox ID="txtName" runat="server" CssClass="form-control" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="txtDesc" Text="Description" /><asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" /></div>
        <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="txtIcon" Text="Icon" /><asp:TextBox ID="txtIcon" runat="server" CssClass="form-control" Text="trophy" /></div>
        <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="txtCrit" Text="Criteria code" /><asp:TextBox ID="txtCrit" runat="server" CssClass="form-control" /></div>
        <div class="col-md-1"><asp:Label runat="server" AssociatedControlID="chkActive" Text="Active" /><br /><asp:CheckBox ID="chkActive" runat="server" Checked="true" /></div>
    </div><p class="mt-2"><asp:Button ID="btnSave" runat="server" Text="Save Badge" CssClass="btn btn-dark" OnClick="btnSave_Click" /> <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-outline-dark" Visible="false" OnClick="btnCancel_Click" CausesValidation="false" /></p>
    <p class="text-muted"><small>Criteria codes used by the system: FIRST_LESSON, FIRST_QUIZ, QUIZ_MASTER, PLAN_BUILDER, FIRST_WORKOUT, CONSISTENT_5, MODULE_DONE, LEARNING_10, MILESTONE_20, JOURNEY.</small></p></div>
    <div class="admin-card table-wrap"><asp:GridView ID="gvBadges" runat="server" AutoGenerateColumns="false" CssClass="table table-striped" OnRowCommand="gv_Cmd" EmptyDataText="No badges."><Columns>
        <asp:BoundField DataField="BadgeName" HeaderText="Badge" /><asp:BoundField DataField="Criteria" HeaderText="Criteria" /><asp:BoundField DataField="IsActive" HeaderText="Active" />
        <asp:TemplateField HeaderText="Actions"><ItemTemplate>
            <asp:LinkButton runat="server" CommandName="editrow" CommandArgument='<%# Eval("BadgeID") %>' Text="Edit" CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" />
            <asp:LinkButton runat="server" CommandName="del" CommandArgument='<%# Eval("BadgeID") %>' Text="Delete" CssClass="btn btn-outline-danger btn-sm" CausesValidation="false" data-confirm="Delete this badge?" />
        </ItemTemplate></asp:TemplateField>
    </Columns></asp:GridView></div>
</asp:Content>
