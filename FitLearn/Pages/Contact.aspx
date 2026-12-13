<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="FitLearn.Pages.Contact" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Contact</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Contact &amp; feedback</h1>
    <p class="text-muted">Questions or suggestions? Send us a message. No login required.</p>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="form-fl">
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtName" Text="Your name" /><asp:TextBox ID="txtName" runat="server" CssClass="form-control" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Name is required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtEmail" Text="Email" /><asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="text-danger" Display="Dynamic" /><asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Enter a valid email." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtSubject" Text="Subject" /><asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtSubject" ErrorMessage="Subject is required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtMessage" Text="Message" /><asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtMessage" ErrorMessage="Message is required." CssClass="text-danger" Display="Dynamic" /></div>
        <asp:Button ID="btnSend" runat="server" Text="Send Feedback" CssClass="btn btn-fl" OnClick="btnSend_Click" />
    </div>
</asp:Content>
