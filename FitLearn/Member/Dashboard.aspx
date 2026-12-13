<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="FitLearn.Member.Dashboard" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Dashboard</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1><asp:Literal ID="litWelcome" runat="server" /></h1>
    <p class="text-muted"><asp:Literal ID="litGoal" runat="server" /></p>
    <div class="stat-cards mb-3">
        <div class="stat"><div class="n"><asp:Literal ID="litLearn" runat="server" /></div><div class="l">Learning progress</div></div>
        <div class="stat"><div class="n"><asp:Literal ID="litWorkouts" runat="server" /></div><div class="l">Workouts</div></div>
        <div class="stat"><div class="n"><asp:Literal ID="litQuiz" runat="server" /></div><div class="l">Quiz average</div></div>
        <div class="stat"><div class="n"><asp:Literal ID="litBadges" runat="server" /></div><div class="l">Badges</div></div>
    </div>
    <div class="row">
        <div class="col-md-6"><div class="card-fl mb-3"><div class="pad"><h5>Continue learning</h5><asp:Repeater ID="rptMods" runat="server"><ItemTemplate><p><a href='<%# "../Pages/LearningModule.aspx?id=" + Eval("ModuleID") %>'><%# Eval("Title") %></a> <small>(<%# Eval("CompletedLessons") %>/<%# Eval("LessonCount") %>)</small></p></ItemTemplate></asp:Repeater><a class="btn btn-fl btn-sm" href="MyLearning.aspx">My Learning</a></div></div></div>
        <div class="col-md-6"><div class="card-fl mb-3"><div class="pad"><h5>Recent workouts</h5><asp:Repeater ID="rptLogs" runat="server"><ItemTemplate><p><small><%# Eval("WorkoutDate","{0:dd MMM yyyy}") %> &middot; <%# Eval("DurationMinutes") %> min &middot; <%# Eval("PlanName") %></small></p></ItemTemplate></asp:Repeater><asp:Panel ID="pnlNoLogs" runat="server" CssClass="empty" Visible="false">No workouts yet. <a href="LogWorkout.aspx">Log your first workout</a>.</asp:Panel><a class="btn btn-fl btn-sm" href="LogWorkout.aspx">Log Workout</a></div></div></div>
    </div>
    <div class="row">
        <div class="col-md-6"><div class="card-fl mb-3"><div class="pad"><h5>Active plans</h5><asp:Repeater ID="rptPlans" runat="server"><ItemTemplate><p><a href='<%# "WorkoutPlanDetails.aspx?id=" + Eval("WorkoutPlanID") %>'><%# Eval("PlanName") %></a> <small>(<%# Eval("ExerciseCount") %> exercises)</small></p></ItemTemplate></asp:Repeater><asp:Panel ID="pnlNoPlans" runat="server" CssClass="empty" Visible="false">No workout plans yet. <a href="WorkoutPlans.aspx">Create your first plan</a>.</asp:Panel></div></div></div>
        <div class="col-md-6"><div class="card-fl mb-3"><div class="pad"><h5>My badges</h5><asp:Repeater ID="rptBadges" runat="server"><ItemTemplate><span class="badge-cat"><%# Eval("BadgeName") %></span> </ItemTemplate></asp:Repeater><asp:Panel ID="pnlNoBadges" runat="server" CssClass="empty" Visible="false">No badges yet. Complete lessons and quizzes to earn them.</asp:Panel><br /><a class="btn btn-outline-dark btn-sm mt-2" href="Badges.aspx">View Badges</a></div></div></div>
    </div>
</asp:Content>
