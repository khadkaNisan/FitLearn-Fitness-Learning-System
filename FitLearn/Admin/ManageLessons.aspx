<%@ Page Title="Manage Lessons" Language="C#" MasterPageFile="~/Masterpages/Admin.Master" AutoEventWireup="true" CodeBehind="ManageLessons.aspx.cs" Inherits="FitLearn.Admin.ManageLessons" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Manage Lessons</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Manage lessons</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <asp:Panel ID="pnlForm" runat="server" CssClass="admin-card">
        <div class="row g-2">
            <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="ddlMod" Text="Module" /><asp:DropDownList ID="ddlMod" runat="server" CssClass="form-select" /></div>
            <div class="col-md-8"><asp:Label runat="server" AssociatedControlID="txtTitle" Text="Lesson title" /><asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtTitle" ErrorMessage="Required." CssClass="text-danger" Display="Dynamic" /></div>
            <div class="col-12"><asp:Label runat="server" AssociatedControlID="txtContent" Text="Content" /><asp:TextBox ID="txtContent" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" /></div>
            <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="txtVideo" Text="Video URL (optional)" /><asp:TextBox ID="txtVideo" runat="server" CssClass="form-control" /></div>
            <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="txtSort" Text="Order" /><asp:TextBox ID="txtSort" runat="server" CssClass="form-control" Text="0" /></div>
            <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="txtDur" Text="Minutes" /><asp:TextBox ID="txtDur" runat="server" CssClass="form-control" Text="10" /></div>
            <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="chkPub" Text="Published" /><br /><asp:CheckBox ID="chkPub" runat="server" Checked="true" /></div>
        </div>
        <p class="mt-2"><asp:Button ID="btnSave" runat="server" Text="Save Lesson" CssClass="btn btn-dark" OnClick="btnSave_Click" /> <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-outline-dark" Visible="false" OnClick="btnCancel_Click" CausesValidation="false" /></p>
    </asp:Panel>
    <div class="admin-card table-wrap"><asp:GridView ID="gvLessons" runat="server" AutoGenerateColumns="false" CssClass="table table-striped" AllowPaging="true" PageSize="12" OnPageIndexChanging="gv_Page" OnRowCommand="gv_Cmd" EmptyDataText="No lessons."><Columns>
        <asp:BoundField DataField="ModuleTitle" HeaderText="Module" /><asp:BoundField DataField="Title" HeaderText="Lesson" /><asp:BoundField DataField="SortOrder" HeaderText="Order" /><asp:BoundField DataField="IsPublished" HeaderText="Pub" />
        <asp:TemplateField HeaderText="Actions"><ItemTemplate>
            <asp:LinkButton runat="server" CommandName="editrow" CommandArgument='<%# Eval("LessonID") %>' Text="Edit" CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" />
            <asp:LinkButton runat="server" CommandName="del" CommandArgument='<%# Eval("LessonID") %>' Text="Delete" CssClass="btn btn-outline-danger btn-sm" CausesValidation="false" data-confirm="Delete this lesson?" />
        </ItemTemplate></asp:TemplateField>
    </Columns></asp:GridView></div>
</asp:Content>
