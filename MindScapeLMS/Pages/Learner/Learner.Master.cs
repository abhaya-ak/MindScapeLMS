using System;
using System.Web.UI;

namespace MindScapeLMS.Pages.Learner
{
    public partial class Learner : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check login
            if (Session["UserID"] == null || Session["Role"] == null)
            {
                Response.Redirect("~/Pages/Public/Login.aspx");
                return;
            }

            // Check role
            string role = Session["Role"].ToString();
            if (role != "Learner")
            {
                // Redirect to correct dashboard
                if (role == "Admin")
                {
                    Response.Redirect("~/Pages/Admin/AdminDashboard.aspx");
                }
                else
                {
                    Response.Redirect("~/Pages/Public/Login.aspx");
                }
                return;
            }

            // Display learner name
            if (!IsPostBack && Session["FullName"] != null)
            {
                lblLearnerName.Text = Session["FullName"].ToString();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Pages/Public/Login.aspx");
        }
    }
}
