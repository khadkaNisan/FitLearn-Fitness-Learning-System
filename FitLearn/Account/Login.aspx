<%@ Page Title="Log in" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="FitLearn.Account.Login" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Log in</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Welcome back</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="form-fl">
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtEmail" Text="Email" /><asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtPassword" Text="Password" /><asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="text-danger" Display="Dynamic" /></div>
        <asp:Button ID="btnLogin" runat="server" Text="Log In" CssClass="btn btn-fl" OnClick="btnLogin_Click" />
        <p class="mt-2">No account? <a href="Register.aspx">Register here</a>.</p>
        <p class="text-muted"><small>Demo: admin@fitlearn.local / member1@fitlearn.local &middot; password Demo@123</small></p>
    </div>
</asp:Content>
