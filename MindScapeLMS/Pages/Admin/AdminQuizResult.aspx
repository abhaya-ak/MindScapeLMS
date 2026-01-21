<%@ Page Title="Quiz Result"
    Language="C#"
    MasterPageFile="~/Pages/Admin/Admin.Master"
    AutoEventWireup="true"
    CodeBehind="AdminQuizResult.aspx.cs"
    Inherits="MindScapeLMS.Pages.Admin.AdminQuizResult" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-md-8">

            <asp:Label ID="lblMessage" runat="server" Visible="false" />

            <asp:Panel ID="pnlResult" runat="server" Visible="false">

                <!-- Header -->
                <div class="card mb-3">
                    <div class="card-header bg-dark text-white">
                        <h4 class="mb-0">
                            <asp:Label ID="lblQuizTitle" runat="server" />
                        </h4>
                        <small>
                            <asp:Label ID="lblAttemptNumber" runat="server" />
                        </small>
                    </div>
                </div>

                <!-- Status -->
                <asp:Panel ID="pnlPassStatus" runat="server">
                    <h3>
                        <asp:Label ID="lblPassStatusIcon" runat="server" CssClass="me-2" />
                        <asp:Label ID="lblPassStatusMessage" runat="server" />
                    </h3>
                </asp:Panel>

                <!-- Details -->
                <div class="card mb-4">
                    <div class="card-body">
                        <div class="row text-center">
                            <div class="col-md-3">
                                <h6>Score</h6>
                                <h3><asp:Label ID="lblScore" runat="server" /></h3>
                            </div>
                            <div class="col-md-3">
                                <h6>Correct</h6>
                                <h3><asp:Label ID="lblCorrectAnswers" runat="server" /></h3>
                            </div>
                            <div class="col-md-3">
                                <h6>Status</h6>
                                <h3><asp:Label ID="lblPassStatus" runat="server" /></h3>
                            </div>
                            <div class="col-md-3">
                                <h6>Time</h6>
                                <h3><asp:Label ID="lblTimeSpent" runat="server" /></h3>
                            </div>
                        </div>

                        <hr />

                        <p><strong>Started:</strong> <asp:Label ID="lblAttemptDate" runat="server" /></p>
                        <p><strong>Completed:</strong> <asp:Label ID="lblCompletedDate" runat="server" /></p>

                        <asp:Label ID="lblBestScore" runat="server"
                            CssClass="badge bg-info fs-6" />
                    </div>
                </div>

                <!-- Previous Attempts -->
                <asp:Panel ID="pnlPreviousAttempts" runat="server" Visible="false" CssClass="card mb-4">
                    <div class="card-header">
                        <h5>Previous Attempts</h5>
                    </div>
                    <div class="card-body">
                        <asp:Repeater ID="rptPreviousAttempts" runat="server">
                            <ItemTemplate>
                                <div class="border rounded p-2 mb-2">
                                    Attempt <%# Eval("AttemptNumber") %> —
                                    <%# Eval("Score") %>% —
                                    <%# Convert.ToBoolean(Eval("IsPassed")) ? "Passed" : "Failed" %>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </asp:Panel>

                <!-- Back -->
                <div class="text-center">
                    <asp:Button ID="btnBack" runat="server"
                        Text="Back to Attempts"
                        CssClass="btn btn-secondary"
                        OnClick="btnBack_Click" />
                </div>

            </asp:Panel>
        </div>
    </div>
</div>
</asp:Content>
