<%@ Page Title="Manage Modules" Language="C#" MasterPageFile="~/Masterpages/Admin.Master" AutoEventWireup="true" CodeBehind="ManageModules.aspx.cs" Inherits="FitLearn.Admin.ManageModules" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Manage Modules</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Manage learning modules</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="admin-card"><div class="row g-2">
        <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="txtTitle" Text="Title" /><asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtTitle" ErrorMessage="Required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="txtDesc" Text="Description" /><asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" /></div>
        <div class="col-md-1"><asp:Label runat="server" AssociatedControlID="txtSort" Text="Order" /><asp:TextBox ID="txtSort" runat="server" CssClass="form-control" Text="0" /></div>
        <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="ddlDiff" Text="Level" /><asp:DropDownList ID="ddlDiff" runat="server" CssClass="form-select"><asp:ListItem>Beginner</asp:ListItem><asp:ListItem>Intermediate</asp:ListItem><asp:ListItem>Advanced</asp:ListItem></asp:DropDownList></div>
        <div class="col-md-1"><asp:Label runat="server" AssociatedControlID="chkPub" Text="Pub" /><br /><asp:CheckBox ID="chkPub" runat="server" Checked="true" /></div>
    </div><p class="mt-2"><asp:Button ID="btnSave" runat="server" Text="Save Module" CssClass="btn btn-dark" OnClick="btnSave_Click" /> <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-outline-dark" Visible="false" OnClick="btnCancel_Click" CausesValidation="false" /></p></div>
    <div class="admin-card table-wrap"><asp:GridView ID="gvMods" runat="server" AutoGenerateColumns="false" CssClass="table table-striped" OnRowCommand="gvMods_Cmd" EmptyDataText="No modules."><Columns>
        <asp:BoundField DataField="Title" HeaderText="Title" /><asp:BoundField DataField="DifficultyLevel" HeaderText="Level" /><asp:BoundField DataField="SortOrder" HeaderText="Order" /><asp:BoundField DataField="IsPublished" HeaderText="Published" />
        <asp:TemplateField HeaderText="Actions"><ItemTemplate>
            <asp:LinkButton runat="server" CommandName="editrow" CommandArgument='<%# Eval("ModuleID") %>' Text="Edit" CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" />
            <asp:LinkButton runat="server" CommandName="del" CommandArgument='<%# Eval("ModuleID") %>' Text="Delete" CssClass="btn btn-outline-danger btn-sm" CausesValidation="false" data-confirm="Delete this module and its lessons?" />
        </ItemTemplate></asp:TemplateField>
    </Columns></asp:GridView></div>
</asp:Content>
