<%@ Page Title="Workout Plans" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="WorkoutPlans.aspx.cs" Inherits="FitLearn.Member.WorkoutPlans" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Workout Plans</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>My workout plans</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="form-fl mb-3">
        <h2><asp:Literal ID="litForm" runat="server" Text="Create a new plan" /></h2>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtName" Text="Plan name" /><asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. Beginner Strength - 3 days" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Plan name required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtDesc" Text="Description" /><asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" /></div>
        <div class="row g-2">
            <div class="col-md-3"><asp:Label runat="server" AssociatedControlID="ddlGoal" Text="Goal" /><asp:DropDownList ID="ddlGoal" runat="server" CssClass="form-select"><asp:ListItem>General Fitness</asp:ListItem><asp:ListItem>Strength</asp:ListItem><asp:ListItem>Endurance</asp:ListItem><asp:ListItem>Flexibility</asp:ListItem><asp:ListItem>Weight Management</asp:ListItem><asp:ListItem>Mobility</asp:ListItem><asp:ListItem>Healthy Lifestyle</asp:ListItem></asp:DropDownList></div>
            <div class="col-md-3"><asp:Label runat="server" AssociatedControlID="ddlLevel" Text="Level" /><asp:DropDownList ID="ddlLevel" runat="server" CssClass="form-select"><asp:ListItem>Beginner</asp:ListItem><asp:ListItem>Intermediate</asp:ListItem><asp:ListItem>Advanced</asp:ListItem></asp:DropDownList></div>
            <div class="col-md-3"><asp:Label runat="server" AssociatedControlID="txtDays" Text="Days/week" /><asp:TextBox ID="txtDays" runat="server" CssClass="form-control" TextMode="Number" Text="3" /></div>
            <div class="col-md-3"><asp:Label runat="server" AssociatedControlID="txtDur" Text="Minutes/session" /><asp:TextBox ID="txtDur" runat="server" CssClass="form-control" TextMode="Number" Text="30" /></div>
        </div>
        <div class="form-check mt-2"><asp:CheckBox ID="chkActive" runat="server" CssClass="form-check-input" Checked="true" /><asp:Label runat="server" AssociatedControlID="chkActive" Text="Active plan" CssClass="form-check-label" /></div>
        <p class="mt-2"><asp:Button ID="btnSave" runat="server" Text="Create Workout Plan" CssClass="btn btn-fl" OnClick="btnSave_Click" /> <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-outline-dark" Visible="false" OnClick="btnCancel_Click" CausesValidation="false" /></p>
    </div>
    <div class="fl-grid"><asp:Repeater ID="rptPlans" runat="server" OnItemCommand="rptPlans_Cmd"><ItemTemplate><div class="card-fl"><div class="pad"><h5><%# Eval("PlanName") %></h5><p class="text-muted"><small><%# Eval("Goal") %> &middot; <%# Eval("FitnessLevel") %> &middot; <%# Eval("DaysPerWeek") %> days/week &middot; <%# Eval("ExerciseCount") %> exercises</small></p><a class="btn btn-fl btn-sm" href='<%# "WorkoutPlanDetails.aspx?id=" + Eval("WorkoutPlanID") %>'>Open Plan</a> <asp:LinkButton runat="server" CssClass="btn btn-outline-dark btn-sm" CommandName="editrow" CommandArgument='<%# Eval("WorkoutPlanID") %>' CausesValidation="false">Edit</asp:LinkButton> <asp:LinkButton runat="server" CssClass="btn btn-outline-danger btn-sm" CommandName="del" CommandArgument='<%# Eval("WorkoutPlanID") %>' CausesValidation="false" data-confirm="Delete this workout plan?">Delete</asp:LinkButton></div></div></ItemTemplate></asp:Repeater></div>
    <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty mt-3" Visible="false">No workout plans yet. Create your first personalized plan above.</asp:Panel>
</asp:Content>
