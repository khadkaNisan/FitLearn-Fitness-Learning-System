<%@ Page Title="Exercise Details" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="ExerciseDetails.aspx.cs" Inherits="FitLearn.Pages.ExerciseDetails" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Exercise Details</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Literal ID="litMsg" runat="server" />
    <asp:Panel ID="pnlMain" runat="server" CssClass="ex-detail">
        <h1><asp:Literal ID="litName" runat="server" /></h1>
        <p><asp:Literal ID="litBadges" runat="server" /></p>
        <div class="row"><div class="col-md-5"><asp:Image ID="imgEx" runat="server" CssClass="img-fluid" /></div>
        <div class="col-md-7"><h2>About this exercise</h2><p><asp:Literal ID="litDesc" runat="server" /></p>
        <p><strong>Target area:</strong> <asp:Literal ID="litTarget" runat="server" /><br /><strong>Equipment:</strong> <asp:Literal ID="litEquip" runat="server" /></p>
        <asp:HyperLink ID="lnkVideo" runat="server" CssClass="btn btn-outline-dark btn-sm" Target="_blank" Visible="false">Watch exercise video</asp:HyperLink></div></div>
        <h2 class="mt-4">Step-by-step instructions</h2><p class="lesson-body"><asp:Literal ID="litInstr" runat="server" /></p>
        <h2>Safety notes</h2><div class="fl-safety"><asp:Literal ID="litSafety" runat="server" /></div>
    </asp:Panel>
    <div class="fl-sec"><h2>Related exercises</h2><div class="fl-grid"><asp:Repeater ID="rptRel" runat="server"><ItemTemplate><div class="card-fl"><div class="pad"><h5><%# Eval("ExerciseName") %></h5><a class="btn btn-fl btn-sm" href='<%# "ExerciseDetails.aspx?id=" + Eval("ExerciseID") %>'>View Exercise</a></div></div></ItemTemplate></asp:Repeater></div></div>
</asp:Content>
