<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Public/Public.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="MindScapeLMS.Pages.Public.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .login-container {
            max-width: 400px;
            margin: 100px auto;
            padding: 40px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.15);
        }
        .login-container h2 {
            font-size: 22px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 600;
            color: #333;
        }

        .error-message {
            background: #ffe6e6;
            color: #d8000c;
            border: 1px solid #ffb3b3;
            padding: 10px;
            border-radius: 6px;
            text-align: center;
            margin-bottom: 20px;
            font-size: 14px;
            display: block;
        }

        .form-group {
            margin-bottom: 18px;
        }
        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #444;
        }
        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
        }

        .btn-login {
            width: 100%;
            padding: 12px;
            background: #6a5acd;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 10px;
            transition: 0.2s ease;
        }
        .btn-login:hover {
            background: #5946c4;
        }

        .links {
            text-align: center;
            margin-top: 20px;
        }
        .links a {
            color: #6a5acd;
            text-decoration: none;
            font-weight: 500;
        }
    </style>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="login-container">

        <h2>Login to MindScape</h2>

        <!-- Error message -->
        <asp:Label ID="lblMessage" runat="server" CssClass="error-message" Visible="false" />

        <div class="form-group">
            <label>Email</label>
            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" placeholder="Enter your email" />
        </div>

        <div class="form-group">
            <label>Password</label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter your password" />
        </div>

        <!-- IMPORTANT: removed OnClientClick + CausesValidation=false -->
        <asp:Button
            ID="btnLogin"
            runat="server"
            Text="Login"
            CssClass="btn-login"
            CausesValidation="false"
            OnClick="btnLogin_Click"
        />

        <div class="links">
            <p><a href="ForgotPassword.aspx">Forgot Password?</a></p>
            <p>Don't have an account? <a href="Register.aspx">Register here</a></p>
        </div>
    </div>

</asp:Content>
