using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Admin
{
    public partial class ManageResources : System.Web.UI.Page
    {
        ResourceController resourceController = new ResourceController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadResources();
            }
        }

        private void LoadResources()
        {
            var resources = resourceController.GetResources();

            if (resources != null && resources.Count > 0)
            {
                rptResources.DataSource = resources;
                rptResources.DataBind();
                pnlEmptyState.Visible = false;
            }
            else
            {
                rptResources.DataSource = null;
                rptResources.DataBind();
                pnlEmptyState.Visible = true;
            }
        }

        protected void btnDelete_Click(object sender, CommandEventArgs e)
        {
            try
            {
                int resourceId = Convert.ToInt32(e.CommandArgument);

                // Get resource details before deletion
                var resource = resourceController.GetResources().Find(r => r.ResourceID == resourceId);

                if (resource != null)
                {
                    // Delete the file from server
                    string filePath = Server.MapPath(resource.URL);
                    if (File.Exists(filePath))
                    {
                        File.Delete(filePath);
                    }

                    // Delete from database
                    if (resourceController.DeleteResource(resourceId))
                    {
                        ShowMessage("Resource deleted successfully! 🗑️", "success");
                        LoadResources();
                    }
                    else
                    {
                        ShowMessage("Error deleting resource from database.", "error");
                    }
                }
                else
                {
                    ShowMessage("Resource not found.", "error");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "error");
            }
        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            // Validation will be handled by validators
            if (!Page.IsValid)
                return;

            try
            {
                // Check if file is uploaded
                if (!fuResource.HasFile)
                {
                    ShowMessage("Please select a file to upload.", "error");
                    return;
                }

                // Validate file extension
                string[] allowedExtensions = { ".pdf", ".docx", ".mp3", ".mp4" };
                string ext = Path.GetExtension(fuResource.FileName).ToLower();

                if (Array.IndexOf(allowedExtensions, ext) < 0)
                {
                    ShowMessage("Invalid file type. Only PDF, DOCX, MP3, MP4 files are allowed.", "error");
                    return;
                }

                // Validate file size (50MB max)
                if (fuResource.PostedFile.ContentLength > 52428800) // 50MB in bytes
                {
                    ShowMessage("File size exceeds 50MB limit.", "error");
                    return;
                }

                // Create directory if not exists
                string folder = Server.MapPath("~/Assets/Media/Resources/");
                if (!Directory.Exists(folder))
                    Directory.CreateDirectory(folder);

                // Generate unique filename to avoid overwriting
                string fileName = Path.GetFileNameWithoutExtension(fuResource.FileName);
                string fileExtension = Path.GetExtension(fuResource.FileName);
                string uniqueFileName = fileName + "_" + DateTime.Now.ToString("yyyyMMddHHmmss") + fileExtension;
                string path = Path.Combine(folder, uniqueFileName);

                // Save file
                fuResource.SaveAs(path);

                // Get current logged-in user ID
                int uploadedBy = 0;
                if (Session["UserID"] != null)
                {
                    uploadedBy = Convert.ToInt32(Session["UserID"]);
                }
                else
                {
                    ShowMessage("Session expired. Please login again.", "error");
                    Response.Redirect("~/Pages/Auth/Login.aspx");
                    return;
                }

                // Create resource object
                var resource = new ResourceModel
                {
                    Title = txtTitle.Text.Trim(),
                    Description = txtDescription.Text.Trim(),
                    Type = ddlType.SelectedValue,
                    URL = "/Assets/Media/Resources/" + uniqueFileName,
                    UploadedBy = uploadedBy,
                    IsActive = true
                };

                // Save in database
                if (resourceController.AddResource(resource))
                {
                    ShowMessage("Resource uploaded successfully! 🎉", "success");
                    ClearForm();
                    LoadResources();

                    // Close modal without reloading the entire page
                    ScriptManager.RegisterStartupScript(this, GetType(), "closeModal",
                        "closeModal(); updateResourceCounts();", true);
                }
                else
                {
                    // Delete uploaded file if database save failed
                    if (File.Exists(path))
                        File.Delete(path);

                    ShowMessage("Error saving resource to database.", "error");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, "error");
            }
        }

        // Custom validator for file type
        protected void ValidateFileType(object source, ServerValidateEventArgs args)
        {
            if (fuResource.HasFile)
            {
                string[] allowedExtensions = { ".pdf", ".docx", ".mp3", ".mp4" };
                string ext = Path.GetExtension(fuResource.FileName).ToLower();
                args.IsValid = Array.IndexOf(allowedExtensions, ext) >= 0;
            }
            else
            {
                args.IsValid = false;
            }
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            pnlMessage.Visible = true;

            // Set CSS class based on type
            switch (type.ToLower())
            {
                case "success":
                    pnlMessage.CssClass = "alert alert-success";
                    break;
                case "error":
                    pnlMessage.CssClass = "alert alert-error";
                    break;
                case "warning":
                    pnlMessage.CssClass = "alert alert-warning";
                    break;
                case "info":
                    pnlMessage.CssClass = "alert alert-info";
                    break;
                default:
                    pnlMessage.CssClass = "alert alert-info";
                    break;
            }

            // Auto-hide message after 5 seconds
            ScriptManager.RegisterStartupScript(this, GetType(), "hideMessage",
                "setTimeout(function(){ var alert = document.querySelector('.alert'); if(alert) alert.style.display='none'; }, 5000);", true);
        }

        private void ClearForm()
        {
            txtTitle.Text = string.Empty;
            txtDescription.Text = string.Empty;
            ddlType.SelectedIndex = 0;
            // Note: FileUpload control cannot be cleared programmatically for security reasons
        }
    }
}