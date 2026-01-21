<%@ Page Title="Take Quiz"
    Language="C#"
    MasterPageFile="~/Pages/Learner/Learner.Master"
    AutoEventWireup="true"
    CodeBehind="TakeQuiz.aspx.cs"
    Inherits="MindScapeLMS.Pages.Learner.TakeQuiz" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <div class="row">
            <div class="col-md-12">
                <!-- Quiz Header -->
                <div class="card mb-4">
                    <div class="card-header bg-primary text-white">
                        <h3 class="mb-0"><asp:Label ID="lblQuizTitle" runat="server" /></h3>
                    </div>
                    <div class="card-body">
                        <asp:Label ID="lblQuizDescription" runat="server" CssClass="text-muted d-block mb-3" />
                        <div class="row">
                            <div class="col-md-6">
                                <asp:Label ID="lblPassingScore" runat="server" CssClass="badge bg-info text-white me-2" />
                                <asp:Label ID="lblTotalQuestions" runat="server" CssClass="badge bg-secondary text-white" />
                            </div>
                            <div class="col-md-6 text-end">
                                <asp:Label ID="lblAttemptInfo" runat="server" CssClass="text-muted" Visible="false" />
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Message Area -->
                <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

                <!-- Quiz Questions -->
                <div class="card">
                    <div class="card-body">
                        <asp:Repeater ID="rptQuestions" runat="server" OnItemDataBound="rptQuestions_ItemDataBound">
                            <ItemTemplate>
                                <div class="quiz-question mb-4 p-3 border rounded">
                                    <h5 class="mb-3">
                                        <asp:Label ID="lblQuestionNumber" runat="server" CssClass="badge bg-primary me-2" />
                                        <asp:Label ID="lblQuestionText" runat="server" Text='<%# Eval("QuestionText") %>' />
                                    </h5>
                                    
                                    <div class="option-list">
                                        <asp:RadioButtonList ID="rbOptions" runat="server" CssClass="option-radio-list" RepeatLayout="UnorderedList">
                                        </asp:RadioButtonList>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <!-- Submit Buttons -->
                <div class="card mt-3">
                    <div class="card-body text-center">
                        <asp:Button ID="btnSubmit" runat="server" Text="Submit Quiz" 
                            CssClass="btn btn-success btn-lg me-2" OnClick="btnSubmit_Click" 
                            OnClientClick="return confirm('Are you sure you want to submit? You cannot change your answers after submission.');" />
                        
                        <asp:Button ID="btnCancel" runat="server" Text="Cancel" 
                            CssClass="btn btn-secondary btn-lg" OnClick="btnCancel_Click" 
                            CausesValidation="false" />
                    </div>
                </div>
            </div>
        </div>
    </div>

    <style>
        /* Question card */
        .quiz-question {
            background-color: #fdfdfd;
            transition: all 0.2s ease;
        }
        .quiz-question:hover {
            background-color: #f7f5ff;
        }

        /* Hide native radio buttons */
        .option-radio-list input[type="radio"] {
            position: absolute;
            opacity: 0;
            pointer-events: none;
        }

        /* Style the labels like cards */
        .option-radio-list label {
            display: flex;
            align-items: center;
            padding: 12px 16px;
            border-radius: 10px;
            margin-bottom: 12px;
            background: #fff;
            border: 1px solid #e6e6e6;
            cursor: pointer;
            transition: all 0.2s ease;
            font-size: 0.97rem;
            position: relative;
        }
        .option-radio-list label:hover {
            background-color: #f5f0ff;
            border-color: #d6c7ff;
        }

        /* Checked state styling */
        .option-radio-list input[type="radio"]:checked + label {
            background-color: #f0eaff;
            border-color: #6f42c1;
            box-shadow: 0 0 0 2px rgba(111,66,193,0.12);
            font-weight: 500;
        }

        /* Optional checkmark */
        .option-radio-list input[type="radio"]:checked + label::after {
            content: '✓';
            position: absolute;
            right: 16px;
            font-weight: bold;
            color: #6f42c1;
        }

        /* Question header */
        .quiz-question h5 {
            color: #333;
        }

        /* Remove default list styles */
        .option-radio-list ul {
            list-style: none;
            padding-left: 0;
            margin: 0;
        }
    </style>
</asp:Content>
