<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/Pages/Learner/Learner.Master"
    AutoEventWireup="true" CodeBehind="MyProfile.aspx.cs"
    Inherits="MindScapeLMS.Pages.Learner.MyProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .profile-card {
            max-width: 650px;
            margin: 30px auto;
            padding: 30px;
            background: #ffffff;
            border-radius: 18px;
            box-shadow: 0 6px 22px rgba(0,0,0,0.08);
        }

        .profile-title {
            font-size: 28px;
            font-weight: 600;
            color: #6B2CF5; /* purple */
            margin-bottom: 10px;
        }

        .profile-sub {
            color: #777;
            margin-bottom: 25px;
            font-size: 15px;
        }

        .form-label {
            font-weight: 500;
            margin-top: 14px;
            color: #444;
        }

        .input-box {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid #ccc;
            border-radius: 10px;
            margin-top: 4px;
        }

        .input-box:focus {
            outline: none;
            border-color: #6B2CF5;
            box-shadow: 0 0 4px rgba(107,44,245,0.4);
        }

        .btn-primary {
            background-color: #6B2CF5;
            color: #fff;
            padding: 10px 22px;
            font-size: 16px;
            border: none;
            border-radius: 10px;
            margin-top: 20px;
            cursor: pointer;
            transition: 0.2s ease;
        }

        .btn-primary:hover {
            background-color: #5a22d1;
        }

        .success-msg {
            color: #28a745;
            margin-top: 10px;
        }
        .error-msg {
            color: #d9534f;
            margin-top: 10px;
        }

    </style>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="profile-card">

        <div class="profile-title">My Profile</div>
        <div class="profile-sub">View & update your account details</div>

        <!-- Status Message -->
<asp:Label ID="lblMessage" runat="server" />

<asp:HiddenField ID="hfUserID" runat="server" />

<label class="form-label">Full Name</label>
<asp:TextBox ID="txtFullName" CssClass="input-box" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator 
    ControlToValidate="txtFullName"
    CssClass="error-msg"
    Display="Dynamic"
    ErrorMessage="Full name is required."
    runat="server" />

<label class="form-label">Email</label>
<asp:TextBox ID="txtEmail" CssClass="input-box" runat="server" ReadOnly="true"></asp:TextBox>
<asp:RequiredFieldValidator 
    ControlToValidate="txtEmail"
    CssClass="error-msg"
    Display="Dynamic"
    ErrorMessage="Email is required."
    runat="server" />
<asp:RegularExpressionValidator 
    ControlToValidate="txtEmail"
    CssClass="error-msg"
    Display="Dynamic"
    ErrorMessage="Enter a valid email address."
    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
    runat="server" />

<label class="form-label">Age</label>
<asp:TextBox ID="txtAge" CssClass="input-box" runat="server"></asp:TextBox>
<asp:RangeValidator 
    ControlToValidate="txtAge"
    MinimumValue="13"
    MaximumValue="120"
    Type="Integer"
    CssClass="error-msg"
    Display="Dynamic"
    ErrorMessage="Age must be between 13 and 120."
    runat="server" />

<label class="form-label">Date of Birth</label>
<asp:TextBox ID="txtDOB" CssClass="input-box" TextMode="Date" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator
    ControlToValidate="txtDOB"
    CssClass="error-msg"
    Display="Dynamic"
    ErrorMessage="DOB is required."
    runat="server" />

<asp:CustomValidator 
    ID="cvDOBMatch"
    ControlToValidate="txtDOB"
    CssClass="error-msg"
    Display="Dynamic"
    ErrorMessage="Age and Date of Birth do not match."
    OnServerValidate="ValidateDOBMatch"
    runat="server" />

<label class="form-label">Address</label>
<asp:TextBox ID="txtAddress" CssClass="input-box" runat="server"></asp:TextBox>

<asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="btn-primary" OnClick="btnSave_Click" />

    </div>

</asp:Content>
