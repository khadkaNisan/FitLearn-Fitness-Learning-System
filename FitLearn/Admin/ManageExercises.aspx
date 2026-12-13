<%@ Page Title="Manage Exercises" Language="C#" MasterPageFile="~/Masterpages/Admin.Master" AutoEventWireup="true" CodeBehind="ManageExercises.aspx.cs" Inherits="FitLearn.Admin.ManageExercises" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Manage Exercises</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Manage exercises</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="admin-card"><div class="row g-2">
        <div class="col-md-4"><asp:TextBox ID="txtQ" runat="server" CssClass="form-control" placeholder="Search exercises" /></div>
        <div class="col-md-3"><asp:DropDownList ID="ddlFilterCat" runat="server" CssClass="form-select" /></div>
        <div class="col-md-2"><asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-dark" OnClick="btnSearch_Click" CausesValidation="false" /></div>
        <div class="col-md-3 text-end"><a class="btn btn-success" href="ManageExercises.aspx?new=1">New Exercise</a></div>
    </div></div>
    <asp:Panel ID="pnlForm" runat="server" Visible="false" CssClass="admin-card">
        <h2><asp:Literal ID="litForm" runat="server" Text="New exercise" /></h2>
        <div class="row g-2">
            <div class="col-md-6"><asp:Label runat="server" AssociatedControlID="txtName" Text="Exercise name" /><asp:TextBox ID="txtName" runat="server" CssClass="form-control" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Required." CssClass="text-danger" Display="Dynamic" /></div>
            <div class="col-md-3"><asp:Label runat="server" AssociatedControlID="ddlCat" Text="Category" /><asp:DropDownList ID="ddlCat" runat="server" CssClass="form-select" /></div>
            <div class="col-md-3"><asp:Label runat="server" AssociatedControlID="ddlDiff" Text="Difficulty" /><asp:DropDownList ID="ddlDiff" runat="server" CssClass="form-select"><asp:ListItem>Beginner</asp:ListItem><asp:ListItem>Intermediate</asp:ListItem><asp:ListItem>Advanced</asp:ListItem></asp:DropDownList></div>
            <div class="col-md-6"><asp:Label runat="server" AssociatedControlID="txtShort" Text="Short description" /><asp:TextBox ID="txtShort" runat="server" CssClass="form-control" /></div>
            <div class="col-md-3"><asp:Label runat="server" AssociatedControlID="txtTarget" Text="Target area" /><asp:TextBox ID="txtTarget" runat="server" CssClass="form-control" /></div>
            <div class="col-md-3"><asp:Label runat="server" AssociatedControlID="txtEquip" Text="Equipment" /><asp:TextBox ID="txtEquip" runat="server" CssClass="form-control" /></div>
            <div class="col-12"><asp:Label runat="server" AssociatedControlID="txtDetail" Text="Detailed description" /><asp:TextBox ID="txtDetail" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" /></div>
            <div class="col-12"><asp:Label runat="server" AssociatedControlID="txtInstr" Text="Instructions (step by step)" /><asp:TextBox ID="txtInstr" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" /></div>
            <div class="col-12"><asp:Label runat="server" AssociatedControlID="txtSafety" Text="Safety notes" /><asp:TextBox ID="txtSafety" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" /></div>
            <div class="col-md-6"><asp:Label runat="server" AssociatedControlID="txtVideo" Text="Video URL (YouTube/Vimeo, optional)" /><asp:TextBox ID="txtVideo" runat="server" CssClass="form-control" /></div>
            <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="fuImg" Text="Image (jpg/png/webp, max 2MB)" /><asp:FileUpload ID="fuImg" runat="server" CssClass="form-control" /></div>
            <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="chkPub" Text="Published" /><br /><asp:CheckBox ID="chkPub" runat="server" Checked="true" /></div>
        </div>
        <p class="mt-2"><asp:Button ID="btnSave" runat="server" Text="Save Exercise" CssClass="btn btn-dark" OnClick="btnSave_Click" /> <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-outline-dark" OnClick="btnCancel_Click" CausesValidation="false" /></p>
    </asp:Panel>
    <div class="admin-card table-wrap"><asp:GridView ID="gvEx" runat="server" AutoGenerateColumns="false" CssClass="table table-striped" AllowPaging="true" PageSize="10" OnPageIndexChanging="gvEx_Page" OnRowCommand="gvEx_Cmd" EmptyDataText="No exercises."><Columns>
        <asp:BoundField DataField="ExerciseName" HeaderText="Name" /><asp:BoundField DataField="CategoryName" HeaderText="Category" /><asp:BoundField DataField="DifficultyLevel" HeaderText="Level" /><asp:BoundField DataField="IsPublished" HeaderText="Published" />
        <asp:TemplateField HeaderText="Actions"><ItemTemplate>
            <asp:LinkButton runat="server" CommandName="editrow" CommandArgument='<%# Eval("ExerciseID") %>' Text="Edit" CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" />
            <asp:LinkButton runat="server" CommandName="del" CommandArgument='<%# Eval("ExerciseID") %>' Text="Delete" CssClass="btn btn-outline-danger btn-sm" CausesValidation="false" data-confirm="Delete this exercise?" />
        </ItemTemplate></asp:TemplateField>
    </Columns></asp:GridView></div>
</asp:Content>
