<%@ Page Title="User Quiz Review"
    Language="C#"
    MasterPageFile="~/Pages/Admin/Admin.Master"
    AutoEventWireup="true"
    CodeBehind="UserQuizReview.aspx.cs"
    Inherits="MindScapeLMS.Pages.Admin.UserQuizReview" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container-fluid mt-4">
        <h2>User Quiz Review & Reports</h2>
        <p class="text-muted">Search and review all user quiz attempts</p>

        <!-- Filters -->
        <div class="card mb-4">
            <div class="card-body row">
                <div class="col-md-4">
                    <label>User</label>
                    <asp:DropDownList ID="ddlUsers" runat="server"
                        CssClass="form-select"
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlUsers_SelectedIndexChanged" />
                </div>

                <div class="col-md-4">
                    <label>Quiz</label>
                    <asp:DropDownList ID="ddlQuizzes" runat="server"
                        CssClass="form-select"
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlQuizzes_SelectedIndexChanged" />
                </div>

                <div class="col-md-4">
                    <label>Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server"
                        CssClass="form-select"
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                        <asp:ListItem Text="All" Value="All" Selected="True" />
                        <asp:ListItem Text="Passed" Value="Passed" />
                        <asp:ListItem Text="Failed" Value="Failed" />
                    </asp:DropDownList>
                </div>
            </div>
        </div>

        <asp:Label ID="lblMessage" runat="server" Visible="false" />

        <!-- Grid -->
        <asp:GridView ID="gvQuizAttempts"
            runat="server"
            CssClass="table table-striped"
            AutoGenerateColumns="false"
            AllowPaging="true"
            PageSize="20"
            OnPageIndexChanging="gvQuizAttempts_PageIndexChanging"
            OnRowCommand="gvQuizAttempts_RowCommand">

            <Columns>

                <asp:BoundField DataField="UserQuizID" Visible="false" />

                <asp:BoundField DataField="UserName" HeaderText="User" />
                <asp:BoundField DataField="QuizTitle" HeaderText="Quiz" />
                <asp:BoundField DataField="Score" HeaderText="Score (%)" />

                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <%# Convert.ToBoolean(Eval("IsPassed")) ? "PASSED" : "FAILED" %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button runat="server"
                            Text="View"
                            CommandName="ViewDetails"
                            CommandArgument='<%# Eval("UserQuizID") %>'
                            CssClass="btn btn-sm btn-info" />

                        <asp:Button runat="server"
                            Text="Delete"
                            CommandName="DeleteAttempt"
                            CommandArgument='<%# Eval("UserQuizID") %>'
                            CssClass="btn btn-sm btn-danger"
                            OnClientClick="return confirm('Delete this attempt?');" />
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>
        </asp:GridView>
    </div>

</asp:Content>
