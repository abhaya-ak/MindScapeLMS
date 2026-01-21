<%@ Page Title="Manage Resources" Language="C#" MasterPageFile="~/Pages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageResources.aspx.cs" Inherits="MindScapeLMS.Pages.Admin.ManageResources" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* ------------------------------
           Modal Styles
        ------------------------------ */
        .modal-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); backdrop-filter: blur(4px); z-index: 9998; animation: fadeIn 0.3s ease; }
        .modal-overlay.show { display: flex; align-items: center; justify-content: center; }
        .modal-container { background: #FFFFFF; border-radius: 16px; box-shadow: 0 8px 32px rgba(0,0,0,0.2); max-width: 600px; width: 90%; max-height: 90vh; overflow-y: auto; animation: slideUp 0.3s ease; }
        .modal-header { background: linear-gradient(135deg, #7353E5 0%, #5B3DCB 100%); color: #FFFFFF; padding: 24px; border-radius: 16px 16px 0 0; display: flex; justify-content: space-between; align-items: center; }
        .modal-header h3 { margin: 0; font-size: 24px; font-weight: 600; }
        .modal-close { background: rgba(255,255,255,0.2); border: none; color: #FFFFFF; font-size: 24px; width: 36px; height: 36px; border-radius: 8px; cursor: pointer; transition: all 0.3s ease; display: flex; align-items: center; justify-content: center; }
        .modal-close:hover { background: rgba(255,255,255,0.3); transform: rotate(90deg); }
        .modal-body { padding: 32px; }
        .modal-footer { padding: 20px 32px; border-top: 2px solid #E5E5E5; display: flex; justify-content: flex-end; gap: 12px; }

        /* Form Styling */
        .form-group { margin-bottom: 24px; }
        .form-label { display: block; font-weight: 600; color: #2D2D2D; margin-bottom: 8px; font-size: 14px; }
        .form-label .required { color: #EF4444; margin-left: 4px; }
        .form-control { width: 100%; padding: 12px 16px; border: 2px solid #E5E5E5; border-radius: 12px; font-size: 15px; transition: all 0.3s ease; font-family: 'Inter', sans-serif; }
        .form-control:focus { outline: none; border-color: #7353E5; box-shadow: 0 0 0 4px rgba(115,83,229,0.1); }
        textarea.form-control { resize: vertical; min-height: 100px; }

        /* File Upload Styling */
        .file-upload-container { position: relative; border: 2px dashed #E5E5E5; border-radius: 12px; padding: 24px; text-align: center; transition: all 0.3s ease; background: #F7F7F7; }
        .file-upload-container:hover { border-color: #7353E5; background: #EAE7FF; }
        .file-upload-label { display: flex; flex-direction: column; align-items: center; gap: 8px; cursor: pointer; color: #6B6B6B; }
        .file-upload-icon { font-size: 48px; }
        .file-name { margin-top: 12px; font-size: 14px; color: #7353E5; font-weight: 500; }

        /* Validator Styling */
        .validator { color: #EF4444; font-size: 13px; margin-top: 6px; display: block; }

        /* Stats Cards */
        .resources-stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-bottom: 32px; }
        .resource-stat-card { background: linear-gradient(135deg, #7353E5 0%, #5B3DCB 100%); padding: 24px; border-radius: 16px; color: #FFFFFF; box-shadow: 0 4px 12px rgba(115,83,229,0.2); }
        .resource-stat-card h4 { font-size: 13px; text-transform: uppercase; letter-spacing: 0.5px; opacity: 0.9; margin-bottom: 8px; }
        .resource-stat-card .count { font-size: 36px; font-weight: 700; }

        /* Table Enhancements */
        .table-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .resource-type-badge { display: inline-block; padding: 6px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; text-transform: uppercase; }
        .badge-document { background: #DBEAFE; color: #1E40AF; }
        .badge-audio { background: #FCE7F3; color: #9F1239; }
        .badge-video { background: #D1FAE5; color: #065F46; }

        /* Empty State */
        .empty-state { text-align: center; padding: 60px 20px; color: #6B6B6B; }
        .empty-state-icon { font-size: 64px; margin-bottom: 16px; opacity: 0.5; }

        @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
        @keyframes slideUp { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Add ScriptManager here -->
    <asp:ScriptManager ID="ScriptManager1" runat="server" />

    <div class="table-header">
        <div>
            <h1>📂 Manage Resources</h1>
            <p style="color: #6B6B6B; margin-top: 8px;">Upload and manage learning materials</p>
        </div>
        <button type="button" class="btn" onclick="openModal()">➕ Upload New Resource</button>
    </div>

    <!-- Message Alert -->
    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert">
        <asp:Label ID="lblMessage" runat="server"></asp:Label>
    </asp:Panel>

    <!-- Resources Stats -->
    <div class="resources-stats">
        <div class="resource-stat-card">
            <h4>📄 Documents</h4>
            <div class="count" id="docCount">0</div>
        </div>
        <div class="resource-stat-card" style="background: linear-gradient(135deg, #F59E0B 0%, #D97706 100%);">
            <h4>🎵 Audio Files</h4>
            <div class="count" id="audioCount">0</div>
        </div>
        <div class="resource-stat-card" style="background: linear-gradient(135deg, #10B981 0%, #059669 100%);">
            <h4>🎬 Video Files</h4>
            <div class="count" id="videoCount">0</div>
        </div>
    </div>

    <!-- Resources Table -->
    <div class="card">
        <h3>📚 All Resources</h3>
        <asp:Repeater ID="rptResources" runat="server">
            <HeaderTemplate>
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>Title</th>
                                <th>Description</th>
                                <th>Type</th>
                                <th>Uploaded</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
            </HeaderTemplate>
            <ItemTemplate>
    <tr>
        <td style="font-weight: 600;"><%# Eval("Title") %></td>
        <td><%# Eval("Description") %></td>
        <td>
            <span class='resource-type-badge badge-<%# Eval("Type").ToString().ToLower() %>'>
                <%# Eval("Type") %>
            </span>
        </td>
        <td><%# Eval("CreatedAt", "{0:MMM dd, yyyy}") %></td>
        <td>
            <div class="action-buttons">
                <a href='<%# Eval("URL") %>' 
                   target="_blank" 
                   class="action-btn btn-view" 
                   title="View/Download">
                    👁️ View
                </a>

                <asp:Button ID="btnDelete"
                    runat="server"
                    Text="🗑️ Delete"
                    CssClass="action-btn btn-delete"
                    CommandArgument='<%# Eval("ResourceID") %>'
                    OnCommand="btnDelete_Click"
                    OnClientClick="return confirm('⚠️ Are you sure you want to delete this resource?');" />
            </div>
        </td>
    </tr>
</ItemTemplate>
            <FooterTemplate>
                        </tbody>
                    </table>
                </div>
            </FooterTemplate>
        </asp:Repeater>

        <!-- Empty State -->
        <asp:Panel ID="pnlEmptyState" runat="server" Visible="false" CssClass="empty-state">
            <div class="empty-state-icon">📭</div>
            <h3>No Resources Yet</h3>
            <p>Start by uploading your first learning resource</p>
            <button type="button" class="btn" onclick="openModal()" style="margin-top: 16px;">Upload Resource</button>
        </asp:Panel>
    </div>

    <!-- Upload Modal -->
    <div id="uploadModal" class="modal-overlay">
        <div class="modal-container">
            <div class="modal-header">
                <h3>📤 Upload New Resource</h3>
                <button type="button" class="modal-close" onclick="closeModal()">×</button>
            </div>
            <div class="modal-body">
                <!-- Title -->
                <div class="form-group">
                    <label class="form-label">Title <span class="required">*</span></label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" Placeholder="e.g., Introduction to Psychology PDF" MaxLength="200"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" ErrorMessage="Title is required" CssClass="validator" Display="Dynamic" ValidationGroup="ResourceValidation" />
                </div>

                <!-- Description -->
                <div class="form-group">
                    <label class="form-label">Description <span class="required">*</span></label>
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" CssClass="form-control" Placeholder="Brief description of the resource content..." Rows="4" MaxLength="500"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDescription" runat="server" ControlToValidate="txtDescription" ErrorMessage="Description is required" CssClass="validator" Display="Dynamic" ValidationGroup="ResourceValidation" />
                </div>

                <!-- Type -->
                <div class="form-group">
                    <label class="form-label">Resource Type <span class="required">*</span></label>
                    <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">-- Select Resource Type --</asp:ListItem>
                        <asp:ListItem Value="Document">📄 Document (PDF, DOCX)</asp:ListItem>
                        <asp:ListItem Value="Audio">🎵 Audio (MP3)</asp:ListItem>
                        <asp:ListItem Value="Video">🎬 Video (MP4)</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvType" runat="server" ControlToValidate="ddlType" InitialValue="" ErrorMessage="Please select a resource type" CssClass="validator" Display="Dynamic" ValidationGroup="ResourceValidation" />
                </div>

                <!-- File Upload -->
                <div class="form-group">
                    <label class="form-label">Upload File <span class="required">*</span></label>
                    <div class="file-upload-container">
                        <label for="<%= fuResource.ClientID %>" class="file-upload-label">
                            <div class="file-upload-icon">📎</div>
                            <div>
                                <strong>Click to browse</strong> or drag and drop<br/>
                                <small>Supported: PDF, DOCX, MP3, MP4 (Max 50MB)</small>
                            </div>
                        </label>
                        <asp:FileUpload ID="fuResource" runat="server" onchange="displayFileName(this)" style="display: none;" />
                        <div id="fileName" class="file-name"></div>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvFile" runat="server" ControlToValidate="fuResource" ErrorMessage="Please select a file to upload" CssClass="validator" Display="Dynamic" ValidationGroup="ResourceValidation" />
                    <asp:CustomValidator ID="cvFileType" runat="server" ControlToValidate="fuResource" ErrorMessage="Invalid file type. Only PDF, DOCX, MP3, MP4 allowed" CssClass="validator" Display="Dynamic" ValidationGroup="ResourceValidation" OnServerValidate="ValidateFileType" />
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" onclick="closeModal()">Cancel</button>
                <asp:Button ID="btnUpload" runat="server" Text="📤 Upload Resource" CssClass="btn" OnClick="btnUpload_Click" ValidationGroup="ResourceValidation" />
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function openModal() {
            document.getElementById('uploadModal').classList.add('show');
            document.body.style.overflow = 'hidden';
        }
        function closeModal() {
            document.getElementById('uploadModal').classList.remove('show');
            document.body.style.overflow = 'auto';
            document.getElementById('fileName').textContent = '';
        }
        function displayFileName(input) {
            var fileName = input.files[0] ? input.files[0].name : '';
            document.getElementById('fileName').textContent = fileName ? '📄 ' + fileName : '';
        }
        document.getElementById('uploadModal').addEventListener('click', function (e) {
            if (e.target === this) closeModal();
        });

        window.addEventListener('load', function () {
            updateResourceCounts();
        });

        function updateResourceCounts() {
            var rows = document.querySelectorAll('table tbody tr');
            var docCount = 0, audioCount = 0, videoCount = 0;
            rows.forEach(function (row) {
                var type = row.querySelector('.resource-type-badge');
                if (type) {
                    var typeText = type.textContent.trim().toLowerCase();
                    if (typeText === 'document') docCount++;
                    else if (typeText === 'audio') audioCount++;
                    else if (typeText === 'video') videoCount++;
                }
            });
            document.getElementById('docCount').textContent = docCount;
            document.getElementById('audioCount').textContent = audioCount;
            document.getElementById('videoCount').textContent = videoCount;
        }
    </script>

</asp:Content>