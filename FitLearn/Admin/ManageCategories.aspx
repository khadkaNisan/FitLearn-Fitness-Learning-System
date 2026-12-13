<%@ Page Title="Manage Categories" Language="C#" MasterPageFile="~/Masterpages/Admin.Master" AutoEventWireup="true" CodeBehind="ManageCategories.aspx.cs" Inherits="FitLearn.Admin.ManageCategories" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Manage Categories</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Manage categories</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="admin-card"><div class="row g-2">
        <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="txtName" Text="Category name" /><asp:TextBox ID="txtName" runat="server" CssClass="form-control" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="col-md-5"><asp:Label runat="server" AssociatedControlID="txtDesc" Text="Description" /><asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" /></div>
        <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="chkActive" Text="Active" /><br /><asp:CheckBox ID="chkActive" runat="server" Checked="true" /></div>
        <div class="col-md-1 d-flex align-items-end"><asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-dark" OnClick="btnSave_Click" /></div>
    </div><asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-outline-dark mt-2" Visible="false" OnClick="btnCancel_Click" CausesValidation="false" /></div>
    <div class="admin-card table-wrap"><asp:GridView ID="gvCats" runat="server" AutoGenerateColumns="false" CssClass="table table-striped" OnRowCommand="gvCats_Cmd" EmptyDataText="No categories."><Columns>
        <asp:BoundField DataField="CategoryName" HeaderText="Name" /><asp:BoundField DataField="Description" HeaderText="Description" /><asp:BoundField DataField="IsActive" HeaderText="Active" />
        <asp:TemplateField HeaderText="Actions"><ItemTemplate>
            <asp:LinkButton runat="server" CommandName="editrow" CommandArgument='<%# Eval("CategoryID") %>' Text="Edit" CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" />
            <asp:LinkButton runat="server" CommandName="del" CommandArgument='<%# Eval("CategoryID") %>' Text="Delete" CssClass="btn btn-outline-danger btn-sm" CausesValidation="false" data-confirm="Delete this category? Exercises in it will block deletion." />
        </ItemTemplate></asp:TemplateField>
    </Columns></asp:GridView></div>
</asp:Content>
