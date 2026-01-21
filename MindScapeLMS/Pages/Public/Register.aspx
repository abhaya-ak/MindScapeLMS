<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Public/Public.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="MindScapeLMS.Pages.Public.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .register-container {
            max-width: 500px;
            margin: 50px auto;
            padding: 30px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        .form-group input, .form-group textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }
        .btn-register {
            width: 100%;
            padding: 12px;
            background: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
        }
        .btn-register:hover {
            background: #45a049;
        }
        .error-message {
            color: red;
            margin-bottom: 15px;
        }
        .success-message {
            color: green;
            margin-bottom: 15px;
        }
        .required {
            color: red;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="register-container">
        <h2>Create Your Account</h2>
        
        <asp:Label ID="lblMessage" runat="server" CssClass="error-message" Visible="false" />
        
        <div class="form-group">
            <label>Full Name <span class="required">*</span></label>
            <asp:TextBox ID="txtFullName" runat="server" MaxLength="100" />
            <asp:RequiredFieldValidator ID="rfvFullName" runat="server" 
                ControlToValidate="txtFullName" 
                ErrorMessage="Full name is required" 
                CssClass="error-message" 
                Display="Dynamic" />
        </div>

        <div class="form-group">
            <label>Email <span class="required">*</span></label>
            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" MaxLength="100" />
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                ControlToValidate="txtEmail" 
                ErrorMessage="Email is required" 
                CssClass="error-message" 
                Display="Dynamic" />
            <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                ControlToValidate="txtEmail" 
                ErrorMessage="Invalid email format" 
                ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$" 
                CssClass="error-message" 
                Display="Dynamic" />
        </div>

        <div class="form-group">
            <label>Password <span class="required">*</span></label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" MaxLength="50" />
            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                ControlToValidate="txtPassword" 
                ErrorMessage="Password is required" 
                CssClass="error-message" 
                Display="Dynamic" />
        </div>

        <div class="form-group">
            <label>Confirm Password <span class="required">*</span></label>
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" MaxLength="50" />
            <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" 
                ControlToValidate="txtConfirmPassword" 
                ErrorMessage="Please confirm password" 
                CssClass="error-message" 
                Display="Dynamic" />
            <asp:CompareValidator ID="cvPassword" runat="server" 
                ControlToValidate="txtConfirmPassword" 
                ControlToCompare="txtPassword" 
                ErrorMessage="Passwords do not match" 
                CssClass="error-message" 
                Display="Dynamic" />
        </div>

        <div class="form-group">
            <label>Age</label>
            <asp:TextBox ID="txtAge" runat="server" TextMode="Number" />
            <asp:RangeValidator ID="rvAge" runat="server"
ControlToValidate="txtAge"
MinimumValue="13"
MaximumValue="120"
Type="Integer"
ErrorMessage="Age must be between 13 and 120"
CssClass="error-message"
Display="Dynamic" />
            </div>
        <div class="form-group">
        <label>Date of Birth</label>
        <asp:TextBox ID="txtDateOfBirth" runat="server" TextMode="Date" />
    </div>

    <div class="form-group">
        <label>Address</label>
        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3" MaxLength="255" />
    </div>

    <asp:Button ID="btnRegister" runat="server" Text="Register" 
        CssClass="btn-register" 
        OnClick="btnRegister_Click" 
        OnClientClick="return validateForm();" />

    <p style="text-align: center; margin-top: 20px;">
        Already have an account? <a href="Login.aspx">Login here</a>
    </p>
</div>
    
    <script type="text/javascript">
        function validateForm() {
            var fullName = document.getElementById('<%= txtFullName.ClientID %>').value;
            var email = document.getElementById('<%= txtEmail.ClientID %>').value;
            var password = document.getElementById('<%= txtPassword.ClientID %>').value;
            var confirmPassword = document.getElementById('<%= txtConfirmPassword.ClientID %>').value;

            // Check if required fields are empty
            if (fullName.trim() === "" || email.trim() === "" || password === "" || confirmPassword === "") {
                alert("Please fill in all required fields.");
                return false;
            }

            // Validate email format
            var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailPattern.test(email)) {
                alert("Please enter a valid email address.");
                return false;
            }

            // Validate password length
            if (password.length < 6) {
                alert("Password must be at least 6 characters long.");
                return false;
            }

            // Check if passwords match
            if (password !== confirmPassword) {
                alert("Passwords do not match.");
                return false;
            }

            return true;
        }
    </script>
    

</asp:Content>
