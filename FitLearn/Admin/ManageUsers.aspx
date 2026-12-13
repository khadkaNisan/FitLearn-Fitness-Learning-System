<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Masterpages/Admin.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="FitLearn.Admin.ManageUsers" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Manage Users</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Manage users</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="admin-card"><div class="row g-2"><div class="col-md-6"><asp:TextBox ID="txtQ" runat="server" CssClass="form-control" placeholder="Search name or email" /></div><div class="col-md-2"><asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-dark" OnClick="btnSearch_Click" CausesValidation="false" /></div></div></div>
    <div class="admin-card table-wrap"><asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false" CssClass="table table-striped" AllowPaging="true" PageSize="10" OnPageIndexChanging="gvUsers_Page" OnRowCommand="gvUsers_Cmd" EmptyDataText="No users found."><Columns>
        <asp:BoundField DataField="FullName" HeaderText="Name" /><asp:BoundField DataField="Email" HeaderText="Email" /><asp:BoundField DataField="RoleName" HeaderText="Role" /><asp:BoundField DataField="IsActive" HeaderText="Active" />
        <asp:TemplateField HeaderText="Lockout">
            <ItemTemplate>
                <asp:Label runat="server" Visible='<%# FitLearn.BLL.UserBLL.IsCurrentlyLocked(Eval("LockoutEndUtc")) %>' CssClass="badge-red" Text="Locked" ToolTip='<%# "Locked out; failed attempts: " + Eval("FailedLoginAttempts") %>' />
                <asp:Label runat="server" Visible='<%# !FitLearn.BLL.UserBLL.IsCurrentlyLocked(Eval("LockoutEndUtc")) %>' CssClass="text-muted" Text="-" />
            </ItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Actions"><ItemTemplate>
            <asp:LinkButton runat="server" CommandName="toggle" CommandArgument='<%# Eval("UserID") %>' Text='<%# (bool)Eval("IsActive") ? "Deactivate" : "Activate" %>' CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" />
            <asp:LinkButton runat="server" CommandName="role" CommandArgument='<%# Eval("UserID") %>' Text="Toggle Role" CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" data-confirm="Change this user's role?" />
            <asp:LinkButton runat="server" CommandName="unlock" CommandArgument='<%# Eval("UserID") %>' Text="Unlock" CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" Visible='<%# FitLearn.BLL.UserBLL.IsCurrentlyLocked(Eval("LockoutEndUtc")) %>' ToolTip="Clear the login lockout for this account" />
        </ItemTemplate></asp:TemplateField>
    </Columns></asp:GridView></div>
</asp:Content>
