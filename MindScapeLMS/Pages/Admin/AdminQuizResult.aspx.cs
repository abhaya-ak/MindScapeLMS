using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.Web.UI;

namespace MindScapeLMS.Pages.Admin
{
    public partial class AdminQuizResult : Page
    {
        private readonly UserQuizController userQuizController = new UserQuizController();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Admin authentication
         
            if (!IsPostBack)
                LoadQuizResult();
        }

        private void LoadQuizResult()
        {
            if (!int.TryParse(Request.QueryString["uqid"], out int userQuizId))
            {
                ShowError("Invalid quiz attempt.");
                return;
            }

            UserQuiz result = userQuizController.GetUserQuizById(userQuizId);

            if (result == null)
            {
                ShowError("Quiz attempt not found.");
                return;
            }

            BindResult(result);
        }

        private void BindResult(UserQuiz r)
        {
            lblQuizTitle.Text = r.QuizTitle;
            lblAttemptNumber.Text = $"Attempt #{r.AttemptNumber}";
            lblScore.Text = $"{r.Score}%";
            lblCorrectAnswers.Text = $"{r.CorrectAnswers} / {r.TotalQuestions}";
            lblPassStatus.Text = r.PassStatus;
            lblAttemptDate.Text = r.AttemptedAt.ToString("MMM dd, yyyy hh:mm tt");

            lblCompletedDate.Text = r.CompletedAt.HasValue
                ? r.CompletedAt.Value.ToString("MMM dd, yyyy hh:mm tt")
                : "In Progress";

            lblTimeSpent.Text = r.CompletedAt.HasValue
                ? r.TimeSpentFormatted
                : "N/A";

            // Pass / Fail styling
            if (r.IsPassed)
            {
                pnlPassStatus.CssClass = "alert alert-success text-center mb-4";
                lblPassStatusIcon.Text = "✓";
                lblPassStatusMessage.Text = "PASSED";
            }
            else
            {
                pnlPassStatus.CssClass = "alert alert-danger text-center mb-4";
                lblPassStatusIcon.Text = "✗";
                lblPassStatusMessage.Text = "FAILED";
            }

            // Previous attempts (same user + same quiz)
            var attempts = userQuizController.GetAllUserQuizAttempts(r.UserID, r.QuizID);
            if (attempts.Count > 1)
            {
                rptPreviousAttempts.DataSource =
                    attempts.FindAll(a => a.UserQuizID != r.UserQuizID);
                rptPreviousAttempts.DataBind();
                pnlPreviousAttempts.Visible = true;
            }

            // Best score
            int bestScore = userQuizController.GetUserBestScore(r.UserID, r.QuizID);
            lblBestScore.Text = $"Best Score: {bestScore}%";

            pnlResult.Visible = true;
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserQuizReview.aspx");
        }

        private void ShowError(string msg)
        {
            lblMessage.Text = msg;
            lblMessage.CssClass = "alert alert-danger";
            lblMessage.Visible = true;
            pnlResult.Visible = false;
        }
    }
}
