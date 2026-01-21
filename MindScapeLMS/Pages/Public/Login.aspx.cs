using System;
using MindScapeLMS.Controllers;
using MindScapeLMS.Models;

namespace MindScapeLMS.Pages.Public
{
    public partial class Login : System.Web.UI.Page
    {
        private UserController userController = new UserController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
                RedirectToDashboard();
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                string email = txtEmail.Text.Trim();
                string password = txtPassword.Text;

                if (string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(password))
                {
                    ShowMessage("Please enter both email and password.");
                    return;
                }

                User user = userController.ValidateLogin(email, password);

                if (user != null)
                {
                    Session["UserID"] = user.UserID;
                    Session["FullName"] = user.FullName;
                    Session["Email"] = user.Email;
                    Session["Role"] = user.Role;

                    RedirectToDashboard();
                }
                else
                {
                    ShowMessage("Invalid email or password.");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("An error occurred: " + ex.Message);
            }
        }

        private void RedirectToDashboard()
        {
            if (Session["Role"] == null) return;

            string role = Session["Role"].ToString();

            switch (role)
            {
                case "Admin":
                    Response.Redirect("~/Pages/Admin/AdminDashboard.aspx");
                    break;

                case "Learner":
                    Response.Redirect("~/Pages/Learner/Dashboard.aspx");
                    break;

                default:
                    Response.Redirect("~/Pages/Public/Default.aspx");
                    break;
            }
        }

        private void ShowMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.Visible = true;
        }
    }
}
