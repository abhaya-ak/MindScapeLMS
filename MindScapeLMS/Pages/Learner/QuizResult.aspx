<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Learner/Learner.Master" AutoEventWireup="true" CodeBehind="QuizResult.aspx.cs" Inherits="MindScapeLMS.Pages.Learner.QuizResult" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <!-- Message Area -->
                <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false" />

                <!-- Result Panel -->
                <asp:Panel ID="pnlResult" runat="server">
                    <!-- Quiz Header -->
                    <div class="card mb-3">
                        <div class="card-header bg-primary text-white">
                            <h3 class="mb-0">
                                <asp:Label ID="lblQuizTitle" runat="server" />
                            </h3>
                            <small>
                                <asp:Label ID="lblAttemptNumber" runat="server" />
                            </small>
                        </div>
                    </div>

                    <!-- Pass/Fail Status -->
                    <asp:Panel ID="pnlPassStatus" runat="server" CssClass="alert text-center mb-4">
                        <h2 class="mb-0">
                            <asp:Label ID="lblPassStatusIcon" runat="server" CssClass="me-2" />
                            <asp:Label ID="lblPassStatusMessage" runat="server" />
                        </h2>
                    </asp:Panel>

                    <!-- Score Details -->
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5 class="mb-0">Result Details</h5>
                        </div>
                        <div class="card-body">
                            <div class="row text-center">
                                <div class="col-md-3 mb-3">
                                    <div class="border rounded p-3">
                                        <h6 class="text-muted mb-2">Score</h6>
                                        <h3 class="text-primary mb-0">
                                            <asp:Label ID="lblScore" runat="server" />
                                        </h3>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <div class="border rounded p-3">
                                        <h6 class="text-muted mb-2">Correct Answers</h6>
                                        <h3 class="text-success mb-0">
                                            <asp:Label ID="lblCorrectAnswers" runat="server" />
                                        </h3>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <div class="border rounded p-3">
                                        <h6 class="text-muted mb-2">Status</h6>
                                        <h3 class="mb-0">
                                            <asp:Label ID="lblPassStatus" runat="server" />
                                        </h3>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <div class="border rounded p-3">
                                        <h6 class="text-muted mb-2">Time Spent</h6>
                                        <h3 class="text-info mb-0">
                                            <asp:Label ID="lblTimeSpent" runat="server" />
                                        </h3>
                                    </div>
                                </div>
                            </div>

                            <hr />

                            <div class="row">
                                <div class="col-md-6">
                                    <p class="mb-1">
                                        <strong>Started:</strong> 
                                        <asp:Label ID="lblAttemptDate" runat="server" />
                                    </p>
                                    <p class="mb-1">
                                        <strong>Completed:</strong> 
                                        <asp:Label ID="lblCompletedDate" runat="server" />
                                    </p>
                                </div>
                                <div class="col-md-6 text-end">
                                    <asp:Label ID="lblBestScore" runat="server" CssClass="badge bg-info text-white fs-6" />
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Previous Attempts -->
                    <asp:Panel ID="pnlPreviousAttempts" runat="server" Visible="false" CssClass="card mb-4">
                        <div class="card-header">
                            <h5 class="mb-0">Previous Attempts</h5>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-striped table-hover">
                                    <thead>
                                        <tr>
                                            <th>Attempt</th>
                                            <th>Score</th>
                                            <th>Correct</th>
                                            <th>Status</th>
                                            <th>Date</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <asp:Repeater ID="rptPreviousAttempts" runat="server">
                                            <ItemTemplate>
                                                <tr>
                                                    <td>#<%# Eval("AttemptNumber") %></td>
                                                    <td><strong><%# Eval("Score") %>%</strong></td>
                                                    <td><%# Eval("CorrectAnswers") %> / <%# Eval("TotalQuestions") %></td>
                                                    <td>
                                                        <span class='badge <%# Convert.ToBoolean(Eval("IsPassed")) ? "bg-success" : "bg-danger" %>'>
                                                            <%# Convert.ToBoolean(Eval("IsPassed")) ? "Passed" : "Failed" %>
                                                        </span>
                                                    </td>
                                                    <td><%# Convert.ToDateTime(Eval("AttemptedAt")).ToString("MMM dd, yyyy") %></td>
                                                </tr>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </asp:Panel>

                    <!-- Action Buttons -->
                    <div class="card">
                        <div class="card-body text-center">
                            <asp:Button ID="btnViewQuestions" runat="server" Text="Review Questions & Answers" 
                                CssClass="btn btn-info btn-lg me-2 mb-2" OnClick="btnViewQuestions_Click" />
                            
                            <asp:Button ID="btnRetakeQuiz" runat="server" Text="Retake Quiz" 
                                CssClass="btn btn-warning btn-lg me-2 mb-2" OnClick="btnRetakeQuiz_Click" />
                            
                            <asp:Button ID="btnBackToQuizzes" runat="server" Text="Back to My Quizzes" 
                                CssClass="btn btn-secondary btn-lg mb-2" OnClick="btnBackToQuizzes_Click" />
                        </div>
                    </div>
                </asp:Panel>
            </div>
        </div>
    </div>

    <style>
        .card {
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .border.rounded.p-3 {
            background-color: #f8f9fa;
            transition: transform 0.2s;
        }
        
        .border.rounded.p-3:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        
        h3 {
            font-weight: bold;
        }
    </style>
</asp:Content>