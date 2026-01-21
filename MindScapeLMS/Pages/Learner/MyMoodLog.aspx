<%@ Page Title="My Mood Logs" 
    Language="C#" 
    MasterPageFile="~/Pages/Learner/Learner.Master" 
    AutoEventWireup="true" 
    CodeBehind="MyMoodLog.aspx.cs" 
    Inherits="MindScapeLMS.Pages.Learner.MyMoodLog" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        /* PAGE HEADER */
        .page-header {
            margin-bottom: 25px;
        }

        .page-header h2 {
            font-size: 30px;
            font-weight: 700;
            color: #6B2CF5;
        }

        /* CARD STYLE */
        .mood-card {
            background: #fff;
            padding: 18px;
            border-radius: 12px;
            margin-bottom: 15px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.06);
            border-left: 5px solid #6B2CF5;
            cursor: pointer;
            transition: 0.2s ease;
        }

        .mood-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0,0,0,0.12);
        }

        .mood-card small {
            color: #666;
        }

        /* BUTTONS */
        .btn-view {
            background-color: #6B2CF5;
            border: none;
            color: white !important;
            padding: 6px 15px;
            border-radius: 8px;
        }

        .btn-delete {
            background-color: #ff4f4f;
            border: none;
            color: white !important;
            padding: 6px 15px;
            border-radius: 8px;
        }

        /* LAYOUT */
        .mood-actions {
            text-align: right;
            margin-top: 10px;
        }

        /* MODAL */
        .modal {
            display: none;
            position: fixed;
            z-index: 2000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.55);
        }

        .modal-content {
            background: white;
            width: 90%;
            max-width: 450px;
            margin: 10% auto;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.2);
        }

        .modal-close {
            background: #6B2CF5;
            color: white;
            padding: 10px 18px;
            border-radius: 8px;
            border: none;
            width: 100%;
            cursor: pointer;
        }
    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <!-- PAGE HEADER -->
    <div class="page-header">
        <h2>My Mood Logs</h2>
    </div>

    <!-- SORT AREA -->
    <div class="mb-3">
        <label>Sort by date:</label>
        <asp:DropDownList ID="ddlSortOrder" runat="server" 
            CssClass="form-select w-auto d-inline ms-2"
            AutoPostBack="true" 
            OnSelectedIndexChanged="ddlSortOrder_SelectedIndexChanged">
            <asp:ListItem Value="DESC">Newest First</asp:ListItem>
            <asp:ListItem Value="ASC">Oldest First</asp:ListItem>
        </asp:DropDownList>
    </div>


    <!-- MOOD LOG CARDS -->
    <asp:Repeater ID="rptMoodLogs" runat="server" OnItemCommand="rptMoodLogs_ItemCommand">
        <ItemTemplate>

            <div class="mood-card" onclick="showMoodModal('<%# Eval("MoodLevel") %>', '<%# Eval("StressLevel") %>', '<%# Eval("Notes") %>', '<%# Eval("LoggedAt") %>')">

                <h5 class="mb-1">
                    <b>Mood:</b> <%# Eval("MoodLevel") %>  
                    &nbsp; | &nbsp;
                    <b>Stress:</b> <%# Eval("StressLevel") %>
                </h5>

                <p class="mb-2">
                    <span>
                        <%# Eval("Notes").ToString().Length > 60 
                            ? Eval("Notes").ToString().Substring(0, 60) + "..." 
                            : Eval("Notes") %>
                    </span>
                </p>

                <small>Logged At: <%# Eval("LoggedAt", "{0:MMM dd, yyyy HH:mm}") %></small>

                <div class="mood-actions">

                    <!-- VIEW BUTTON -->
                    <button type="button" class="btn-view" 
                        onclick="event.stopPropagation(); showMoodModal('<%# Eval("MoodLevel") %>', '<%# Eval("StressLevel") %>', '<%# Eval("Notes") %>', '<%# Eval("LoggedAt") %>')">
                        View
                    </button>

                    <!-- DELETE BUTTON -->
                    <asp:Button ID="btnDelete" runat="server" 
                        Text="Delete"
                        CssClass="btn-delete"
                        CommandName="delete" 
                        CommandArgument='<%# Eval("MoodLogID") %>'
                        OnClientClick="return confirm('Are you sure you want to delete this mood log?');" />

                </div>
            </div>

        </ItemTemplate>
    </asp:Repeater>


    <!-- MODAL -->
    <asp:Panel ID="pnlMoodDetailModal" runat="server" CssClass="modal">
        <div class="modal-content">

            <h3 class="mb-3">Mood Details</h3>

            <p><b>Mood:</b> <span id="lblMood" runat="server"></span></p>
            <p><b>Stress:</b> <span id="lblStress" runat="server"></span></p>
            <p><b>Notes:</b> <span id="lblNotes" runat="server"></span></p>
            <p><b>Logged At:</b> <span id="lblLoggedAt" runat="server"></span></p>

            <button class="modal-close" 
                onclick="document.getElementById('<%= pnlMoodDetailModal.ClientID %>').style.display='none';">
                Close
            </button>

        </div>
    </asp:Panel>


    <script type="text/javascript">
        function showMoodModal(mood, stress, notes, date) {
            document.getElementById('<%= lblMood.ClientID %>').innerText = mood;
            document.getElementById('<%= lblStress.ClientID %>').innerText = stress;
            document.getElementById('<%= lblNotes.ClientID %>').innerText = notes;
            document.getElementById('<%= lblLoggedAt.ClientID %>').innerText = date;

            document.getElementById('<%= pnlMoodDetailModal.ClientID %>').style.display = 'block';
        }
    </script>

</asp:Content>
