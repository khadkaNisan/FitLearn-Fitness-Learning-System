<%@ Page Title="Lesson" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="LessonDetails.aspx.cs" Inherits="FitLearn.Pages.LessonDetails" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Lesson</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Literal ID="litMsg" runat="server" />
    <h1><asp:Literal ID="litTitle" runat="server" /></h1>
    <p class="text-muted"><asp:Literal ID="litMeta" runat="server" /></p>
    <div class="lesson-body card-fl"><div class="pad"><asp:Literal ID="litBody" runat="server" /></div></div>
    <p class="mt-3"><asp:HyperLink ID="lnkVideo" runat="server" Visible="false" Target="_blank" CssClass="btn btn-outline-dark btn-sm">Watch lesson video</asp:HyperLink>
    <a id="lnkTrack" runat="server" class="btn btn-fl btn-sm">Mark complete / track progress</a></p>
    <div class="fl-safety">FitLearn is an educational fitness platform and is not a medical, physiotherapy, or clinical service.</div>
</asp:Content>
