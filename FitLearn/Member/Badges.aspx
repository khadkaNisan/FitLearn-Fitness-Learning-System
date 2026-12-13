<%@ Page Title="Badges" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Badges.aspx.cs" Inherits="FitLearn.Member.Badges" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Badges</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>My badges</h1>
    <h2>Earned</h2>
    <div class="fl-grid"><asp:Repeater ID="rptEarned" runat="server"><ItemTemplate><div class="card-fl"><div class="pad"><h5><%# Eval("BadgeName") %></h5><p class="text-muted"><%# Eval("Description") %></p><small>Earned <%# Eval("EarnedAt","{0:dd MMM yyyy}") %></small></div></div></ItemTemplate></asp:Repeater></div>
    <asp:Panel ID="pnlNone" runat="server" CssClass="empty mt-2" Visible="false">No badges yet. Complete lessons, quizzes, plans and workouts to earn badges.</asp:Panel>
    <h2 class="mt-4">All badges</h2>
    <div class="fl-grid"><asp:Repeater ID="rptAll" runat="server"><ItemTemplate><div class="card-fl"><div class="pad"><h5><%# Eval("BadgeName") %></h5><p class="text-muted"><%# Eval("Description") %></p></div></div></ItemTemplate></asp:Repeater></div>
</asp:Content>
