using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Admin
{
    public partial class ManageUsers : System.Web.UI.Page
    {
        private UserController userController = new UserController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers();
                HideForm();
            }
        }

        private void LoadUsers()
        {
            try
            {
                gvUsers.DataSource = userController.GetAllUsers();
                gvUsers.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading users: " + ex.Message, false);
            }
        }

        protected void btnShowAddForm_Click(object sender, EventArgs e)
        {
            // This is now handled by client-side JavaScript
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            // Validate the form
            Page.Validate("UserForm");
            if (!Page.IsValid)
            {
                ShowForm(); // Keep form open if validation fails
                return;
            }

            try
            {
                bool isEdit = !string.IsNullOrEmpty(hfUserID.Value);
                int? age = !string.IsNullOrWhiteSpace(txtAge.Text) ? Convert.ToInt32(txtAge.Text) : (int?)null;
                DateTime? dob = !string.IsNullOrWhiteSpace(txtDateOfBirth.Text) ? Convert.ToDateTime(txtDateOfBirth.Text) : (DateTime?)null;
                string role = ddlRole.SelectedValue;

                if (isEdit)
                {
                    int userId = Convert.ToInt32(hfUserID.Value);
                    User existingUser = userController.GetUserById(userId);
                    if (existingUser != null)
                    {
                        existingUser.FullName = txtFullName.Text.Trim();
                        existingUser.Email = txtEmail.Text.Trim();
                        existingUser.Role = role;
                        existingUser.Age = age;
                        existingUser.DateOfBirth = dob;
                        existingUser.Address = txtAddress.Text.Trim();
                        existingUser.IsActive = chkIsActive.Checked;

                        // Update password if provided
                        if (!string.IsNullOrWhiteSpace(txtPassword.Text))
                        {
                            existingUser.PasswordHash = MindScapeLMS.Helpers.SecurityHelper.HashPassword(txtPassword.Text);
                        }

                        bool success = userController.UpdateUser(existingUser);

                        ShowMessage(success ? "User updated successfully!" : "Failed to update user.", success);
                        if (success)
                        {
                            LoadUsers();
                            HideForm();
                        }
                        else
                        {
                            ShowForm(); // Keep form open on failure
                        }
                    }
                }
                else
                {
                    // Additional validation for new users
                    if (string.IsNullOrWhiteSpace(txtPassword.Text))
                    {
                        ShowMessage("Password is required for new users.", false);
                        ShowForm();
                        return;
                    }

                    bool success = userController.RegisterUser(
                        txtFullName.Text.Trim(),
                        txtEmail.Text.Trim(),
                        txtPassword.Text,
                        age,
                        dob,
                        txtAddress.Text.Trim()
                    );

                    if (success && role == "Admin")
                    {
                        User newUser = userController.GetUserByEmail(txtEmail.Text.Trim());
                        if (newUser != null)
                        {
                            newUser.Role = "Admin";
                            userController.UpdateUser(newUser);
                        }
                    }

                    ShowMessage(success ? "User added successfully!" : "Failed to add user. Email may already exist.", success);
                    if (success)
                    {
                        LoadUsers();
                        HideForm();
                    }
                    else
                    {
                        ShowForm(); // Keep form open on failure
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
                ShowForm(); // Keep form open on error
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearForm();
            HideForm();
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int userId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditUser")
                LoadUserForEdit(userId);
            else if (e.CommandName == "DeleteUser")
                DeleteUser(userId);
        }

        private void LoadUserForEdit(int userId)
        {
            try
            {
                User user = userController.GetUserById(userId);
                if (user != null)
                {
                    hfUserID.Value = user.UserID.ToString();
                    txtFullName.Text = user.FullName;
                    txtEmail.Text = user.Email;
                    ddlRole.SelectedValue = user.Role;
                    txtAge.Text = user.Age?.ToString() ?? "";
                    txtDateOfBirth.Text = user.DateOfBirth?.ToString("yyyy-MM-dd") ?? "";
                    txtAddress.Text = user.Address;
                    chkIsActive.Checked = user.IsActive;
                    txtPassword.Text = "";

                    lblFormTitle.Text = "Edit User";
                    ShowForm();
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading user: " + ex.Message, false);
            }
        }

        private void DeleteUser(int userId)
        {
            try
            {
                int currentUserId = Session["UserID"] != null ? Convert.ToInt32(Session["UserID"]) : 0;

                if (currentUserId == userId)
                {
                    ShowMessage("You cannot delete your own account.", false);
                    return;
                }

                bool success = userController.DeleteUser(userId);

                ShowMessage(success ? "User deleted successfully!" : "Failed to delete user.", success);

                if (success)
                    LoadUsers();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        private void ShowForm()
        {
            modalOverlay.Attributes["class"] = "modal-overlay active";
            // Register script to show modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowModal", "showModal();", true);
        }

        private void HideForm()
        {
            modalOverlay.Attributes["class"] = "modal-overlay";
            // Register script to hide modal
            ScriptManager.RegisterStartupScript(this, GetType(), "HideModal", "hideModal();", true);
        }

        private void ClearForm()
        {
            hfUserID.Value = "";
            txtFullName.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
            ddlRole.SelectedValue = "Learner";
            txtAge.Text = "";
            txtDateOfBirth.Text = "";
            txtAddress.Text = "";
            chkIsActive.Checked = true;
            lblFormTitle.Text = "Add New User";
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = isSuccess ? "message success" : "message error";
            lblMessage.Visible = true;
        }
    }
}