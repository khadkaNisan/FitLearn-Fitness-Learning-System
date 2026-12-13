<%@ Page Title="Manage Quizzes" Language="C#" MasterPageFile="~/Masterpages/Admin.Master" AutoEventWireup="true" CodeBehind="ManageQuizzes.aspx.cs" Inherits="FitLearn.Admin.ManageQuizzes" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Manage Quizzes</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Manage quizzes</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="admin-card"><div class="row g-2">
        <div class="col-md-3"><asp:Label runat="server" AssociatedControlID="ddlMod" Text="Module" /><asp:DropDownList ID="ddlMod" runat="server" CssClass="form-select" /></div>
        <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="txtTitle" Text="Quiz title" /><asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtTitle" ValidationGroup="vgQuiz" ErrorMessage="Required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="col-md-3"><asp:Label runat="server" AssociatedControlID="txtDesc" Text="Description" /><asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" /></div>
        <div class="col-md-1"><asp:Label runat="server" AssociatedControlID="txtPass" Text="Pass %" /><asp:TextBox ID="txtPass" runat="server" CssClass="form-control" Text="70" /></div>
        <div class="col-md-1"><asp:Label runat="server" AssociatedControlID="chkPub" Text="Pub" /><br /><asp:CheckBox ID="chkPub" runat="server" Checked="true" /></div>
    </div><p class="mt-2"><asp:Button ID="btnSaveQuiz" runat="server" Text="Save Quiz" ValidationGroup="vgQuiz" CssClass="btn btn-dark" OnClick="btnSaveQuiz_Click" /> <asp:Button ID="btnCancelQuiz" runat="server" Text="Cancel" CssClass="btn btn-outline-dark" Visible="false" OnClick="btnCancelQuiz_Click" CausesValidation="false" /></p></div>
    <div class="admin-card table-wrap"><asp:GridView ID="gvQuiz" runat="server" AutoGenerateColumns="false" CssClass="table table-striped" OnRowCommand="gvQuiz_Cmd" EmptyDataText="No quizzes."><Columns>
        <asp:BoundField DataField="Title" HeaderText="Quiz" /><asp:BoundField DataField="ModuleTitle" HeaderText="Module" /><asp:BoundField DataField="QuestionCount" HeaderText="Qs" />
        <asp:TemplateField HeaderText="Actions"><ItemTemplate>
            <asp:LinkButton runat="server" CommandName="editrow" CommandArgument='<%# Eval("QuizID") %>' Text="Edit" CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" />
            <asp:LinkButton runat="server" CommandName="qs" CommandArgument='<%# Eval("QuizID") %>' Text="Questions" CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" />
            <asp:LinkButton runat="server" CommandName="del" CommandArgument='<%# Eval("QuizID") %>' Text="Delete" CssClass="btn btn-outline-danger btn-sm" CausesValidation="false" data-confirm="Delete this quiz and its questions?" />
        </ItemTemplate></asp:TemplateField>
    </Columns></asp:GridView></div>
    <asp:Panel ID="pnlQ" runat="server" Visible="false" CssClass="admin-card">
        <h2>Questions for: <asp:Literal ID="litQName" runat="server" /></h2>
        <div class="row g-2">
            <div class="col-md-6"><asp:Label runat="server" AssociatedControlID="txtQText" Text="Question text" /><asp:TextBox ID="txtQText" runat="server" CssClass="form-control" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtQText" ValidationGroup="vgQ" ErrorMessage="Required." CssClass="text-danger" Display="Dynamic" /></div>
            <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="ddlQType" Text="Type" /><asp:DropDownList ID="ddlQType" runat="server" CssClass="form-select"><asp:ListItem Value="SingleChoice">Single choice</asp:ListItem><asp:ListItem Value="MultipleChoice">Multiple choice</asp:ListItem><asp:ListItem Value="TrueFalse">True/False</asp:ListItem></asp:DropDownList></div>
            <div class="col-md-2"><asp:Label runat="server" AssociatedControlID="txtMarks" Text="Marks" /><asp:TextBox ID="txtMarks" runat="server" CssClass="form-control" Text="1" /></div>
            <div class="col-md-2 d-flex align-items-end"><asp:Button ID="btnAddQ" runat="server" Text="Add Question" ValidationGroup="vgQ" CssClass="btn btn-dark" OnClick="btnAddQ_Click" /></div>
        </div>
        <asp:GridView ID="gvQ" runat="server" AutoGenerateColumns="false" CssClass="table mt-2" OnRowCommand="gvQ_Cmd" EmptyDataText="No questions yet."><Columns>
            <asp:BoundField DataField="QuestionText" HeaderText="Question" /><asp:BoundField DataField="QuestionType" HeaderText="Type" /><asp:BoundField DataField="Marks" HeaderText="Marks" />
            <asp:TemplateField HeaderText="Actions"><ItemTemplate>
                <asp:LinkButton runat="server" CommandName="opts" CommandArgument='<%# Eval("QuestionID") %>' Text="Options" CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" />
                <asp:LinkButton runat="server" CommandName="del" CommandArgument='<%# Eval("QuestionID") %>' Text="Delete" CssClass="btn btn-outline-danger btn-sm" CausesValidation="false" data-confirm="Delete this question?" />
            </ItemTemplate></asp:TemplateField>
        </Columns></asp:GridView>
    </asp:Panel>
    <asp:Panel ID="pnlO" runat="server" Visible="false" CssClass="admin-card">
        <h2>Options</h2>
        <div class="row g-2"><div class="col-md-6"><asp:TextBox ID="txtOpt" runat="server" CssClass="form-control" placeholder="Option text" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtOpt" ValidationGroup="vgOpt" ErrorMessage="Required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="col-md-2"><asp:CheckBox ID="chkCorrect" runat="server" Text=" Correct" /></div>
        <div class="col-md-2"><asp:Button ID="btnAddOpt" runat="server" Text="Add Option" ValidationGroup="vgOpt" CssClass="btn btn-dark" OnClick="btnAddOpt_Click" /></div></div>
        <asp:GridView ID="gvO" runat="server" AutoGenerateColumns="false" CssClass="table mt-2" OnRowCommand="gvO_Cmd" EmptyDataText="No options."><Columns>
            <asp:BoundField DataField="OptionText" HeaderText="Option" /><asp:BoundField DataField="IsCorrect" HeaderText="Correct" />
            <asp:TemplateField HeaderText="Actions"><ItemTemplate>
                <asp:LinkButton runat="server" CommandName="toggle" CommandArgument='<%# Eval("OptionID") %>' Text="Toggle Correct" CssClass="btn btn-outline-dark btn-sm" CausesValidation="false" />
                <asp:LinkButton runat="server" CommandName="del" CommandArgument='<%# Eval("OptionID") %>' Text="Delete" CssClass="btn btn-outline-danger btn-sm" CausesValidation="false" />
            </ItemTemplate></asp:TemplateField>
        </Columns></asp:GridView>
    </asp:Panel>
</asp:Content>
