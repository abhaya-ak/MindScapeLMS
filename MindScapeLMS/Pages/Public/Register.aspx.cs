using MindScapeLMS.Controllers;
using System;
using System.Web.UI;

namespace MindScapeLMS.Pages.Public
{
    public partial class Register : System.Web.UI.Page
    {
        private UserController userController = new UserController(); // Replace UserBLL

        protected void Page_Load(object sender, EventArgs e)
        {
            // If already logged in, redirect to appropriate dashboard
            if (Session["UserID"] != null)
            {
                string role = Session["Role"].ToString();
                if (role == "Admin")
                    Response.Redirect("~/Pages/Admin/AdminDashboard.aspx");
                else
                    Response.Redirect("~/Pages/Learner/Dashboard.aspx");
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                // Get form values
                string fullName = txtFullName.Text.Trim();
                string email = txtEmail.Text.Trim();
                string password = txtPassword.Text;
                string confirmPassword = txtConfirmPassword.Text;

                // Server-side validation
                if (string.IsNullOrWhiteSpace(fullName) || string.IsNullOrWhiteSpace(email) ||
                    string.IsNullOrWhiteSpace(password))
                {
                    ShowMessage("Please fill in all required fields.", false);
                    return;
                }

                if (password != confirmPassword)
                {
                    ShowMessage("Passwords do not match.", false);
                    return;
                }

                if (password.Length < 6)
                {
                    ShowMessage("Password must be at least 6 characters long.", false);
                    return;
                }

                // Check if email already exists using UserController
                if (userController.EmailExists(email))
                {
                    ShowMessage("Email already registered. Please use a different email.", false);
                    return;
                }

                // Get optional fields
                int? age = null;
                if (!string.IsNullOrWhiteSpace(txtAge.Text))
                    age = Convert.ToInt32(txtAge.Text);

                DateTime? dob = null;
                if (!string.IsNullOrWhiteSpace(txtDateOfBirth.Text))
                    dob = Convert.ToDateTime(txtDateOfBirth.Text);

                string address = txtAddress.Text.Trim();

                // Register user using UserController
                bool success = userController.RegisterUser(fullName, email, password, age, dob, address);

                if (success)
                {
                    ShowMessage("Registration successful! Redirecting to login...", true);
                    Response.AddHeader("REFRESH", "2;URL=Login.aspx");
                }
                else
                {
                    ShowMessage("Registration failed. Please try again.", false);
                }
            }
            catch (Exception ex)
            {
                ShowMessage("An error occurred: " + ex.Message, false);
            }
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = isSuccess ? "success-message" : "error-message";
            lblMessage.Visible = true;
        }
    }
}
