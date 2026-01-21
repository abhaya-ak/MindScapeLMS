<%@ Page Title="Learner Dashboard"
    Language="C#"
    MasterPageFile="~/Pages/Learner/Learner.Master"
    AutoEventWireup="true"
    CodeBehind="Dashboard.aspx.cs"
    Inherits="MindScapeLMS.Pages.Learner.Dashboard" %>

<asp:Content ID="headContent" ContentPlaceHolderID="head" runat="server">
    <style>
        /* ======== CLEAN DASHBOARD LAYOUT ========= */
        .dashboard-wrapper {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 25px;
            margin-top: 10px;
        }

        .section-card {
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            border: 1px solid #eee;
        }

        .section-title {
            color: #5a2ecc;
            font-size: 20px;
            margin-bottom: 15px;
            font-weight: 600;
        }

        /* MODULES & RESOURCES GRID */
        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
            gap: 15px;
        }

        .item-card {
            padding: 15px;
            border-radius: 10px;
            border: 1px solid #e3e3e3;
            background: #faf8ff;
        }

        .item-card h3 {
            margin: 0 0 5px 0;
            font-size: 17px;
            font-weight: 600;
            color: #4a2abf;
        }

        .item-card p {
            margin: 0 0 8px 0;
            font-size: 13px;
            color: #444;
        }

        .btn-primary {
            background: #6A0DAD !important;
            border: none !important;
            color: #fff;
            padding: 7px 16px;
            border-radius: 6px;
        }

        /* RIGHT SIDEBAR */
        .mood-item {
            background: #f5f0ff;
            border-radius: 8px;
            padding: 10px;
            margin-bottom: 10px;
            cursor: pointer;
            border-left: 4px solid #6A0DAD;
        }

        .empty-state {
            text-align: center;
            padding: 25px;
            color: #777;
            font-style: italic;
        }

        /* MODAL */
        .modal {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.45);
            z-index: 9999;
        }

        .modal-content {
            width: 90%;
            max-width: 450px;
            background: #fff;
            padding: 25px;
            margin: 10% auto;
            border-radius: 10px;
        }

        .modal-close-btn {
            background: #999;
            color: white;
            padding: 7px 14px;
            border-radius: 6px;
            border: none;
            cursor: pointer;
        }

        #lblMessage {
            color: red;
            font-weight: bold;
            margin-top: 10px;
            display: block;
        }
    </style>
</asp:Content>


<asp:Content ID="bodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- HEADER -->
    <h1 style="color:#333; font-weight:600;">
        Welcome back to MindScape, <asp:Label ID="lblFullName" runat="server" />
    </h1>
    <hr />

    <div class="dashboard-wrapper">

        <!-- LEFT SECTION -->
        <div>

            <!-- MODULES -->
            <div class="section-card">
                <h2 class="section-title">Your Modules</h2>

                <label>Filter by Category:</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control"
                    AutoPostBack="true" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
                    <asp:ListItem Value="">All</asp:ListItem>
                    <asp:ListItem>Self-Awareness</asp:ListItem>
                    <asp:ListItem>Empathy</asp:ListItem>
                    <asp:ListItem>Stress Management</asp:ListItem>
                    <asp:ListItem>Communication</asp:ListItem>
                    <asp:ListItem>Conflict Resolution</asp:ListItem>
                    <asp:ListItem>Emotion Regulation</asp:ListItem>
                </asp:DropDownList>

                <div style="margin-top:15px;">
                    <asp:Repeater ID="rptModules" runat="server" OnItemCommand="rptModules_ItemCommand">
                        <HeaderTemplate><div class="grid"></HeaderTemplate>
                        <ItemTemplate>
                            <div class="item-card">
                                <h3><%# Eval("Title") %></h3>
                                <p><%# Eval("Description") %></p>
                                <p><b>Category:</b> <%# Eval("Category") %></p>

                                <asp:Button runat="server"
                                    CssClass="btn-primary"
                                    Text='<%# (bool)Eval("IsEnrolled") ? "View" : "Enroll" %>'
                                    CommandName="Action"
                                    CommandArgument='<%# Eval("ModuleID") %>' />
                            </div>
                        </ItemTemplate>
                        <FooterTemplate></div></FooterTemplate>
                    </asp:Repeater>

                    <asp:Label ID="lblEmptyModules" runat="server" CssClass="empty-state" Visible="false"
                        Text="No modules found."></asp:Label>
                </div>
            </div>

            <!-- RESOURCES -->
            <div class="section-card">
                <h2 class="section-title">Recommended Resources</h2>

                <asp:Repeater ID="rptResources" runat="server">
                    <HeaderTemplate><div class="grid"></HeaderTemplate>
                    <ItemTemplate>
                        <div class="item-card">
                            <h3><%# Eval("Title") %></h3>
                            <p><%# Eval("Description") %></p>
                            <a href='<%# Eval("URL") %>' target="_blank" class="btn-primary">Open</a>
                        </div>
                    </ItemTemplate>
                    <FooterTemplate></div></FooterTemplate>
                </asp:Repeater>

                <asp:Label ID="lblEmptyResources" runat="server" CssClass="empty-state" Visible="false"
                    Text="No recommended resources available."></asp:Label>
            </div>

        </div>

        <!-- RIGHT SECTION -->
        <div>

            <asp:Button ID="btnAddMood" runat="server"
                CssClass="btn-primary"
                Text="Add Mood Log"
                OnClientClick="showMoodModal(); return false;" />

            <asp:Label ID="lblMessage" runat="server"></asp:Label>

            <div class="section-card" style="margin-top:20px;">
                <h2 class="section-title">Recent Mood Logs</h2>

                <asp:Repeater ID="rptRecentMoodLogs" runat="server">
                    <ItemTemplate>
                        <div class="mood-item" onclick="showMoodDetails('<%# Eval("MoodLevel") %>', '<%# Eval("StressLevel") %>', '<%# Eval("Notes") %>', '<%# Eval("LoggedAt") %>')">
                            <b>Mood:</b> <%# Eval("MoodLevel") %>  
                            <b>Stress:</b> <%# Eval("StressLevel") %><br />
                            <small><%# Eval("LoggedAt", "{0:MMM dd, yyyy HH:mm}") %></small>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <asp:Label ID="lblEmptyMood" runat="server" CssClass="empty-state" Visible="false"
                    Text="No mood logs yet."></asp:Label>

                <a href="MyMoodLog.aspx">View All</a>
            </div>

        </div>
    </div>

  <!-- MOOD MODAL -->
<!-- MOOD MODAL -->
<asp:Panel ID="pnlMoodModal" runat="server" CssClass="modal" Style="display:none;">
    <div class="modal-content">
        <h3>Log your Mood</h3>

        <label>Mood Level (1–10)</label>
        <asp:TextBox ID="txtMoodLevel" runat="server" CssClass="form-control" /><br />
        <asp:RequiredFieldValidator ID="rfvMood" runat="server" ControlToValidate="txtMoodLevel"
            ErrorMessage="Mood Level is required." ForeColor="Red" Display="Dynamic" ValidationGroup="MoodForm" /><br />
        <asp:RangeValidator ID="rvMood" runat="server" ControlToValidate="txtMoodLevel"
            MinimumValue="1" MaximumValue="10" Type="Integer"
            ErrorMessage="Mood Level must be between 1 and 10." ForeColor="Red" Display="Dynamic" ValidationGroup="MoodForm" /><br />

        <label>Stress Level (1–10)</label>
        <asp:TextBox ID="txtStressLevel" runat="server" CssClass="form-control" /><br />
        <asp:RequiredFieldValidator ID="rfvStress" runat="server" ControlToValidate="txtStressLevel"
            ErrorMessage="Stress Level is required." ForeColor="Red" Display="Dynamic" ValidationGroup="MoodForm" /><br />
        <asp:RangeValidator ID="rvStress" runat="server" ControlToValidate="txtStressLevel"
            MinimumValue="1" MaximumValue="10" Type="Integer"
            ErrorMessage="Stress Level must be between 1 and 10." ForeColor="Red" Display="Dynamic" ValidationGroup="MoodForm" /><br />

        <label>Notes</label>
        <asp:TextBox ID="txtMoodNotes" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" /><br />

        <asp:Button ID="btnSaveMood" runat="server" CssClass="btn-primary"
            Text="Save" OnClick="btnSaveMood_Click" ValidationGroup="MoodForm" />

        <button class="modal-close-btn" onclick="closeMoodModal()">Close</button>
    </div>
</asp:Panel>

<script>
    function toggleSaveButton() {
        // Validate the MoodForm validators
        var isValid = Page_ClientValidate('MoodForm');
        var btn = document.getElementById('<%= btnSaveMood.ClientID %>');
        btn.disabled = !isValid;
    }

    // Attach event listeners to textboxes for real-time validation
    document.getElementById('<%= txtMoodLevel.ClientID %>').addEventListener('input', toggleSaveButton);
    document.getElementById('<%= txtStressLevel.ClientID %>').addEventListener('input', toggleSaveButton);

    // Show/hide modal
    function showMoodModal() {
        document.getElementById('<%= pnlMoodModal.ClientID %>').style.display = 'block';
        toggleSaveButton(); // ensure Save is disabled initially if invalid
    }
    function closeMoodModal() {
        document.getElementById('<%= pnlMoodModal.ClientID %>').style.display = 'none';
    }
</script>






</asp:Content>
