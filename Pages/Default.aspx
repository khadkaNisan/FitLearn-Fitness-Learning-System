<%@ Page Title="Home" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="FitLearn.Pages.Default" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Home</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="fl-hero">
        <h1>Learn fitness. Train smart. Stay consistent.</h1>
        <p>FitLearn is a structured fitness learning platform: master correct technique, follow guided learning modules, test your knowledge, build personal workout plans and track your progress.</p>
        <p>
            <a class="btn btn-fl me-2" href="Exercises.aspx">Explore Exercises</a>
            <a class="btn btn-outline-dark" href="Learning.aspx">Start Learning</a>
        </p>
    </div>
    <div class="fl-sec"><h2>Why FitLearn</h2>
        <div class="fl-grid">
            <div class="card-fl"><div class="pad"><h5>Learn correct technique</h5><p class="text-muted">Step-by-step instructions and safety notes for every exercise.</p></div></div>
            <div class="card-fl"><div class="pad"><h5>Build personal plans</h5><p class="text-muted">Create workout plans matched to your goal and level.</p></div></div>
            <div class="card-fl"><div class="pad"><h5>Track progress</h5><p class="text-muted">Log workouts and watch consistency grow week by week.</p></div></div>
            <div class="card-fl"><div class="pad"><h5>Test your knowledge</h5><p class="text-muted">Short quizzes check understanding and earn badges.</p></div></div>
        </div>
    </div>
    <div class="fl-sec"><h2>Popular categories</h2><asp:Repeater ID="rptCats" runat="server"><ItemTemplate><a class="btn btn-outline-dark m-1" href='<%# "Exercises.aspx?cat=" + Eval("CategoryID") %>'><%# Eval("CategoryName") %></a></ItemTemplate></asp:Repeater></div>
    <div class="fl-sec"><h2>Featured exercises</h2><div class="fl-grid"><asp:Repeater ID="rptEx" runat="server"><ItemTemplate><div class="card-fl"><img src='<%# ResolveUrl(string.IsNullOrEmpty(Convert.ToString(Eval("ImagePath"))) ? "~/Content/assets/exercises/placeholder.svg" : Convert.ToString(Eval("ImagePath"))) %>' alt='<%# Eval("ExerciseName") %>' /><div class="pad"><span class="badge-cat"><%# Eval("CategoryName") %></span> <span class='<%# "badge-green" %>'><%# Eval("DifficultyLevel") %></span><h5><%# Eval("ExerciseName") %></h5><p class="text-muted"><%# Eval("ShortDescription") %></p><a class="btn btn-fl btn-sm" href='<%# "ExerciseDetails.aspx?id=" + Eval("ExerciseID") %>'>View Exercise</a></div></div></ItemTemplate></asp:Repeater></div></div>
    <div class="fl-sec"><h2>Featured learning modules</h2><div class="fl-grid"><asp:Repeater ID="rptMod" runat="server"><ItemTemplate><div class="card-fl"><div class="pad"><h5><%# Eval("Title") %></h5><p class="text-muted"><%# Eval("Description") %></p><p><small><%# Eval("LessonCount") %> lessons &middot; <%# Eval("TotalMinutes") %> min</small></p><a class="btn btn-outline-dark btn-sm" href='<%# "LearningModule.aspx?id=" + Eval("ModuleID") %>'>Open Module</a></div></div></ItemTemplate></asp:Repeater></div></div>
    <div class="fl-sec"><h2>How FitLearn works</h2><ol><li>Browse the exercise library and learn safe technique.</li><li>Work through learning modules and complete short quizzes.</li><li>Create a workout plan and log each workout.</li><li>Earn badges as you stay consistent.</li></ol>
    <div class="fl-safety">FitLearn is an educational fitness platform and is not a medical, physiotherapy, or clinical service. Warm up, progress gradually, and stop if you feel pain. Seek professional advice when needed.</div></div>
</asp:Content>
