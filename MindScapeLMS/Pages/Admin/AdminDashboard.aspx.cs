using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Admin
{
    public partial class AdminDashboard : System.Web.UI.Page
    {

        private string connectionString = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Session check is done in Admin.Master
            if (!IsPostBack)
            {
                LoadDashboardStats();
            }
        }

        private void LoadDashboardStats()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();

                    // Get total users
                    SqlCommand cmdUsers = new SqlCommand("SELECT COUNT(*) FROM [User] WHERE IsActive = 1", conn);
                    lblTotalUsers.Text = cmdUsers.ExecuteScalar().ToString();

                    // Get total modules
                    SqlCommand cmdModules = new SqlCommand("SELECT COUNT(*) FROM Module WHERE IsActive = 1", conn);
                    lblTotalModules.Text = cmdModules.ExecuteScalar().ToString();

                    // Get total quizzes
                    SqlCommand cmdQuizzes = new SqlCommand("SELECT COUNT(*) FROM Quiz WHERE IsActive = 1", conn);
                    lblTotalQuizzes.Text = cmdQuizzes.ExecuteScalar().ToString();

                    // Get active learners (logged in last 30 days)
                    SqlCommand cmdLearners = new SqlCommand(
                        "SELECT COUNT(*) FROM [User] WHERE Role = 'Learner' AND IsActive = 1", conn);
                    lblActiveLearners.Text = cmdLearners.ExecuteScalar().ToString();
                }
            }
            catch (Exception ex)
            {
                // Log error
            }
        }

        protected void btnManageUsers_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageUsers.aspx");
        }

        protected void btnManageModules_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageModules.aspx");
        }

        protected void btnManageQuizzes_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageQuizzes.aspx");
        }

        protected void btnManageResources_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageResources.aspx");
        }
    }
}