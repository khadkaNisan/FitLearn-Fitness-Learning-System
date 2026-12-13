<%@ Page Title="Lesson" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Lesson.aspx.cs" Inherits="FitLearn.Member.LessonPage" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Lesson</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Literal ID="litMsg" runat="server" />
    <h1><asp:Literal ID="litTitle" runat="server" /></h1>
    <p class="text-muted"><asp:Literal ID="litMeta" runat="server" /></p>
    <div class="card-fl"><div class="pad lesson-body"><asp:Literal ID="litBody" runat="server" /></div></div>
    <p class="mt-3"><asp:Button ID="btnComplete" runat="server" Text="Mark Lesson Complete" CssClass="btn btn-fl" OnClick="btnComplete_Click" /></p>
</asp:Content>
