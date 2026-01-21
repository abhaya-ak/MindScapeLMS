using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.Web.UI;

namespace MindScapeLMS.Pages.Learner
{
    public partial class QuizResult : System.Web.UI.Page
    {
        UserQuizController userQuizController = new UserQuizController();
        QuizController quizController = new QuizController();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check authentication
            if (Session["UserID"] == null)
                Response.Redirect("~/Pages/Public/Login.aspx");

            if (!IsPostBack)
                LoadQuizResult();
        }

        private void LoadQuizResult()
        {
            try
            {
                int userQuizId = Convert.ToInt32(Request.QueryString["uqid"]);
                int userId = Convert.ToInt32(Session["UserID"]);

                // Get the quiz attempt
                UserQuiz result = userQuizController.GetUserQuizById(userQuizId);

                if (result == null || result.UserID != userId)
                {
                    lblMessage.Text = "Quiz result not found or access denied.";
                    lblMessage.CssClass = "alert alert-danger";
                    pnlResult.Visible = false;
                    return;
                }

                // Display result details
                lblQuizTitle.Text = result.QuizTitle ?? "Quiz Result";
                lblAttemptNumber.Text = $"Attempt #{result.AttemptNumber}";
                lblScore.Text = $"{result.Score}%";
                lblCorrectAnswers.Text = $"{result.CorrectAnswers} / {result.TotalQuestions}";
                lblPassStatus.Text = result.PassStatus;
                lblAttemptDate.Text = result.AttemptedAt.ToString("MMM dd, yyyy hh:mm tt");

                if (result.CompletedAt.HasValue)
                {
                    lblCompletedDate.Text = result.CompletedAt.Value.ToString("MMM dd, yyyy hh:mm tt");
                    lblTimeSpent.Text = result.TimeSpentFormatted;
                }
                else
                {
                    lblCompletedDate.Text = "In Progress";
                    lblTimeSpent.Text = "N/A";
                }

                // Set pass/fail styling
                if (result.IsPassed)
                {
                    pnlPassStatus.CssClass = "alert alert-success";
                    lblPassStatusMessage.Text = $"Congratulations! You passed with {result.Score}%";
                    lblPassStatusIcon.Text = "✓";
                }
                else
                {
                    pnlPassStatus.CssClass = "alert alert-danger";
                    lblPassStatusMessage.Text = $"You scored {result.Score}%. Passing score is {result.PassingScore}%";
                    lblPassStatusIcon.Text = "✗";
                }

                // Show previous attempts if any
                var allAttempts = userQuizController.GetAllUserQuizAttempts(userId, result.QuizID);
                if (allAttempts.Count > 1)
                {
                    rptPreviousAttempts.DataSource = allAttempts.FindAll(a => a.UserQuizID != userQuizId);
                    rptPreviousAttempts.DataBind();
                    pnlPreviousAttempts.Visible = true;
                }

                // Get best score
                int bestScore = userQuizController.GetUserBestScore(userId, result.QuizID);
                lblBestScore.Text = $"Your Best Score: {bestScore}%";
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error loading quiz result: " + ex.Message;
                lblMessage.CssClass = "alert alert-danger";
                pnlResult.Visible = false;
            }
        }

        protected void btnRetakeQuiz_Click(object sender, EventArgs e)
        {
            int userQuizId = Convert.ToInt32(Request.QueryString["uqid"]);
            UserQuiz result = userQuizController.GetUserQuizById(userQuizId);

            if (result != null)
                Response.Redirect($"TakeQuiz.aspx?qid={result.QuizID}");
        }

        protected void btnBackToQuizzes_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/Learner/MyQuiz.aspx");
        }

        protected void btnViewQuestions_Click(object sender, EventArgs e)
        {
            int userQuizId = Convert.ToInt32(Request.QueryString["uqid"]);
            Response.Redirect($"ReviewQuiz.aspx?uqid={userQuizId}");
        }
    }
}