<%@ Page Title="Register" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="FitLearn.Account.Register" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Register</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Create your account</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="form-fl">
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtName" Text="Full name" /><asp:TextBox ID="txtName" runat="server" CssClass="form-control" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Name is required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtEmail" Text="Email" /><asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtPhone" Text="Phone (optional)" /><asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" /></div>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtPassword" Text="Password (min 8 chars, letters + numbers)" /><asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtConfirm" Text="Confirm password" /><asp:TextBox ID="txtConfirm" runat="server" CssClass="form-control" TextMode="Password" /><asp:CompareValidator runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtPassword" ErrorMessage="Passwords do not match." CssClass="text-danger" Display="Dynamic" /></div>
        <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn btn-fl" OnClick="btnRegister_Click" />
    </div>
</asp:Content>
