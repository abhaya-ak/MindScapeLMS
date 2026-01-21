using MindScapeLMS.Controllers;
using MindScapeLMS.Helpers;
using System;
using System.ComponentModel.DataAnnotations;
using System.Text.RegularExpressions;

namespace MindScapeLMS.Pages.Public
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        UserController userController = new UserController();

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            // Validation
            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(newPassword) || string.IsNullOrEmpty(confirmPassword))
            {
                lblMessage.Text = "All fields are required.";
                lblMessage.CssClass = "error-message";
                lblMessage.Visible = true;
                return;
            }

            if (newPassword != confirmPassword)
            {
                lblMessage.Text = "Passwords do not match.";
                lblMessage.CssClass = "error-message";
                lblMessage.Visible = true;
                return;
            }

            bool success = userController.ResetPassword(email, newPassword);

            if (success)
            {
                lblMessage.Text = "Password reset successful. You can now log in with your new password.";
                lblMessage.CssClass = "success-message";
                lblMessage.Visible = true;
            }
            else
            {
                lblMessage.Text = "Email not found or account inactive.";
                lblMessage.CssClass = "error-message";
                lblMessage.Visible = true;
            }
        }
    }
}




