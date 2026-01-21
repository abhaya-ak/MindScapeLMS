<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageQuestions.aspx.cs" Inherits="MindScapeLMS.Pages.Admin.ManageQuestions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Main Container */
        .questions-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 20px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        h1 {
            font-size: 1.8rem;
            margin-bottom: 20px;
            font-weight: 600;
        }

        /* Message */
        #<%= lblMessage.ClientID %> {
            display: block;
            margin-bottom: 15px;
            color: #4CAF50;
            font-weight: 500;
        }

        /* Buttons */
        .btn {
            padding: 8px 16px;
            border-radius: 6px;
            border: none;
            cursor: pointer;
            font-size: 0.9rem;
            transition: 0.2s ease;
        }
        .btn-add { background: #4CAF50; color: #fff; }
        .btn-add:hover { background: #45a049; }
        .btn-edit { background: #2196F3; color: #fff; }
        .btn-edit:hover { background: #1e88e5; }
        .btn-delete { background: #f44336; color: #fff; }
        .btn-delete:hover { background: #e53935; }
        .btn-cancel { background: #9E9E9E; color: #fff; }
        .btn-cancel:hover { background: #757575; }

        /* GridView */
        .gridview {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }
        .gridview th {
            background: #1976D2;
            color: #fff;
            padding: 12px;
            text-align: left;
            font-weight: 500;
        }
        .gridview td {
            padding: 10px;
            border-bottom: 1px solid #eee;
        }
        .gridview tr:hover {
            background: #f9f9f9;
        }

        /* Modal Styles */
        .modal {
            display: none;
            position: fixed;
            z-index: 999;
            left: 0; top: 0;
            width: 100%; height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.5);
            padding-top: 50px;
        }
        .modal-content {
            background-color: #fff;
            margin: auto;
            border-radius: 10px;
            padding: 30px 25px;
            width: 90%;
            max-width: 600px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            position: relative;
        }
        .modal h3 {
            margin-top: 0;
            font-weight: 600;
            margin-bottom: 20px;
        }
        .close-modal {
            position: absolute;
            top: 15px;
            right: 20px;
            font-size: 1.5rem;
            color: #aaa;
            cursor: pointer;
            transition: 0.2s;
        }
        .close-modal:hover { color: #000; }

        /* Form Fields */
        .form-group {
            margin-bottom: 18px;
        }
        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: 500;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 10px 12px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 0.95rem;
            box-sizing: border-box;
            transition: 0.2s ease;
        }
        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #2196F3;
            box-shadow: 0 0 0 2px rgba(33,150,243,0.2);
        }

        .form-row {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }
        .form-row .form-group {
            flex: 1;
            min-width: 45%;
        }

        @media (max-width: 600px) {
            .form-row {
                flex-direction: column;
            }
            .form-row .form-group {
                min-width: 100%;
            }

        }
         .validation-error {
     color: #f44336;
     font-size: 0.85rem;
 }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="questions-container">
        <h1>Manage Questions for Quiz: <asp:Label ID="lblQuizTitle" runat="server" Text="" /></h1>

        <asp:Label ID="lblMessage" runat="server" Visible="false" />

        <asp:Button ID="btnShowAddForm" Text="Add New Question" CssClass="btn btn-add" OnClientClick="openModal(); return false;" runat="server" />

        <!-- Modal Form -->
        <div id="questionModal" runat="server" class="modal">
            <div class="modal-content">
                <span class="close-modal" onclick="closeModal();">&times;</span>
                <h3><asp:Label ID="lblFormTitle" runat="server" Text="Add New Question" /></h3>

                <asp:HiddenField ID="hfQuestionID" runat="server" />

                <asp:ValidationSummary ID="vsSummary" runat="server" CssClass="validation-error" />

                <div class="form-group">
                    <label>Question Text <span class="required">*</span></label>
                    <asp:TextBox ID="txtQuestionText" runat="server" TextMode="MultiLine" Rows="3" />
                    <asp:RequiredFieldValidator ID="rfvQuestionText" runat="server" ControlToValidate="txtQuestionText"
                        ErrorMessage="Question text is required." CssClass="validation-error" Display="Dynamic" />
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Option A <span class="required">*</span></label>
                        <asp:TextBox ID="txtOptionA" runat="server" />
                        <asp:RequiredFieldValidator ID="rfvOptionA" runat="server" ControlToValidate="txtOptionA"
                            ErrorMessage="Option A is required." CssClass="validation-error" Display="Dynamic" />
                    </div>
                    <div class="form-group">
                        <label>Option B <span class="required">*</span></label>
                        <asp:TextBox ID="txtOptionB" runat="server" />
                        <asp:RequiredFieldValidator ID="rfvOptionB" runat="server" ControlToValidate="txtOptionB"
                            ErrorMessage="Option B is required." CssClass="validation-error" Display="Dynamic" />
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Option C <span class="required">*</span></label>
                        <asp:TextBox ID="txtOptionC" runat="server" />
                        <asp:RequiredFieldValidator ID="rfvOptionC" runat="server" ControlToValidate="txtOptionC"
                            ErrorMessage="Option C is required." CssClass="validation-error" Display="Dynamic" />
                    </div>
                    <div class="form-group">
                        <label>Option D <span class="required">*</span></label>
                        <asp:TextBox ID="txtOptionD" runat="server" />
                        <asp:RequiredFieldValidator ID="rfvOptionD" runat="server" ControlToValidate="txtOptionD"
                            ErrorMessage="Option D is required." CssClass="validation-error" Display="Dynamic" />
                    </div>
                </div>

                <div class="form-group">
                    <label>Correct Option (A/B/C/D) <span class="required">*</span></label>
                    <asp:TextBox ID="txtCorrectOption" runat="server" MaxLength="1" />
                    <asp:RequiredFieldValidator ID="rfvCorrectOption" runat="server" ControlToValidate="txtCorrectOption"
                        ErrorMessage="Correct option is required." CssClass="validation-error" Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="revCorrectOption" runat="server" ControlToValidate="txtCorrectOption"
                        ErrorMessage="Correct option must be A, B, C, or D." CssClass="validation-error"
                        ValidationExpression="^[A-Da-d]{1}$" Display="Dynamic" />
                </div>

                <div class="form-group">
                    <label>Explanation</label>
                    <asp:TextBox ID="txtExplanation" runat="server" TextMode="MultiLine" Rows="3" />
                </div>

                <asp:Button ID="btnSave" Text="Save Question" CssClass="btn btn-add" OnClick="btnSave_Click" runat="server" />
                <asp:Button ID="btnCancel" Text="Cancel" CssClass="btn btn-cancel" OnClientClick="closeModal(); return false;" runat="server" CausesValidation="false" />
            </div>
        </div>

        <!-- GridView and Back button same as before -->
        <asp:GridView ID="gvQuestions" runat="server"
            AutoGenerateColumns="False"
            CssClass="gridview"
            OnRowCommand="gvQuestions_RowCommand"
            DataKeyNames="QuestionID">
            <Columns>
                <asp:BoundField DataField="QuestionID" HeaderText="ID" />
                <asp:BoundField DataField="QuestionText" HeaderText="Question" />
                <asp:BoundField DataField="OptionA" HeaderText="A" />
                <asp:BoundField DataField="OptionB" HeaderText="B" />
                <asp:BoundField DataField="OptionC" HeaderText="C" />
                <asp:BoundField DataField="OptionD" HeaderText="D" />
                <asp:BoundField DataField="CorrectOption" HeaderText="Correct" />
                <asp:BoundField DataField="OrderIndex" HeaderText="Order" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnEdit" Text="Edit" CommandName="EditQuestion" CommandArgument='<%# Eval("QuestionID") %>' CssClass="btn btn-edit" CausesValidation="false" runat="server" />
                        <asp:Button ID="btnDelete" Text="Delete" CommandName="DeleteQuestion" CommandArgument='<%# Eval("QuestionID") %>' CssClass="btn btn-delete" CausesValidation="false" OnClientClick="return confirm('Delete this question?');" runat="server" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <asp:Button ID="btnBack" Text="Back to Quizzes" CssClass="btn btn-cancel" OnClick="btnBack_Click" runat="server" />
    </div>

    <script type="text/javascript">
        function openModal() {
            document.getElementById('<%= questionModal.ClientID %>').style.display = 'block';
        }
        function closeModal() {
            document.getElementById('<%= questionModal.ClientID %>').style.display = 'none';
        }

        window.onclick = function(event) {
            var modal = document.getElementById('<%= questionModal.ClientID %>');
            if (event.target === modal) {
                closeModal();
            }
        }
    </script>
</asp:Content>

