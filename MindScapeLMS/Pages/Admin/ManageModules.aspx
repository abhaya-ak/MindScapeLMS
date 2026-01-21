<%@ Page Title="Manage Modules" Language="C#" MasterPageFile="~/Pages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageModules.aspx.cs" Inherits="MindScapeLMS.Pages.Admin.ManageModules" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Container */
        .modules-container {
            background: #f8f9fa;
            padding: 20px;
            min-height: 100vh;
        }

        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .header-section h1 {
            margin: 0;
            color: #333;
        }

        /* Messages */
        .message {
            padding: 12px 20px;
            margin-bottom: 20px;
            border-radius: 8px;
            font-weight: 500;
        }
        .message.success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .message.error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        /* Cards Grid */
        .modules-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .module-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            transition: transform 0.2s, box-shadow 0.2s;
            display: flex;
            flex-direction: column;
        }

        .module-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 4px 16px rgba(0,0,0,0.15);
        }

        .module-thumbnail {
            width: 100%;
            height: 180px;
            object-fit: cover;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-size: 48px;
        }

        .module-thumbnail img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .module-content {
            padding: 20px;
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .module-header {
            margin-bottom: 12px;
        }

        .module-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            margin: 0 0 8px 0;
            line-height: 1.4;
        }

        .category-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .category-self-awareness { background: #E3F2FD; color: #1976D2; }
        .category-empathy { background: #F3E5F5; color: #7B1FA2; }
        .category-stress { background: #FFF3E0; color: #F57C00; }
        .category-communication { background: #E8F5E9; color: #388E3C; }
        .category-conflict { background: #FFEBEE; color: #C62828; }
        .category-emotion { background: #FCE4EC; color: #C2185B; }

        .module-description {
            color: #666;
            font-size: 14px;
            line-height: 1.6;
            margin: 12px 0;
            flex: 1;
        }

        .module-meta {
            display: flex;
            gap: 15px;
            margin: 12px 0;
            padding-top: 12px;
            border-top: 1px solid #eee;
            font-size: 13px;
            color: #666;
        }

        .module-meta span {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .module-actions {
            display: flex;
            gap: 8px;
            margin-top: 12px;
        }

        .status-badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
        }

        .status-active {
            background: #d4edda;
            color: #155724;
        }

        .status-inactive {
            background: #f8d7da;
            color: #721c24;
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
            text-decoration: none;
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

        .btn-delete {
            background: #f44336;
            color: white;
            flex: 1;
        }
        .btn-delete:hover {
            background: #da190b;
        }

        .btn-cancel {
            background: #9E9E9E;
            color: white;
        }
        .btn-cancel:hover {
            background: #757575;
        }

        .btn-save {
            background: #4CAF50;
            color: white;
        }
        .btn-save:hover {
            background: #45a049;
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
            max-width: 900px;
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

        .form-control {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            transition: all 0.2s;
            box-sizing: border-box;
        }

        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            outline: none;
        }

        .error {
            color: #f44336;
            font-size: 12px;
            margin-top: 5px;
            display: block;
        }

        .file-upload-info {
            font-size: 12px;
            color: #666;
            margin-top: 5px;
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
            .modules-grid {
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
    <asp:ScriptManager ID="sm" runat="server" />

    <div class="modules-container">
        <div class="header-section">
            <h1>📚 Learning Modules</h1>
            <asp:Button ID="btnShowAddModal" Text="+ Add New Module" CssClass="btn btn-add" OnClick="btnShowAddModal_Click" runat="server" />
        </div>

        <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="message" />

        <!-- Modules Cards Grid -->
        <div class="modules-grid">
            <asp:Repeater ID="rptModules" runat="server" OnItemCommand="rptModules_ItemCommand">
                <ItemTemplate>
                    <div class="module-card">
                        <div class="module-thumbnail">
                            <%# GetThumbnailHtml(Eval("ThumbnailURL")) %>
                        </div>
                        <div class="module-content">
                            <div class="module-header">
                                <h3 class="module-title"><%# Eval("Title") %></h3>
                                <span class='<%# GetCategoryClass(Eval("Category")) %>'>
                                    <%# Eval("Category") %>
                                </span>
                                <span class='<%# GetStatusClass(Eval("IsActive")) %>'>
                                    <%# GetStatusText(Eval("IsActive")) %>
                                </span>
                            </div>
                            
                            <p class="module-description">
                                <%# GetTruncatedDescription(Eval("Description")) %>
                            </p>

                            <div class="module-meta">
                                <span>🆔 ID: <%# Eval("ModuleID") %></span>
                                <span>📊 Order: <%# Eval("OrderIndex") %></span>
                                <%# GetDurationHtml(Eval("EstimatedDuration")) %>
                            </div>

                            <div class="module-actions">
                                <asp:Button ID="btnEdit" runat="server" Text="✏️ Edit" 
                                    CommandName="EditModule" 
                                    CommandArgument='<%# Eval("ModuleID") %>' 
                                    CssClass="btn btn-edit" 
                                    CausesValidation="false" />
                                <asp:Button ID="btnDelete" runat="server" Text="🗑️ Delete" 
                                    CommandName="DeleteModule" 
                                    CommandArgument='<%# Eval("ModuleID") %>' 
                                    CssClass="btn btn-delete" 
                                    OnClientClick="return confirm('Are you sure you want to delete this module?');" 
                                    CausesValidation="false" />
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Empty State -->
        <asp:Panel ID="pnlEmptyState" runat="server" CssClass="empty-state" Visible="false">
            <div class="empty-state-icon">📚</div>
            <h3>No Modules Yet</h3>
            <p>Click "Add New Module" to create your first learning module</p>
        </asp:Panel>

        <!-- Modal -->
        <div id="moduleModal" class="modal-overlay">
            <div class="modal-container">
                <div class="modal-header">
                    <h3><asp:Label ID="lblFormTitle" runat="server" Text="Add New Module" /></h3>
                    <button type="button" class="modal-close" onclick="closeModal()">×</button>
                </div>
                <div class="modal-body">
                    <asp:UpdatePanel ID="upModal" runat="server">
                        <ContentTemplate>
                            <asp:HiddenField ID="hfModuleID" runat="server" />

                            <div class="form-row">
                                <div class="form-group">
                                    <label>Title <span class="required">*</span></label>
                                    <asp:TextBox ID="txtTitle" runat="server" MaxLength="150" CssClass="form-control" 
                                        placeholder="Enter module title" autocomplete="off" />
                                    <asp:RequiredFieldValidator ID="rfvTitle" runat="server" 
                                        ControlToValidate="txtTitle" 
                                        ErrorMessage="Title is required" 
                                        CssClass="error" Display="Dynamic" ValidationGroup="ModuleForm" />
                                </div>
                            </div>

                            <div class="form-row two-cols">
                                <div class="form-group">
                                    <label>Category <span class="required">*</span></label>
                                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control" autocomplete="off">
                                        <asp:ListItem Value="">-- Select Category --</asp:ListItem>
                                        <asp:ListItem Value="Self-Awareness">Self-Awareness</asp:ListItem>
                                        <asp:ListItem Value="Empathy">Empathy</asp:ListItem>
                                        <asp:ListItem Value="Stress Management">Stress Management</asp:ListItem>
                                        <asp:ListItem Value="Communication">Communication</asp:ListItem>
                                        <asp:ListItem Value="Conflict Resolution">Conflict Resolution</asp:ListItem>
                                        <asp:ListItem Value="Emotion Regulation">Emotion Regulation</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:RequiredFieldValidator ID="rfvCategory" runat="server" 
                                        ControlToValidate="ddlCategory" InitialValue="" 
                                        ErrorMessage="Category is required" 
                                        CssClass="error" Display="Dynamic" ValidationGroup="ModuleForm" />
                                </div>

                                <div class="form-group">
                                    <label>Estimated Duration (minutes)</label>
                                    <asp:TextBox ID="txtEstimatedDuration" runat="server" TextMode="Number" 
                                        CssClass="form-control" placeholder="e.g., 30" autocomplete="off" />
                                    <asp:RangeValidator ID="rvDuration" runat="server" 
                                        ControlToValidate="txtEstimatedDuration" 
                                        MinimumValue="1" MaximumValue="500" Type="Integer" 
                                        ErrorMessage="Duration must be between 1-500 minutes" 
                                        CssClass="error" Display="Dynamic" ValidationGroup="ModuleForm" />
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label>Description</label>
                                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" 
                                        CssClass="form-control" Rows="3" 
                                        placeholder="Brief description of the module" autocomplete="off" />
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label>Content Text</label>
                                    <asp:TextBox ID="txtContentText" runat="server" TextMode="MultiLine" 
                                        CssClass="form-control" Rows="6" 
                                        placeholder="Main lesson content" autocomplete="off" />
                                </div>
                            </div>

                            <div class="form-row two-cols">
                                <div class="form-group">
                                    <label>Video URL</label>
                                    <asp:TextBox ID="txtVideoURL" runat="server" CssClass="form-control" 
                                        MaxLength="500" placeholder="https://example.com/video.mp4" autocomplete="off" />
                                </div>

                                <div class="form-group">
                                    <label>Audio URL</label>
                                    <asp:TextBox ID="txtAudioURL" runat="server" CssClass="form-control" 
                                        MaxLength="500" placeholder="https://example.com/audio.mp3" autocomplete="off" />
                                </div>
                            </div>

                            <div class="form-row two-cols">
                                <div class="form-group">
                                    <label>Order Index</label>
                                    <asp:TextBox ID="txtOrderIndex" runat="server" TextMode="Number" 
                                        Text="0" CssClass="form-control" autocomplete="off" />
                                    <asp:RangeValidator ID="rvOrderIndex" runat="server" 
                                        ControlToValidate="txtOrderIndex" 
                                        MinimumValue="0" MaximumValue="1000" Type="Integer" 
                                        ErrorMessage="Order must be between 0-1000" 
                                        CssClass="error" Display="Dynamic" ValidationGroup="ModuleForm" />
                                </div>

                                <div class="form-group">
                                    <label>Thumbnail Image</label>
                                    <asp:FileUpload ID="fuThumbnail" runat="server" CssClass="form-control" />
                                    <span class="file-upload-info">Max size: 5MB. Formats: JPG, PNG, GIF</span>
                                    <asp:Label ID="lblThumbnailError" runat="server" CssClass="error" Visible="false"></asp:Label>
                                </div>
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <asp:CheckBox ID="chkIsActive" runat="server" Text=" Active" Checked="true" />
                                </div>
                            </div>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-cancel" onclick="closeModal()">Cancel</button>
                    <asp:Button ID="btnSave" runat="server" Text="💾 Save Module" 
                        CssClass="btn btn-save" ValidationGroup="ModuleForm" OnClick="btnSave_Click" />
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function openModal() {
            document.getElementById('moduleModal').classList.add('show');
            document.body.style.overflow = 'hidden';
        }
        function closeModal() {
            document.getElementById('moduleModal').classList.remove('show');
            document.body.style.overflow = 'auto';
        }
        // Close modal when clicking outside
        document.getElementById('moduleModal').addEventListener('click', function (e) {
            if (e.target === this) {
                closeModal();
            }
        });
    </script>
</asp:Content>