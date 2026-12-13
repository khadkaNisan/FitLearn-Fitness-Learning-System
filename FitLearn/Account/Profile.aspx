<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Masterpages/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="FitLearn.Account.Profile" %>
<asp:Content ID="C1" ContentPlaceHolderID="TitleContent" runat="server">Profile</asp:Content>
<asp:Content ID="C2" ContentPlaceHolderID="MainContent" runat="server">
    <h1>My profile</h1>
    <asp:Literal ID="litMsg" runat="server" />
    <div class="form-fl mb-3">
        <h2>Account details</h2>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtName" Text="Full name" /><asp:TextBox ID="txtName" runat="server" CssClass="form-control" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ValidationGroup="vgProfile" ErrorMessage="Name required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtPhone" Text="Phone" /><asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" /></div>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtEmail" Text="Email" /><asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true" /></div>
        <asp:Button ID="btnSave" runat="server" Text="Save Account Details" ValidationGroup="vgProfile" CssClass="btn btn-fl" OnClick="btnSave_Click" />
    </div>
    <div class="form-fl mb-3">
        <h2>Fitness profile</h2>
        <div class="row g-2">
            <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="ddlAge" Text="Age range" /><asp:DropDownList ID="ddlAge" runat="server" CssClass="form-select"><asp:ListItem>Under 18</asp:ListItem><asp:ListItem>18-29</asp:ListItem><asp:ListItem>30-44</asp:ListItem><asp:ListItem>45-59</asp:ListItem><asp:ListItem>60+</asp:ListItem></asp:DropDownList></div>
            <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="txtWeight" Text="Weight (kg)" /><asp:TextBox ID="txtWeight" runat="server" CssClass="form-control" /></div>
            <div class="col-md-4"><asp:Label runat="server" AssociatedControlID="txtHeight" Text="Height (cm)" /><asp:TextBox ID="txtHeight" runat="server" CssClass="form-control" /></div>
            <div class="col-md-6"><asp:Label runat="server" AssociatedControlID="ddlGoal" Text="Fitness goal" /><asp:DropDownList ID="ddlGoal" runat="server" CssClass="form-select"><asp:ListItem>General Fitness</asp:ListItem><asp:ListItem>Strength</asp:ListItem><asp:ListItem>Endurance</asp:ListItem><asp:ListItem>Flexibility</asp:ListItem><asp:ListItem>Weight Management</asp:ListItem><asp:ListItem>Mobility</asp:ListItem><asp:ListItem>Healthy Lifestyle</asp:ListItem></asp:DropDownList></div>
            <div class="col-md-6"><asp:Label runat="server" AssociatedControlID="ddlLevel" Text="Fitness level" /><asp:DropDownList ID="ddlLevel" runat="server" CssClass="form-select"><asp:ListItem>Beginner</asp:ListItem><asp:ListItem>Intermediate</asp:ListItem><asp:ListItem>Advanced</asp:ListItem></asp:DropDownList></div>
        </div>
        <p class="text-muted mt-2"><small>FitLearn is educational and self-monitoring only, not a medical service.</small></p>
        <asp:Button ID="btnFit" runat="server" Text="Save Fitness Profile" ValidationGroup="vgFit" CssClass="btn btn-fl" OnClick="btnFit_Click" />
    </div>
    <div class="form-fl">
        <h2>Change password</h2>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtCur" Text="Current password" /><asp:TextBox ID="txtCur" runat="server" CssClass="form-control" TextMode="Password" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtCur" ValidationGroup="vgPw" ErrorMessage="Required." CssClass="text-danger" Display="Dynamic" /></div>
        <div class="mb-2"><asp:Label runat="server" AssociatedControlID="txtNew" Text="New password" /><asp:TextBox ID="txtNew" runat="server" CssClass="form-control" TextMode="Password" /><asp:RequiredFieldValidator runat="server" ControlToValidate="txtNew" ValidationGroup="vgPw" ErrorMessage="Required." CssClass="text-danger" Display="Dynamic" /></div>
        <asp:Button ID="btnPw" runat="server" Text="Change Password" ValidationGroup="vgPw" CssClass="btn btn-outline-dark" OnClick="btnPw_Click" />
    </div>
</asp:Content>
