<%@ Page Title="Exercises" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Exercises.aspx.cs" Inherits="FitLearn.Pages.Exercises" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Exercises</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Exercise library</h1>
    <p class="text-muted">Search safe, educational exercise instructions. Filter by category and difficulty.</p>
    <div class="form-fl mb-3">
        <div class="row g-2">
            <div class="col-md-4"><asp:Label ID="lblK" runat="server" AssociatedControlID="txtK" Text="Keyword" /><asp:TextBox ID="txtK" runat="server" CssClass="form-control" placeholder="e.g. squat, plank" /></div>
            <div class="col-md-3"><asp:Label ID="lblC" runat="server" AssociatedControlID="ddlCat" Text="Category" /><asp:DropDownList ID="ddlCat" runat="server" CssClass="form-select" /></div>
            <div class="col-md-3"><asp:Label ID="lblD" runat="server" AssociatedControlID="ddlDiff" Text="Difficulty" /><asp:DropDownList ID="ddlDiff" runat="server" CssClass="form-select"><asp:ListItem Value="" Text="All levels" /><asp:ListItem Value="Beginner" Text="Beginner" /><asp:ListItem Value="Intermediate" Text="Intermediate" /><asp:ListItem Value="Advanced" Text="Advanced" /></asp:DropDownList></div>
            <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="btnSearch" Text="&nbsp;" /><asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-fl w-100" OnClick="btnSearch_Click" /></div>
        </div>
    </div>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="fl-grid"><asp:Repeater ID="rptEx" runat="server"><ItemTemplate><div class="card-fl"><img src='<%# ResolveUrl(string.IsNullOrEmpty(Convert.ToString(Eval("ImagePath"))) ? "~/Content/assets/exercises/placeholder.svg" : Convert.ToString(Eval("ImagePath"))) %>' alt='<%# Eval("ExerciseName") %>' /><div class="pad"><span class="badge-cat"><%# Eval("CategoryName") %></span> <span class="badge-green"><%# Eval("DifficultyLevel") %></span><h5><%# Eval("ExerciseName") %></h5><p class="text-muted"><%# Eval("ShortDescription") %></p><a class="btn btn-fl btn-sm" href='<%# "ExerciseDetails.aspx?id=" + Eval("ExerciseID") %>'>View Exercise</a></div></div></ItemTemplate></asp:Repeater></div>
    <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="empty mt-3">No exercises match your filters. Try clearing the keyword.</asp:Panel>
    <div class="mt-3 d-flex gap-2"><asp:Button ID="btnPrev" runat="server" Text="Previous" CssClass="btn btn-outline-dark" OnClick="PageNav_Click" CommandArgument="prev" CausesValidation="false" /><asp:Literal ID="litPage" runat="server" /><asp:Button ID="btnNext" runat="server" Text="Next" CssClass="btn btn-outline-dark" OnClick="PageNav_Click" CommandArgument="next" CausesValidation="false" /></div>
</asp:Content>
