<%@ Page Title="My Quizzes"
    Language="C#"
    MasterPageFile="~/Pages/Learner/Learner.Master"
    AutoEventWireup="true"
    CodeBehind="MyQuiz.aspx.cs"
    Inherits="MindScapeLMS.Pages.Learner.MyQuiz" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-header">
        <h2 class="title">My Quizzes</h2>
        <p class="subtitle">Track your progress and continue learning</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-dismissible fade show" Visible="false" />

    <!-- Search Filters -->
    <div class="card search-card mb-4" id="searchPanel" runat="server">
        <div class="card-body">
            <div class="row g-3 align-items-end">

                <div class="col-lg-8">
                    <label class="form-label">Search Untaken Quizzes</label>
                    <div class="input-group">
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by quiz title or module..." />
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
                        <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-outline-secondary" OnClick="btnClear_Click" />
                    </div>
                </div>

                <div class="col-lg-4 text-lg-end">
                    <div class="btn-group filter-buttons">
                        <asp:Button ID="btnShowAll" runat="server" Text="Show All" CssClass="btn btn-outline-primary" OnClick="btnShowAll_Click" />
                        <asp:Button ID="btnShowTaken" runat="server" Text="Taken" CssClass="btn btn-outline-success" OnClick="btnShowTaken_Click" />
                        <asp:Button ID="btnShowUntaken" runat="server" Text="Untaken" CssClass="btn btn-outline-info" OnClick="btnShowUntaken_Click" />
                    </div>
                </div>

            </div>
        </div>
    </div>

    <!-- TAKEN QUIZZES -->
    <div class="section-header">
        <h3>Taken Quizzes</h3>
        <span class="badge bg-primary">
            <asp:Label ID="lblTakenCount" runat="server" /> taken
        </span>
    </div>

    <asp:Repeater ID="rptTakenQuizzes" runat="server" OnItemCommand="rptQuizzes_ItemCommand">
        <ItemTemplate>
            <div class="quiz-card taken">
                <div class="quiz-info">
                    <h4><%# Eval("QuizTitle") %></h4>
                    <div class="tags">
                        <span class="badge bg-secondary">Module: <%# Eval("ModuleTitle") %></span>
                        <span class='badge <%# Convert.ToBoolean(Eval("IsPassed")) ? "bg-success" : "bg-danger" %>'>
                            <%# Convert.ToBoolean(Eval("IsPassed")) ? "Passed" : "Failed" %> - <%# Eval("Score") %>%
                        </span>
                    </div>
                    <p class="tiny-text text-muted">
                        Best: <%# Eval("Score") %>% | Attempts: <%# Eval("AttemptCount") %> | Last: <%# FormatDate(Eval("LastAttempt")) %>
                    </p>
                </div>

                <div class="quiz-actions">
                    <asp:Button runat="server" Text="Review" CommandName="review" CommandArgument='<%# Eval("UserQuizID") %>' CssClass="btn btn-outline-info" />
                    <asp:Button runat="server" Text="Retake" CommandName="take" CommandArgument='<%# Eval("QuizID") %>' CssClass="btn btn-outline-warning" />
                    <asp:Button runat="server" Text="Results" CommandName="viewresults" CommandArgument='<%# Eval("UserQuizID") %>' CssClass="btn btn-primary" />
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <asp:Panel ID="pnlNoTakenQuizzes" runat="server" Visible="false" CssClass="empty-panel">
        <h5>No Taken Quizzes Yet</h5>
        <p>You haven't attempted any quizzes. Start with an untaken quiz!</p>
    </asp:Panel>

    <!-- UNTAKEN QUIZZES -->
    <div class="section-header mt-5">
        <h3>Untaken Quizzes</h3>
        <span class="badge bg-info">
            <asp:Label ID="lblUntakenCount" runat="server" /> available
        </span>
    </div>

    <asp:Repeater ID="rptUntakenQuizzes" runat="server" OnItemCommand="rptQuizzes_ItemCommand">
        <ItemTemplate>
            <div class="quiz-card untaken">
                <div class="quiz-info">
                    <h4><%# Eval("QuizTitle") %></h4>
                    <span class="badge bg-secondary">Module: <%# Eval("ModuleTitle") %></span>
                    <p class="tiny-text text-muted mt-1">Not attempted yet</p>
                </div>

                <div class="quiz-actions">
                    <asp:Button runat="server" Text="Take Quiz" CommandName="take" CommandArgument='<%# Eval("QuizID") %>' CssClass="btn btn-success" />
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <asp:Panel ID="pnlNoUntakenQuizzes" runat="server" Visible="false" CssClass="empty-panel">
        <h5>All Quizzes Completed</h5>
        <p>You're fully caught up — great job!</p>
    </asp:Panel>

    <!-- STYLING -->
    <style>
        /* Page header */
        .page-header {
            margin-bottom: 30px;
        }

        .title {
            font-size: 32px;
            font-weight: 700;
            color: #6B2CF5;
        }

        .subtitle {
            color: #666;
            font-size: 15px;
        }

        /* Search Card */
        .search-card {
            border-left: 5px solid #6B2CF5;
            background: #faf8ff;
        }

        .filter-buttons .btn {
            min-width: 110px;
        }

        /* Section Header */
        .section-header {
            margin: 35px 0 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        /* Quiz Card Layout */
        .quiz-card {
            background: #fff;
            padding: 20px;
            border-radius: 14px;
            margin-bottom: 18px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.07);
            display: flex;
            justify-content: space-between;
            gap: 20px;
            border-left: 5px solid transparent;
            transition: 180ms ease;
        }

        .quiz-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.12);
        }

        .quiz-card.taken {
            border-left-color: #6C63FF;
        }

        .quiz-card.untaken {
            border-left-color: #00BCD4;
        }

        .quiz-info h4 {
            margin: 0 0 5px;
        }

        .tiny-text {
            font-size: 13px;
        }

        .quiz-actions .btn {
            width: 120px;
            margin-bottom: 8px;
        }

        .empty-panel {
            padding: 25px;
            background: #f7f7ff;
            border-left: 4px solid #6B2CF5;
            border-radius: 10px;
            margin-top: 10px;
        }
    </style>

</asp:Content>
