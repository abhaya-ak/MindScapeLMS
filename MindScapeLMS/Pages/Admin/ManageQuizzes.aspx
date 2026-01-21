<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageQuizzes.aspx.cs" Inherits="MindScapeLMS.Pages.Admin.ManageQuizzes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Container */
        .quizzes-container {
            background: #f8f9fa;
            padding: 20px;
            min-height: 100vh;
        }

        /* Header Section */
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            background: #fff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .header-section h1 {
            margin: 0;
            color: #333;
            font-size: 28px;
        }

        /* Statistics Cards */
        .stats-row {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 24px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
            transition: transform 0.2s;
        }

        .stat-card:hover {
            transform: translateY(-4px);
        }

        .stat-card h3 {
            margin: 0 0 12px 0;
            font-size: 14px;
            font-weight: 500;
            opacity: 0.9;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .stat-card .number {
            font-size: 36px;
            font-weight: 700;
            margin: 0;
        }

        /* Filter Section */
        .filter-section {
            background: #fff;
            padding: 20px;
            margin-bottom: 30px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .filter-grid {
            display: grid;
            grid-template-columns: 2fr 2fr 1fr;
            gap: 20px;
            align-items: end;
        }

        .filter-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
            font-size: 14px;
        }

        .filter-group select,
        .filter-group input {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            transition: all 0.2s;
        }

        .filter-group select:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            outline: none;
        }

        /* Quizzes Grid */
        .quizzes-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 20px;
        }

        .quiz-card {
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            transition: all 0.2s;
            border-left: 4px solid #667eea;
        }

        .quiz-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 4px 16px rgba(0,0,0,0.15);
        }

        .quiz-card.inactive {
            opacity: 0.6;
            border-left-color: #f44336;
            background: #fff5f5;
        }

        .quiz-header {
            margin-bottom: 16px;
            padding-bottom: 16px;
            border-bottom: 1px solid #eee;
        }

        .quiz-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            margin: 0 0 8px 0;
        }

        .quiz-module {
            font-size: 13px;
            color: #667eea;
            font-weight: 500;
        }

        .quiz-description {
            color: #666;
            font-size: 14px;
            line-height: 1.6;
            margin: 12px 0;
            min-height: 40px;
        }

        .quiz-meta {
            display: flex;
            gap: 20px;
            margin: 16px 0;
            font-size: 13px;
        }

        .quiz-meta-item {
            display: flex;
            align-items: center;
            gap: 6px;
            color: #666;
        }

        .quiz-meta-item strong {
            color: #333;
        }

        .quiz-actions {
            display: flex;
            gap: 8px;
            margin-top: 16px;
        }

        /* Buttons */
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.2s;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
        }

        .btn-add {
            background: #4CAF50;
            color: white;
        }
        .btn-add:hover {
            background: #45a049;
            transform: translateY(-1px);
        }

        .btn-edit {
            background: #2196F3;
            color: white;
            flex: 1;
        }
        .btn-edit:hover {
            background: #0b7dda;
        }

        .btn-questions {
            background: #9C27B0;
            color: white;
            flex: 1;
        }
        .btn-questions:hover {
            background: #7B1FA2;
        }

        .btn-delete {
            background: #f44336;
            color: white;
            padding: 10px 12px;
        }
        .btn-delete:hover {
            background: #da190b;
        }

        .btn-restore {
            background: #FF9800;
            color: white;
            padding: 10px 12px;
        }
        .btn-restore:hover {
            background: #F57C00;
        }

        .btn-filter {
            background: #667eea;
            color: white;
            width: 100%;
        }
        .btn-filter:hover {
            background: #5568d3;
        }

        .btn-cancel {
            background: #9E9E9E;
            color: white;
        }
        .btn-cancel:hover {
            background: #757575;
        }

        /* Modal */
        .modal-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.7);
            backdrop-filter: blur(4px);
            z-index: 99999;
            align-items: center;
            justify-content: center;
        }

        .modal-overlay.show {
            display: flex;
        }

        .modal-container {
            background: #fff;
            border-radius: 16px;
            max-width: 700px;
            width: 90%;
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            animation: slideUp 0.3s ease;
            z-index: 100000;
        }

        .modal-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #fff;
            padding: 24px 30px;
            border-radius: 16px 16px 0 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .modal-header h3 {
            margin: 0;
            font-size: 24px;
            font-weight: 600;
        }

        .modal-close {
            background: rgba(255, 255, 255, 0.2);
            border: none;
            color: #fff;
            font-size: 28px;
            width: 40px;
            height: 40px;
            border-radius: 8px;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s;
        }

        .modal-close:hover {
            transform: rotate(90deg);
            background: rgba(255, 255, 255, 0.3);
        }

        .modal-body {
            padding: 30px;
        }

        .modal-footer {
            padding: 20px 30px;
            border-top: 1px solid #e5e5e5;
            display: flex;
            gap: 10px;
            justify-content: flex-end;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Form */
        .form-row {
            display: grid;
            grid-template-columns: 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }

        @media (min-width: 768px) {
            .form-row.two-cols {
                grid-template-columns: 1fr 1fr;
            }
        }

        .form-group {
            margin-bottom: 0;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
            font-size: 14px;
        }

        .form-group .required {
            color: #f44336;
        }

        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            transition: all 0.2s;
            box-sizing: border-box;
        }

        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            outline: none;
        }

        .form-group input[readonly] {
            background: #f5f5f5;
            cursor: not-allowed;
        }

        .error {
            color: #f44336;
            font-size: 12px;
            margin-top: 5px;
            display: block;
        }

        /* Messages */
        .message {
            padding: 12px 20px;
            margin-bottom: 20px;
            border-radius: 8px;
            font-weight: 500;
        }

        .success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .error-msg {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        /* Status Badge */
        .status-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .status-active {
            background: #d4edda;
            color: #155724;
        }

        .status-inactive {
            background: #f8d7da;
            color: #721c24;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        .empty-state-icon {
            font-size: 64px;
            margin-bottom: 20px;
            opacity: 0.5;
        }

        .empty-state h3 {
            color: #666;
            margin-bottom: 10px;
        }

        .empty-state p {
            color: #999;
        }

        @media (max-width: 768px) {
            .quizzes-grid {
                grid-template-columns: 1fr;
            }

            .filter-grid {
                grid-template-columns: 1fr;
            }

            .header-section {
                flex-direction: column;
                gap: 15px;
                align-items: flex-start;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="quizzes-container">
        <!-- Header Section -->
        <div class="header-section">
            <h1>📝 Manage Quizzes</h1>
            <asp:Button ID="btnShowAddForm" Text="+ Add New Quiz" CssClass="btn btn-add" 
                OnClientClick="openModal(); return false;" runat="server" />
        </div>

        <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="message" />

        <!-- Statistics -->
        <div class="stats-row">
            <div class="stat-card">
                <h3>Total Quizzes</h3>
                <div class="number">
                    <asp:Label ID="lblTotalQuizzes" runat="server" Text="0" />
                </div>
            </div>
            <div class="stat-card">
                <h3>Active Quizzes</h3>
                <div class="number">
                    <asp:Label ID="lblActiveQuizzes" runat="server" Text="0" />
                </div>
            </div>
            <div class="stat-card">
                <h3>Total Questions</h3>
                <div class="number">
                    <asp:Label ID="lblTotalQuestions" runat="server" Text="0" />
                </div>
            </div>
        </div>

        <!-- Filter Section -->
        <div class="filter-section">
            <div class="filter-grid">
                <div class="filter-group">
                    <label>Filter by Module</label>
                    <asp:DropDownList ID="ddlFilterModule" runat="server" />
                </div>
                <div class="filter-group">
                    <label>&nbsp;</label>
                    <asp:CheckBox ID="chkShowInactive" runat="server" Text=" Include inactive quizzes" />
                </div>
                <div class="filter-group">
                    <label>&nbsp;</label>
                    <asp:Button ID="btnApplyFilter" Text="Apply Filter" CssClass="btn btn-filter" 
                        OnClick="btnApplyFilter_Click" runat="server" />
                </div>
            </div>
        </div>

        <!-- Quizzes Grid -->
        <div class="quizzes-grid">
            <asp:Repeater ID="rptQuizzes" runat="server" OnItemCommand="rptQuizzes_ItemCommand">
                <ItemTemplate>
                    <div class='<%# GetQuizCardClass(Eval("IsActive")) %>'>
                        <div class="quiz-header">
                            <h3 class="quiz-title"><%# Eval("Title") %></h3>
                            <div class="quiz-module">📚 <%# Eval("ModuleTitle") %></div>
                            <span class='<%# GetStatusClass(Eval("IsActive")) %>'>
                                <%# GetStatusText(Eval("IsActive")) %>
                            </span>
                        </div>

                        <p class="quiz-description">
                            <%# GetTruncatedDescription(Eval("Description")) %>
                        </p>

                        <div class="quiz-meta">
                            <div class="quiz-meta-item">
                                <span>❓</span>
                                <strong><%# Eval("TotalQuestions") %></strong> Questions
                            </div>
                            <div class="quiz-meta-item">
                                <span>✅</span>
                                <strong><%# Eval("PassingScore") %>%</strong> Pass
                            </div>
                        </div>

                        <div class="quiz-actions">
                            <asp:Button ID="btnEdit" runat="server" Text="✏️" 
                                CommandName="EditQuiz" 
                                CommandArgument='<%# Eval("QuizID") %>' 
                                CssClass="btn btn-edit" 
                                ToolTip="Edit Quiz"
                                CausesValidation="false" />
                            <asp:Button ID="btnManageQuestions" runat="server" Text="❓" 
                                CommandName="ManageQuestions" 
                                CommandArgument='<%# Eval("QuizID") %>' 
                                CssClass="btn btn-questions" 
                                ToolTip="Manage Questions"
                                CausesValidation="false" />
                            
                            <asp:Button ID="btnDelete" runat="server" Text="🗑️" 
                                CommandName="DeleteQuiz" 
                                CommandArgument='<%# Eval("QuizID") %>' 
                                CssClass="btn btn-delete" 
                                ToolTip="Delete Quiz"
                                OnClientClick="return confirm('Are you sure you want to delete this quiz?');" 
                                CausesValidation="false" 
                                Visible='<%# Convert.ToBoolean(Eval("IsActive")) %>' />
                            
                            <asp:Button ID="btnRestore" runat="server" Text="↺" 
                                CommandName="RestoreQuiz" 
                                CommandArgument='<%# Eval("QuizID") %>' 
                                CssClass="btn btn-restore" 
                                ToolTip="Restore Quiz"
                                CausesValidation="false" 
                                Visible='<%# !Convert.ToBoolean(Eval("IsActive")) %>' />
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Empty State -->
        <asp:Panel ID="pnlEmptyState" runat="server" CssClass="empty-state" Visible="false">
            <div class="empty-state-icon">📝</div>
            <h3>No Quizzes Yet</h3>
            <p>Click "Add New Quiz" to create your first quiz</p>
        </asp:Panel>

        <!-- Modal -->
        <div id="quizModal" class="modal-overlay">
            <div class="modal-container">
                <div class="modal-header">
                    <h3><asp:Label ID="lblFormTitle" runat="server" Text="Add New Quiz" /></h3>
                    <button type="button" class="modal-close" onclick="closeModal()">×</button>
                </div>
                <div class="modal-body">
                    <asp:HiddenField ID="hfQuizID" runat="server" />

                    <div class="form-row">
                        <div class="form-group">
                            <label>Quiz Title <span class="required">*</span></label>
                            <asp:TextBox ID="txtTitle" runat="server" MaxLength="150" 
                                placeholder="Enter quiz title" autocomplete="off" />
                            <asp:RequiredFieldValidator ID="rfvTitle" runat="server" 
                                ControlToValidate="txtTitle" 
                                ErrorMessage="Title is required" 
                                CssClass="error" 
                                Display="Dynamic" 
                                ValidationGroup="QuizForm" />
                        </div>
                    </div>

                    <div class="form-row two-cols">
                        <div class="form-group">
                            <label>Module <span class="required">*</span></label>
                            <asp:DropDownList ID="ddlModule" runat="server" autocomplete="off" />
                            <asp:RequiredFieldValidator ID="rfvModule" runat="server" 
                                ControlToValidate="ddlModule" 
                                InitialValue="0"
                                ErrorMessage="Module is required" 
                                CssClass="error" 
                                Display="Dynamic" 
                                ValidationGroup="QuizForm" />
                        </div>

                        <div class="form-group">
                            <label>Passing Score (%) <span class="required">*</span></label>
                            <asp:TextBox ID="txtPassingScore" runat="server" TextMode="Number" 
                                Text="60" autocomplete="off" />
                            <asp:RequiredFieldValidator ID="rfvPassingScore" runat="server" 
                                ControlToValidate="txtPassingScore" 
                                ErrorMessage="Passing score is required" 
                                CssClass="error" 
                                Display="Dynamic" 
                                ValidationGroup="QuizForm" />
                            <asp:RangeValidator ID="rvPassingScore" runat="server" 
                                ControlToValidate="txtPassingScore" 
                                MinimumValue="1" 
                                MaximumValue="100" 
                                Type="Integer" 
                                ErrorMessage="Score must be between 1-100" 
                                CssClass="error" 
                                Display="Dynamic" 
                                ValidationGroup="QuizForm" />
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label>Description</label>
                            <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" 
                                Rows="3" MaxLength="500" 
                                placeholder="Brief description of the quiz" autocomplete="off" />
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label>Total Questions (auto-calculated)</label>
                            <asp:TextBox ID="txtTotalQuestions" runat="server" ReadOnly="true" Text="0" />
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <asp:CheckBox ID="chkIsActive" runat="server" Text=" Active (visible to learners)" Checked="true" />
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-cancel" onclick="closeModal()">Cancel</button>
                    <asp:Button ID="btnSave" runat="server" Text="💾 Save Quiz" 
                        CssClass="btn btn-add" OnClick="btnSave_Click" ValidationGroup="QuizForm" />
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function openModal() {
            document.getElementById('quizModal').classList.add('show');
            document.body.style.overflow = 'hidden';
        }
        function closeModal() {
            document.getElementById('quizModal').classList.remove('show');
            document.body.style.overflow = 'auto';
        }
        // Close modal when clicking outside
        document.getElementById('quizModal').addEventListener('click', function (e) {
            if (e.target === this) {
                closeModal();
            }
        });
    </script>
</asp:Content>