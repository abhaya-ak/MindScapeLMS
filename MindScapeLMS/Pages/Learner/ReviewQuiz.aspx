<%@ Page Title="Review Quiz" Language="C#" MasterPageFile="~/Pages/Learner/Learner.Master" AutoEventWireup="true" CodeBehind="ReviewQuiz.aspx.cs" Inherits="MindScapeLMS.Pages.Learner.ReviewQuiz" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container py-3">

        <!-- Back -->
        <asp:Button ID="btnBack" runat="server" Text="← Back to Results"
            CssClass="btn btn-light mb-3 shadow-sm" OnClick="btnBack_Click" />

        <!-- Quiz Overview -->
        <div class="minimal-card mb-4">
            <h4 class="fw-semibold mb-1">
                <asp:Label ID="lblQuizTitle" runat="server" />
            </h4>

            <span class="text-muted small">
                <asp:Label ID="lblAttemptInfo" runat="server" />
            </span>

            <hr class="soft-divider" />

            <div class="row text-center">
                <div class="col-6 col-md-3 mb-2">
                    <div class="stat-label">Score</div>
                    <div class="stat-value primary">
                        <asp:Label ID="lblScore" runat="server" />
                    </div>
                </div>
                <div class="col-6 col-md-3 mb-2">
                    <div class="stat-label">Correct</div>
                    <div class="stat-value success">
                        <asp:Label ID="lblCorrect" runat="server" />
                    </div>
                </div>
                <div class="col-6 col-md-3 mb-2">
                    <div class="stat-label">Status</div>
                    <div class="stat-value">
                        <asp:Label ID="lblStatus" runat="server" CssClass="badge" />
                    </div>
                </div>
                <div class="col-6 col-md-3 mb-2">
                    <div class="stat-label">Date</div>
                    <div class="text-muted small">
                        <asp:Label ID="lblDate" runat="server" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Error Message -->
        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-danger small">
    <asp:Label ID="lblMessage" runat="server" EnableViewState="false"></asp:Label>
</asp:Panel>

        <!-- Question Review List -->
        <asp:Repeater ID="rptQuestions" runat="server" OnItemDataBound="rptQuestions_ItemDataBound">
            <ItemTemplate>

                <div class='minimal-card mb-3 px-3 py-3' id="questionCard" runat="server">
                    <div class="d-flex justify-content-between align-items-start mb-2">
                        <h6 class="fw-semibold mb-0">
                            Q<%# Container.ItemIndex + 1 %>. <%# Eval("QuestionText") %>
                        </h6>

                        <asp:Label ID="lblQuestionStatus" runat="server" CssClass="badge small" />
                    </div>

                    <div class="options-group">

                        <!-- Option A -->
                        <div class="option-clean" id="optionA" runat="server">
                            <span class="letter">A.</span> <%# Eval("OptionA") %>
                            <asp:Label ID="lblOptionAIndicator" runat="server" CssClass="opt-indicator" />
                        </div>

                        <!-- Option B -->
                        <div class="option-clean" id="optionB" runat="server">
                            <span class="letter">B.</span> <%# Eval("OptionB") %>
                            <asp:Label ID="lblOptionBIndicator" runat="server" CssClass="opt-indicator" />
                        </div>

                        <!-- Option C -->
                        <div class="option-clean" id="optionC" runat="server">
                            <span class="letter">C.</span> <%# Eval("OptionC") %>
                            <asp:Label ID="lblOptionCIndicator" runat="server" CssClass="opt-indicator" />
                        </div>

                        <!-- Option D -->
                        <div class="option-clean" id="optionD" runat="server">
                            <span class="letter">D.</span> <%# Eval("OptionD") %>
                            <asp:Label ID="lblOptionDIndicator" runat="server" CssClass="opt-indicator" />
                        </div>

                    </div>

                    <!-- Explanation -->
                    <asp:Panel ID="pnlExplanation" runat="server" Visible="false" CssClass="explain-box mt-2">
                        <strong class="text-primary">Explanation:</strong>
                        <p class="small mb-0"><%# Eval("Explanation") %></p>
                    </asp:Panel>

                </div>

            </ItemTemplate>
        </asp:Repeater>

        <!-- Bottom buttons -->
        <div class="text-center mt-4">
            <asp:Button ID="btnRetakeQuiz" runat="server" Text="Retake Quiz"
                CssClass="btn btn-warning me-2" OnClick="btnRetakeQuiz_Click" />
            
            <asp:Button ID="btnBackToQuizzes" runat="server" Text="Back to My Quizzes"
                CssClass="btn btn-outline-secondary" OnClick="btnBackToQuizzes_Click" />
        </div>

    </div>

    <!-- Minimal UI Styles -->
    <style>

        .minimal-card {
            background: #fff;
            border-radius: 10px;
            padding: 20px;
            border: 1px solid #eee;
        }

        .soft-divider {
            border: none;
            border-top: 1px solid #f1f1f1;
            margin: 10px 0 20px;
        }

        .stat-label {
            font-size: 0.75rem;
            color: #777;
        }

        .stat-value {
            font-size: 1rem;
            font-weight: 600;
        }
        .stat-value.primary { color: #6a4ae2; }
        .stat-value.success { color: #28a745; }

        .options-group { margin-top: 8px; }

        .option-clean {
            padding: 10px 12px;
            border-radius: 6px;
            background: #fafafa;
            border: 1px solid #eee;
            margin-bottom: 8px;
            font-size: .9rem;
            position: relative;
        }

        .option-clean.correct {
            background: #e7f7ed;
            border-color: #5cb85c;
        }

        .option-clean.incorrect {
            background: #fdeaea;
            border-color: #d9534f;
        }

        .opt-indicator {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            font-size: 1rem;
            font-weight: bold;
        }

        .indicator-correct { color: #28a745; }
        .indicator-incorrect { color: #dc3545; }

        .letter {
            font-weight: 600;
            margin-right: 5px;
        }

        .explain-box {
            background: #f7faff;
            border-left: 3px solid #6a4ae2;
            padding: 10px 14px;
            border-radius: 6px;
        }

    </style>

</asp:Content>
