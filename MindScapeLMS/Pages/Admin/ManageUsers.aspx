<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="MindScapeLMS.Pages.Admin.ManageUsers" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Users container */
        .users-container {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            position: relative;
            z-index: 1;
        }

        /* Buttons */
        .btn {
            padding: 8px 16px;
            margin: 5px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }
        .btn-add { background: #4CAF50; color: white; }
        .btn-edit { background: #2196F3; color: white; }
        .btn-delete { background: #f44336; color: white; }
        .btn-cancel { background: #9E9E9E; color: white; }

        /* Grid */
        .gridview { width: 100%; border-collapse: collapse; margin-top: 20px; }
        .gridview th { background: #2196F3; color: white; padding: 12px; text-align: left; }
        .gridview td { padding: 10px; border-bottom: 1px solid #ddd; }
        .gridview tr:hover { background: #f5f5f5; }

        /* Messages */
        .message { padding: 10px; margin: 10px 0; border-radius: 4px; }
        .success { background: #e8f5e9; color: #2e7d32; }
        .error { background: #ffebee; color: #c62828; }

        /* Modal overlay */
        .modal-overlay {
            display: none;
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0,0,0,0.7);
            z-index: 99999;
        }

        .modal-overlay.active {
            display: block;
        }

        /* Modal */
        .modal {
            background: #fff;
            border-radius: 8px;
            padding: 30px;
            max-width: 900px;
            width: 90%;
            margin: 50px auto;
            position: relative;
            z-index: 100000;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
            max-height: 90vh;
            overflow-y: auto;
        }

        .modal h3 { 
            margin-top: 0; 
            margin-bottom: 20px;
            color: #333;
            font-size: 24px;
        }

        /* Form row for 2 columns on large screens */
        .form-row {
            display: grid;
            grid-template-columns: 1fr;
            gap: 15px;
            margin-bottom: 15px;
        }

        @media (min-width: 1024px) {
            .form-row {
                grid-template-columns: 1fr 1fr;
            }
        }

        /* Form groups */
        .form-group { margin-bottom: 0; }
        .form-group.full-width { grid-column: 1 / -1; }
        .form-group label { 
            display: block; 
            margin-bottom: 5px; 
            font-weight: 600;
            color: #555;
            font-size: 14px;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%; 
            padding: 10px; 
            border: 1px solid #ddd; 
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
        }
        
        .form-group input:focus, .form-group select:focus, .form-group textarea:focus {
            outline: none;
            border-color: #2196F3;
            box-shadow: 0 0 0 3px rgba(33, 150, 243, 0.1);
        }

        .form-actions {
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #eee;
            display: flex;
            gap: 10px;
            justify-content: flex-end;
        }

        .validation-summary-errors { 
            color: red; 
            margin-bottom: 10px;
            background: #ffebee;
            padding: 10px;
            border-radius: 4px;
        }
        .validation-error { 
            color: red; 
            font-size: 12px; 
            display: block;
            margin-top: 5px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="users-container">
        <h1>Manage Users</h1>
        <asp:Label ID="lblMessage" runat="server" Visible="false" />

        <asp:Button ID="btnShowAddForm" Text="Add New User" CssClass="btn btn-add" 
            OnClientClick="showModal(); return false;" runat="server" />

        <!-- Modal -->
        <div id="modalOverlay" class="modal-overlay" runat="server">
            <div class="modal" id="formSection" runat="server">
                <h3>
                    <asp:Label ID="lblFormTitle" runat="server" Text="Add New User" />
                </h3>

                <asp:ValidationSummary ID="ValidationSummary1" runat="server" 
                    CssClass="validation-summary-errors" 
                    HeaderText="Please fix the following errors:" 
                    ValidationGroup="UserForm" />

                <asp:HiddenField ID="hfUserID" runat="server" />

                <!-- Row 1: Full Name and Email -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Full Name *</label>
                        <asp:TextBox ID="txtFullName" runat="server" MaxLength="100" />
                        <asp:RequiredFieldValidator ID="rfvFullName" runat="server"
                            ControlToValidate="txtFullName"
                            ErrorMessage="Full name is required"
                            CssClass="validation-error"
                            Display="Dynamic"
                            ValidationGroup="UserForm" />
                    </div>

                    <div class="form-group">
                        <label>Email *</label>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" MaxLength="100" />
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Email is required"
                            CssClass="validation-error"
                            Display="Dynamic"
                            ValidationGroup="UserForm" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Invalid email format"
                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                            CssClass="validation-error"
                            Display="Dynamic"
                            ValidationGroup="UserForm" />
                    </div>
                </div>

                <!-- Row 2: Password and Role -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Password <span id="passwordNote" style="font-weight: normal; font-size: 12px; color: #666;">(leave blank to keep current when editing)</span></label>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" MaxLength="50" />
                        <asp:CustomValidator ID="cvPassword" runat="server"
                            ControlToValidate="txtPassword"
                            ErrorMessage="Password is required for new users"
                            CssClass="validation-error"
                            Display="Dynamic"
                            ValidationGroup="UserForm"
                            ClientValidationFunction="validatePassword" />
                    </div>

                    <div class="form-group">
                        <label>Role *</label>
                        <asp:DropDownList ID="ddlRole" runat="server">
                            <asp:ListItem Value="Learner" Text="Learner" />
                            <asp:ListItem Value="Admin" Text="Admin" />
                        </asp:DropDownList>
                    </div>
                </div>

                <!-- Row 3: Age and Date of Birth -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Age</label>
                        <asp:TextBox ID="txtAge" runat="server" TextMode="Number" />
                        <asp:RangeValidator ID="rvAge" runat="server"
                            ControlToValidate="txtAge"
                            ErrorMessage="Age must be between 1 and 120"
                            MinimumValue="1"
                            MaximumValue="120"
                            Type="Integer"
                            CssClass="validation-error"
                            Display="Dynamic"
                            ValidationGroup="UserForm" />
                    </div>

                    <div class="form-group">
                        <label>Date of Birth</label>
                        <asp:TextBox ID="txtDateOfBirth" runat="server" TextMode="Date" />
                    </div>
                </div>

                <!-- Row 4: Address (Full Width) -->
                <div class="form-row">
                    <div class="form-group full-width">
                        <label>Address</label>
                        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3" MaxLength="255" />
                    </div>
                </div>

                <!-- Row 5: Status (Full Width) -->
                <div class="form-row">
                    <div class="form-group full-width">
                        <asp:CheckBox ID="chkIsActive" runat="server" Text=" Active" Checked="true" />
                    </div>
                </div>

                <!-- Action Buttons -->
                <div class="form-actions">
                    <asp:Button ID="btnCancel" Text="Cancel" CssClass="btn btn-cancel" 
                        OnClick="btnCancel_Click" CausesValidation="false" runat="server" />
                    <asp:Button ID="btnSave" Text="Save User" CssClass="btn btn-add" 
                        OnClick="btnSave_Click" ValidationGroup="UserForm" runat="server" />
                </div>
            </div>
        </div>

        <!-- Users GridView -->
        <asp:GridView ID="gvUsers" runat="server"
            AutoGenerateColumns="False"
            CssClass="gridview"
            OnRowCommand="gvUsers_RowCommand"
            DataKeyNames="UserID">
            <Columns>
                <asp:BoundField DataField="UserID" HeaderText="ID" />
                <asp:BoundField DataField="FullName" HeaderText="Full Name" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="Role" HeaderText="Role" />
                <asp:BoundField DataField="Age" HeaderText="Age" />
                <asp:BoundField DataField="CreatedAt" HeaderText="Created Date" DataFormatString="{0:yyyy-MM-dd}" />
                <asp:CheckBoxField DataField="IsActive" HeaderText="Active" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnEdit" Text="Edit" CommandName="EditUser"
                            CommandArgument='<%# Eval("UserID") %>'
                            CssClass="btn btn-edit"
                            CausesValidation="false"
                            runat="server" />
                        <asp:Button ID="btnDelete" Text="Delete" CommandName="DeleteUser"
                            CommandArgument='<%# Eval("UserID") %>'
                            CssClass="btn btn-delete"
                            OnClientClick="return confirm('Are you sure you want to delete this user?');"
                            CausesValidation="false"
                            runat="server" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

    <script>
        // Show modal
        function showModal() {
            var modal = document.getElementById('<%= modalOverlay.ClientID %>');
            modal.classList.add('active');
        }

        // Hide modal
        function hideModal() {
            var modal = document.getElementById('<%= modalOverlay.ClientID %>');
            modal.classList.remove('active');
        }

        // Custom password validation
        function validatePassword(sender, args) {
            var userId = document.getElementById('<%= hfUserID.ClientID %>').value;
            var password = document.getElementById('<%= txtPassword.ClientID %>').value;
            
            // If editing (userId exists), password is optional
            if (userId && userId !== '') {
                args.IsValid = true;
            } else {
                // If adding new user, password is required
                args.IsValid = password.trim() !== '';
            }
        }

        // Close modal when clicking outside
        document.addEventListener('DOMContentLoaded', function() {
            var modal = document.getElementById('<%= modalOverlay.ClientID %>');
            if (modal) {
                modal.addEventListener('click', function (e) {
                    if (e.target === modal) {
                        hideModal();
                    }
                });
            }
        });
    </script>
</asp:Content>