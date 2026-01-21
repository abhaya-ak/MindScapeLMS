using System;
using System.Collections.Generic;
using System.Linq;
using MindScapeLMS.Controllers;
using MindScapeLMS.Models;

namespace MindScapeLMS.Pages.Learner
{
    public partial class Dashboard : System.Web.UI.Page
    {
        private UserController userController = new UserController();
        private ModuleController moduleController = new ModuleController();
        private UserModuleController userModuleController = new UserModuleController();
        private ResourceController resourceController = new ResourceController();
        private UserMoodLogController moodLogController = new UserMoodLogController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUserInfo();
                LoadModules();
                LoadResources();
                LoadMoodLogs();
            }
        }

        #region Load Data

        private void LoadUserInfo()
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                var user = userController.GetUserById(userId);
                lblFullName.Text = user != null ? user.FullName : "Learner";
            }
            catch
            {
                lblFullName.Text = "Learner";
            }
        }

        private void LoadModules()
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                var allModules = moduleController.GetModules(); // returns List<Module>
                var userModules = userModuleController.GetUserModules(userId); // returns List<UserModule>
                var userModuleIds = userModules.Select(um => um.ModuleID).ToHashSet();

                // Wrap modules with enrollment status dynamically
                var displayModules = allModules.Select(m => new
                {
                    ModuleID = m.ModuleID,
                    Title = m.Title,
                    Description = m.Description,
                    Category = m.Category,
                    IsEnrolled = userModuleIds.Contains(m.ModuleID)
                }).ToList();

                rptModules.DataSource = displayModules;
                rptModules.DataBind();
                lblEmptyModules.Visible = displayModules.Count == 0;
            }
            catch
            {
                rptModules.DataSource = new List<Module>();
                rptModules.DataBind();
                lblEmptyModules.Visible = true;
            }
        }

        private void LoadResources()
        {
            try
            {
                var resources = resourceController.GetResources(); // returns List<ResourceModel>
                rptResources.DataSource = resources ?? new List<ResourceModel>();
                rptResources.DataBind();
                lblEmptyResources.Visible = resources == null || resources.Count == 0;
            }
            catch
            {
                rptResources.DataSource = new List<ResourceModel>();
                rptResources.DataBind();
                lblEmptyResources.Visible = true;
            }
        }

        private void LoadMoodLogs()
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                var moodLogs = moodLogController.GetRecentMoodLogs(userId, 5);
                rptRecentMoodLogs.DataSource = moodLogs ?? new List<UserMoodLogModel>();
                rptRecentMoodLogs.DataBind();
                lblEmptyMood.Visible = moodLogs == null || moodLogs.Count == 0;
            }
            catch
            {
                rptRecentMoodLogs.DataSource = new List<UserMoodLogModel>();
                rptRecentMoodLogs.DataBind();
                lblEmptyMood.Visible = true;
            }
        }

        #endregion

        #region Mood Log Actions

        protected void btnSaveMood_Click(object sender, EventArgs e)
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);

                UserMoodLogModel log = new UserMoodLogModel
                {
                    UserID = userId,
                    MoodLevel = Convert.ToInt32(txtMoodLevel.Text),
                    StressLevel = Convert.ToInt32(txtStressLevel.Text),
                    Notes = txtMoodNotes.Text,
                    LoggedAt = DateTime.Now
                };

                bool saved = moodLogController.AddMoodLog(log);

                lblMessage.Text = saved ? "Mood logged successfully!" : "Error saving mood log.";
                LoadMoodLogs();
            }
            catch
            {
                lblMessage.Text = "Error saving mood log.";
            }
        }

        #endregion

        #region Module Actions
        protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                var allModules = moduleController.GetModules();
                var userModules = userModuleController.GetUserModules(userId);
                var userModuleIds = userModules.Select(um => um.ModuleID).ToHashSet();

                // Get selected category
                string selectedCategory = ddlCategory.SelectedValue;

                // Filter modules by selected category
                var filteredModules = allModules
                    .Where(m => string.IsNullOrEmpty(selectedCategory) || m.Category == selectedCategory)
                    .Select(m => new
                    {
                        ModuleID = m.ModuleID,
                        Title = m.Title,
                        Description = m.Description,
                        Category = m.Category,
                        IsEnrolled = userModuleIds.Contains(m.ModuleID)
                    }).ToList();

                rptModules.DataSource = filteredModules;
                rptModules.DataBind();
                lblEmptyModules.Visible = filteredModules.Count == 0;
            }
            catch
            {
                rptModules.DataSource = new List<Module>();
                rptModules.DataBind();
                lblEmptyModules.Visible = true;
            }
        }

        protected void rptModules_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Action")
            {
                try
                {
                    int userId = Convert.ToInt32(Session["UserID"]);
                    int moduleId = Convert.ToInt32(e.CommandArgument);

                    var userModules = userModuleController.GetUserModules(userId);
                    bool isEnrolled = userModules.Any(um => um.ModuleID == moduleId);

                    if (!isEnrolled)
                    {
                        bool enrolled = userModuleController.EnrollModule(userId, moduleId);
                        if (enrolled)
                            lblMessage.Text = "Successfully enrolled in module.";
                        else
                            lblMessage.Text = "Error enrolling in module.";
                    }
                    else
                    {
                        // Redirect to module details or content page
                        Response.Redirect($"ViewModule.aspx?umid={moduleId}");
                    }

                    LoadModules(); // Refresh modules to update enrollment status
                }
                catch
                {
                    lblMessage.Text = "Error processing module action.";
                }
            }
        }

        #endregion
    }
}
