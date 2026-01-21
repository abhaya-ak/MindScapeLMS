using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Admin
{
    public partial class ManageModules : System.Web.UI.Page
    {
        private ModuleController moduleController = new ModuleController();
        private const int MAX_FILE_SIZE = 5 * 1024 * 1024; // 5MB in bytes

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindModules();
            }
        }

        private void BindModules()
        {
            var modules = moduleController.GetModules(includeInactive: true);

            if (modules != null && modules.Count > 0)
            {
                rptModules.DataSource = modules;
                rptModules.DataBind();
                pnlEmptyState.Visible = false;
            }
            else
            {
                rptModules.DataSource = null;
                rptModules.DataBind();
                pnlEmptyState.Visible = true;
            }
        }

        protected void btnShowAddModal_Click(object sender, EventArgs e)
        {
            ClearForm();
            hfModuleID.Value = "";
            lblFormTitle.Text = "Add New Module";
            openModalJs();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            // Validate page
            Page.Validate("ModuleForm");
            if (!Page.IsValid)
            {
                openModalJs();
                return;
            }

            int? moduleId = string.IsNullOrEmpty(hfModuleID.Value) ? (int?)null : Convert.ToInt32(hfModuleID.Value);

            string thumbnailPath = null;

            // Handle file upload
            if (fuThumbnail.HasFile)
            {
                // Check file size
                if (fuThumbnail.PostedFile.ContentLength > MAX_FILE_SIZE)
                {
                    lblThumbnailError.Text = "File size exceeds 5MB limit!";
                    lblThumbnailError.Visible = true;
                    ShowMessage("File size exceeds 5MB limit!", false);
                    openModalJs();
                    return;
                }

                // Check file type
                string ext = Path.GetExtension(fuThumbnail.FileName).ToLower();
                if (ext != ".jpg" && ext != ".png" && ext != ".jpeg" && ext != ".gif")
                {
                    lblThumbnailError.Text = "Invalid image type! Only JPG, PNG, and GIF are allowed.";
                    lblThumbnailError.Visible = true;
                    ShowMessage("Invalid image type!", false);
                    openModalJs();
                    return;
                }

                try
                {
                    // Create uploads directory if it doesn't exist
                    string uploadsPath = Server.MapPath("~/Uploads/");
                    if (!Directory.Exists(uploadsPath))
                    {
                        Directory.CreateDirectory(uploadsPath);
                    }

                    // Generate unique filename
                    string fileName = Guid.NewGuid().ToString() + ext;
                    thumbnailPath = "~/Uploads/" + fileName;
                    fuThumbnail.SaveAs(Server.MapPath(thumbnailPath));
                }
                catch (Exception ex)
                {
                    lblThumbnailError.Text = "Error uploading file: " + ex.Message;
                    lblThumbnailError.Visible = true;
                    ShowMessage("Error uploading file!", false);
                    openModalJs();
                    return;
                }
            }
            else if (moduleId.HasValue)
            {
                // If editing and no new file, keep existing thumbnail
                Module existingModule = moduleController.GetModuleById(moduleId.Value);
                if (existingModule != null)
                {
                    thumbnailPath = existingModule.ThumbnailURL;
                }
            }

            Module module = new Module
            {
                ModuleID = moduleId ?? 0,
                Title = txtTitle.Text.Trim(),
                Description = txtDescription.Text.Trim(),
                Category = ddlCategory.SelectedValue,
                ContentText = txtContentText.Text.Trim(),
                VideoURL = txtVideoURL.Text.Trim(),
                AudioURL = txtAudioURL.Text.Trim(),
                ThumbnailURL = thumbnailPath,
                OrderIndex = int.TryParse(txtOrderIndex.Text, out int oi) ? oi : 0,
                EstimatedDuration = int.TryParse(txtEstimatedDuration.Text, out int ed) ? ed : (int?)null,
                IsActive = chkIsActive.Checked
            };

            bool success;
            try
            {
                if (moduleId.HasValue)
                {
                    success = moduleController.UpdateModule(module);
                    ShowMessage(success ? "Module updated successfully!" : "Error updating module!", success);
                }
                else
                {
                    success = moduleController.AddModule(
                        module.Title,
                        module.Description,
                        module.Category,
                        module.ContentText,
                        module.VideoURL,
                        module.AudioURL,
                        module.ThumbnailURL,
                        module.OrderIndex,
                        module.EstimatedDuration
                    );
                    ShowMessage(success ? "Module added successfully!" : "Error adding module!", success);
                }

                if (success)
                {
                    BindModules();
                    closeModalJs();
                    ClearForm();
                }
                else
                {
                    openModalJs();
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
                openModalJs();
            }
        }

        protected void rptModules_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int moduleId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditModule")
            {
                Module module = moduleController.GetModuleById(moduleId);
                if (module != null)
                {
                    hfModuleID.Value = module.ModuleID.ToString();
                    lblFormTitle.Text = "Edit Module";
                    txtTitle.Text = module.Title;
                    txtDescription.Text = module.Description;
                    ddlCategory.SelectedValue = module.Category;
                    txtContentText.Text = module.ContentText;
                    txtVideoURL.Text = module.VideoURL;
                    txtAudioURL.Text = module.AudioURL;
                    txtOrderIndex.Text = module.OrderIndex.ToString();
                    txtEstimatedDuration.Text = module.EstimatedDuration?.ToString() ?? "";
                    chkIsActive.Checked = module.IsActive;
                    lblThumbnailError.Visible = false;
                    openModalJs();
                }
            }
            else if (e.CommandName == "DeleteModule")
            {
                try
                {
                    bool success = moduleController.DeleteModule(moduleId);
                    ShowMessage(success ? "Module deleted successfully!" : "Error deleting module!", success);
                    BindModules();
                }
                catch (Exception ex)
                {
                    ShowMessage("Error: " + ex.Message, false);
                }
            }
        }

        private void ClearForm()
        {
            txtTitle.Text = "";
            txtDescription.Text = "";
            txtContentText.Text = "";
            txtVideoURL.Text = "";
            txtAudioURL.Text = "";
            ddlCategory.SelectedIndex = 0;
            txtOrderIndex.Text = "0";
            txtEstimatedDuration.Text = "";
            chkIsActive.Checked = true;
            lblThumbnailError.Visible = false;
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = isSuccess ? "message success" : "message error";
            lblMessage.Visible = true;
        }

        private void openModalJs()
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "openModal", "openModal();", true);
        }

        private void closeModalJs()
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "closeModal", "closeModal();", true);
        }

        // Helper methods for Repeater data binding
        protected string GetThumbnailHtml(object thumbnailURL)
        {
            if (thumbnailURL != null && thumbnailURL != DBNull.Value && !string.IsNullOrEmpty(thumbnailURL.ToString()))
            {
                return $"<img src='{ResolveUrl(thumbnailURL.ToString())}' alt='Module' />";
            }
            return "📖";
        }

        protected string GetCategoryClass(object category)
        {
            if (category == null || category == DBNull.Value)
                return "category-badge";

            string categoryStr = category.ToString().ToLower().Replace(" ", "-").Replace("management", "");
            return $"category-badge category-{categoryStr}";
        }

        protected string GetStatusClass(object isActive)
        {
            if (isActive == null || isActive == DBNull.Value)
                return "status-badge status-inactive";

            bool active = Convert.ToBoolean(isActive);
            return active ? "status-badge status-active" : "status-badge status-inactive";
        }

        protected string GetStatusText(object isActive)
        {
            if (isActive == null || isActive == DBNull.Value)
                return "Inactive";

            return Convert.ToBoolean(isActive) ? "Active" : "Inactive";
        }

        protected string GetTruncatedDescription(object description)
        {
            if (description == null || description == DBNull.Value || string.IsNullOrEmpty(description.ToString()))
                return "No description available";

            string desc = description.ToString();
            if (desc.Length > 120)
                return desc.Substring(0, 120) + "...";

            return desc;
        }

        protected string GetDurationHtml(object duration)
        {
            if (duration == null || duration == DBNull.Value)
                return "";

            return $"<span>⏱️ {duration} min</span>";
        }
    }
}