using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Admin
{
    public partial class ManageQuizzes : System.Web.UI.Page
    {
        private QuizController quizController = new QuizController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadModulesDropdown();
                LoadFilterModulesDropdown();
                LoadQuizzes();
                LoadStatistics();
            }
        }

        private void LoadModulesDropdown()
        {
            try
            {
                DataTable dt = quizController.GetModulesForDropdown();

                ddlModule.DataSource = dt;
                ddlModule.DataTextField = "Title";
                ddlModule.DataValueField = "ModuleID";
                ddlModule.DataBind();
                ddlModule.Items.Insert(0, new ListItem("-- Select Module --", "0"));
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading modules: " + ex.Message, false);
            }
        }

        private void LoadFilterModulesDropdown()
        {
            try
            {
                DataTable dt = quizController.GetModulesForDropdown();

                ddlFilterModule.DataSource = dt;
                ddlFilterModule.DataTextField = "Title";
                ddlFilterModule.DataValueField = "ModuleID";
                ddlFilterModule.DataBind();
                ddlFilterModule.Items.Insert(0, new ListItem("-- All Modules --", "0"));
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading filter modules: " + ex.Message, false);
            }
        }

        private void LoadQuizzes()
        {
            try
            {
                bool includeInactive = chkShowInactive.Checked;
                int? moduleId = null;

                if (ddlFilterModule.SelectedValue != "0")
                {
                    moduleId = Convert.ToInt32(ddlFilterModule.SelectedValue);
                }

                var quizzes = quizController.GetAllQuizzes(includeInactive, moduleId);

                if (quizzes != null && quizzes.Count > 0)
                {
                    rptQuizzes.DataSource = quizzes;
                    rptQuizzes.DataBind();
                    pnlEmptyState.Visible = false;
                }
                else
                {
                    rptQuizzes.DataSource = null;
                    rptQuizzes.DataBind();
                    pnlEmptyState.Visible = true;
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading quizzes: " + ex.Message, false);
            }
        }

        private void LoadStatistics()
        {
            try
            {
                var allQuizzes = quizController.GetAllQuizzes(true);
                var activeQuizzes = quizController.GetAllQuizzes(false);

                lblTotalQuizzes.Text = allQuizzes.Count.ToString();
                lblActiveQuizzes.Text = activeQuizzes.Count.ToString();

                int totalQuestions = 0;
                foreach (var quiz in allQuizzes)
                {
                    totalQuestions += quiz.TotalQuestions;
                }
                lblTotalQuestions.Text = totalQuestions.ToString();
            }
            catch (Exception ex)
            {
                // Log error
            }
        }

        protected void btnApplyFilter_Click(object sender, EventArgs e)
        {
            LoadQuizzes();
            LoadStatistics();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            // Validate the form
            Page.Validate("QuizForm");
            if (!Page.IsValid)
            {
                OpenModal();
                return;
            }

            try
            {
                bool isEdit = !string.IsNullOrEmpty(hfQuizID.Value);

                if (isEdit)
                {
                    // Update existing quiz
                    int quizId = Convert.ToInt32(hfQuizID.Value);
                    Quiz quiz = quizController.GetQuizById(quizId, true);

                    if (quiz != null)
                    {
                        quiz.ModuleID = Convert.ToInt32(ddlModule.SelectedValue);
                        quiz.Title = txtTitle.Text.Trim();
                        quiz.Description = txtDescription.Text.Trim();
                        quiz.PassingScore = Convert.ToInt32(txtPassingScore.Text);
                        quiz.IsActive = chkIsActive.Checked;

                        bool success = quizController.UpdateQuiz(quiz);

                        if (success)
                        {
                            ShowMessage("Quiz updated successfully!", true);
                            LoadQuizzes();
                            LoadStatistics();
                            CloseModal();
                            ClearForm();
                        }
                        else
                        {
                            ShowMessage("Failed to update quiz.", false);
                            OpenModal();
                        }
                    }
                }
                else
                {
                    // Add new quiz
                    Quiz quiz = new Quiz
                    {
                        ModuleID = Convert.ToInt32(ddlModule.SelectedValue),
                        Title = txtTitle.Text.Trim(),
                        Description = txtDescription.Text.Trim(),
                        PassingScore = Convert.ToInt32(txtPassingScore.Text),
                        IsActive = chkIsActive.Checked
                    };

                    bool success = quizController.InsertQuiz(quiz);

                    if (success)
                    {
                        ShowMessage("Quiz added successfully!", true);
                        LoadQuizzes();
                        LoadStatistics();
                        CloseModal();
                        ClearForm();
                    }
                    else
                    {
                        ShowMessage("Failed to add quiz.", false);
                        OpenModal();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
                OpenModal();
            }
        }

        protected void rptQuizzes_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int quizId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditQuiz")
            {
                LoadQuizForEdit(quizId);
            }
            else if (e.CommandName == "DeleteQuiz")
            {
                DeleteQuiz(quizId);
            }
            else if (e.CommandName == "RestoreQuiz")
            {
                RestoreQuiz(quizId);
            }
            else if (e.CommandName == "ManageQuestions")
            {
                Response.Redirect($"ManageQuestions.aspx?quizId={quizId}");
            }
        }

        private void LoadQuizForEdit(int quizId)
        {
            try
            {
                Quiz quiz = quizController.GetQuizById(quizId, true);

                if (quiz != null)
                {
                    hfQuizID.Value = quiz.QuizID.ToString();
                    txtTitle.Text = quiz.Title;
                    txtDescription.Text = quiz.Description;
                    ddlModule.SelectedValue = quiz.ModuleID.ToString();
                    txtPassingScore.Text = quiz.PassingScore.ToString();
                    txtTotalQuestions.Text = quiz.TotalQuestions.ToString();
                    chkIsActive.Checked = quiz.IsActive;

                    lblFormTitle.Text = "Edit Quiz";
                    OpenModal();
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading quiz: " + ex.Message, false);
            }
        }

        private void DeleteQuiz(int quizId)
        {
            try
            {
                bool success = quizController.DeleteQuiz(quizId);

                if (success)
                {
                    ShowMessage("Quiz deleted successfully! (Set to inactive)", true);
                    LoadQuizzes();
                    LoadStatistics();
                }
                else
                {
                    ShowMessage("Failed to delete quiz.", false);
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        private void RestoreQuiz(int quizId)
        {
            try
            {
                bool success = quizController.RestoreQuiz(quizId);

                if (success)
                {
                    ShowMessage("Quiz restored successfully!", true);
                    LoadQuizzes();
                    LoadStatistics();
                }
                else
                {
                    ShowMessage("Failed to restore quiz.", false);
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        private void OpenModal()
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "openModal", "openModal();", true);
        }

        private void CloseModal()
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "closeModal", "closeModal();", true);
        }

        private void ClearForm()
        {
            hfQuizID.Value = "";
            txtTitle.Text = "";
            txtDescription.Text = "";
            ddlModule.SelectedIndex = 0;
            txtPassingScore.Text = "60";
            txtTotalQuestions.Text = "0";
            chkIsActive.Checked = true;
            lblFormTitle.Text = "Add New Quiz";
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = isSuccess ? "message success" : "message error-msg";
            lblMessage.Visible = true;
        }

        // Helper methods for Repeater data binding
        protected string GetQuizCardClass(object isActive)
        {
            if (isActive == null || isActive == DBNull.Value)
                return "quiz-card inactive";

            bool active = Convert.ToBoolean(isActive);
            return active ? "quiz-card" : "quiz-card inactive";
        }

        protected string GetStatusClass(object isActive)
        {
            if (isActive == null || isActive == DBNull.Value)
                return "status-badge status-inactive";

            bool active = Convert.ToBoolean(isActive);
            return active ? "status-badge status-active" : "status-badge status-inactive";
        }

        protected string GetStatusText(object isActive)
        {
            if (isActive == null || isActive == DBNull.Value)
                return "Inactive";

            return Convert.ToBoolean(isActive) ? "Active" : "Inactive";
        }

        protected string GetTruncatedDescription(object description)
        {
            if (description == null || description == DBNull.Value || string.IsNullOrEmpty(description.ToString()))
                return "No description available";

            string desc = description.ToString();
            if (desc.Length > 100)
                return desc.Substring(0, 100) + "...";

            return desc;
        }
    }
}