using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Learner
{
    public partial class MyProfile : System.Web.UI.Page
    {
        private UserController userController = new UserController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadUserProfile();
        }

        private void LoadUserProfile()
        {
            // Example: If you're storing UserID in session after login
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);
            User user = userController.GetUserById(userId);

            if (user == null)
            {
                lblMessage.Text = "<span class='error-msg'>User not found.</span>";
                return;
            }

            hfUserID.Value = user.UserID.ToString();
            txtFullName.Text = user.FullName;
            txtEmail.Text = user.Email;
            txtAge.Text = user.Age?.ToString() ?? "";
            txtDOB.Text = user.DateOfBirth?.ToString("yyyy-MM-dd") ?? "";
            txtAddress.Text = user.Address;
        }
        protected void ValidateDOBMatch(object source, ServerValidateEventArgs args)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(txtDOB.Text) || string.IsNullOrWhiteSpace(txtAge.Text))
                {
                    args.IsValid = true;
                    return;
                }

                DateTime dob = Convert.ToDateTime(txtDOB.Text);
                int age = Convert.ToInt32(txtAge.Text);

                int calculatedAge = DateTime.Now.Year - dob.Year;
                if (dob.Date > DateTime.Now.AddYears(-calculatedAge))
                    calculatedAge--;

                args.IsValid = calculatedAge == age;
            }
            catch
            {
                args.IsValid = false;
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            Page.Validate();
            if (!Page.IsValid)
            {
                lblMessage.Text = "<span class='error-msg'>Please fix the highlighted errors.</span>";
                return;
            }

            try
            {
                int userId = Convert.ToInt32(hfUserID.Value);
                User user = userController.GetUserById(userId);

                if (user == null)
                {
                    lblMessage.Text = "<span class='error-msg'>Invalid user.</span>";
                    return;
                }

                // Update fields
                user.FullName = txtFullName.Text.Trim();
                user.Age = string.IsNullOrWhiteSpace(txtAge.Text) ? (int?)null : Convert.ToInt32(txtAge.Text);
                user.DateOfBirth = string.IsNullOrWhiteSpace(txtDOB.Text) ? (DateTime?)null : Convert.ToDateTime(txtDOB.Text);
                user.Address = txtAddress.Text.Trim();

                bool updated = userController.UpdateUser(user);

                lblMessage.Text = updated
                    ? "<span class='success-msg'>Profile updated successfully.</span>"
                    : "<span class='error-msg'>Update failed. Try again.</span>";
            }
            catch (Exception ex)
            {
                lblMessage.Text = "<span class='error-msg'>Error: " + ex.Message + "</span>";
            }
        }

    }
}
