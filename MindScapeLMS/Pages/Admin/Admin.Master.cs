using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Admin
{
    public partial class Admin : System.Web.UI.MasterPage
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is logged in
            if (Session["UserID"] == null || Session["Role"] == null)
            {
                Response.Redirect("~/Pages/Public/Login.aspx");
                return;
            }

            // Check if user has Admin role
            string role = Session["Role"].ToString();
            if (role != "Admin")
            {
                // Not authorized - redirect to appropriate page based on role
                if (role == "Learner")
                {
                    Response.Redirect("~/Pages/Learner/Dashboard.aspx");
                }
                else
                {
                    Response.Redirect("~/Pages/Public/Login.aspx");
                }
                return;
            }

            // Display admin name
            if (!IsPostBack && Session["FullName"] != null)
            {
                lblAdminName.Text = Session["FullName"].ToString();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Clear session
            Session.Clear();
            Session.Abandon();

            // Redirect to login
            Response.Redirect("~/Pages/Public/Login.aspx");
        }
    }
}