<%@ Page Title="My Learning" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="MyLearning.aspx.cs" Inherits="FitLearn.Member.MyLearning" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">My Learning</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>My learning</h1>
    <div class="stat-cards mb-3"><div class="stat"><div class="n"><asp:Literal ID="litPct" runat="server" /></div><div class="l">Completed</div></div>
    <div class="stat"><div class="n"><asp:Literal ID="litDone" runat="server" /></div><div class="l">Lessons done</div></div>
    <div class="stat"><div class="n"><asp:Literal ID="litQuiz" runat="server" /></div><div class="l">Quiz average</div></div></div>
    <h2>Module progress</h2>
    <div class="fl-grid"><asp:Repeater ID="rptMods" runat="server"><ItemTemplate><div class="card-fl"><div class="pad"><h5><%# Eval("Title") %></h5><p><small><%# Eval("CompletedLessons") %>/<%# Eval("LessonCount") %> lessons</small></p><div class="prog mb-2"><div data-w='<%# Eval("Pct") %>'></div></div><a class="btn btn-fl btn-sm" href='<%# "../Pages/LearningModule.aspx?id=" + Eval("ModuleID") %>'>Continue</a></div></div></ItemTemplate></asp:Repeater></div>
    <h2 class="mt-4">Quiz history</h2>
    <div class="table-wrap"><asp:GridView ID="gvQuiz" runat="server" AutoGenerateColumns="false" CssClass="table table-striped" EmptyDataText="No quiz attempts yet. Take your first quiz from a module page."><Columns><asp:BoundField DataField="QuizTitle" HeaderText="Quiz" /><asp:BoundField DataField="Score" HeaderText="Score" /><asp:BoundField DataField="MaxScore" HeaderText="Max" /><asp:BoundField DataField="Percent" HeaderText="%" /><asp:BoundField DataField="Passed" HeaderText="Passed" /><asp:BoundField DataField="AttemptedAt" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" /></Columns></asp:GridView></div>
</asp:Content>
