<%@ Page Title="Feedback" Language="C#" MasterPageFile="~/Masterpages/Admin.Master" AutoEventWireup="true" CodeBehind="ViewFeedback.aspx.cs" Inherits="FitLearn.Admin.ViewFeedback" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Feedback</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>User feedback</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="admin-card table-wrap"><asp:GridView ID="gvFb" runat="server" AutoGenerateColumns="false" CssClass="table table-striped" OnRowCommand="gv_Cmd" EmptyDataText="No feedback yet."><Columns>
        <asp:BoundField DataField="Name" HeaderText="Name" /><asp:BoundField DataField="Email" HeaderText="Email" /><asp:BoundField DataField="Subject" HeaderText="Subject" /><asp:BoundField DataField="Message" HeaderText="Message" /><asp:BoundField DataField="IsRead" HeaderText="Read" /><asp:BoundField DataField="CreatedAt" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
        <asp:TemplateField HeaderText="Actions"><ItemTemplate>
            <asp:LinkButton runat="server" CommandName="read" CommandArgument='<%# Eval("FeedbackID") %>' Text="Mark Read" CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" />
            <asp:LinkButton runat="server" CommandName="del" CommandArgument='<%# Eval("FeedbackID") %>' Text="Delete" CssClass="btn btn-outline-danger btn-sm" CausesValidation="false" data-confirm="Delete this feedback?" />
        </ItemTemplate></asp:TemplateField>
    </Columns></asp:GridView></div>
</asp:Content>
