using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.Linq;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Learner
{
    public partial class TakeQuiz : System.Web.UI.Page
    {
        QuizController quizController = new QuizController();
        UserQuizController userQuizController = new UserQuizController();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check authentication
            if (Session["UserID"] == null)
                Response.Redirect("~/Pages/Public/Login.aspx");

            if (!IsPostBack)
                LoadQuiz();
        }

        private int QuizID => Convert.ToInt32(Request.QueryString["qid"]);

        private void LoadQuiz()
        {
            try
            {
                var quiz = quizController.GetQuizById(QuizID, allowInactive: false);

                if (quiz == null)
                {
                    Response.Redirect("~/Pages/Learner/MyQuiz.aspx");
                    return;
                }

                lblQuizTitle.Text = quiz.Title;

                // Display quiz description if available
                if (!string.IsNullOrEmpty(quiz.Description))
                    lblQuizDescription.Text = quiz.Description;

                // Display quiz info
                lblPassingScore.Text = $"Passing Score: {quiz.PassingScore}%";
                lblTotalQuestions.Text = $"Total Questions: {quiz.TotalQuestions}";

                // Load questions
                var questions = quizController.GetQuestionsByQuizId(QuizID);
                rptQuestions.DataSource = questions;
                rptQuestions.DataBind();

                // Display attempt information
                int userId = Convert.ToInt32(Session["UserID"]);
                int attemptCount = userQuizController.GetUserQuizAttemptCount(userId, QuizID);
                int bestScore = userQuizController.GetUserBestScore(userId, QuizID);

                if (attemptCount > 0)
                {
                    lblAttemptInfo.Text = $"Attempt #{attemptCount + 1} | Best Score: {bestScore}%";
                    lblAttemptInfo.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error loading quiz: " + ex.Message;
                lblMessage.CssClass = "alert alert-danger";
                btnSubmit.Enabled = false;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                var questions = quizController.GetQuestionsByQuizId(QuizID);

                if (questions == null || questions.Count == 0)
                {
                    lblMessage.Text = "No questions found for this quiz.";
                    lblMessage.CssClass = "alert alert-danger";
                    return;
                }

                int correct = 0;
                int answered = 0;

                // Calculate score
                for (int i = 0; i < rptQuestions.Items.Count; i++)
                {
                    var rb = (RadioButtonList)rptQuestions.Items[i].FindControl("rbOptions");

                    if (rb != null && !string.IsNullOrEmpty(rb.SelectedValue))
                    {
                        answered++;
                        string answer = rb.SelectedValue;

                        if (answer == questions[i].CorrectOption)
                            correct++;
                    }
                }

                // Check if all questions are answered
                if (answered < questions.Count)
                {
                    lblMessage.Text = $"Please answer all questions. You have answered {answered} out of {questions.Count} questions.";
                    lblMessage.CssClass = "alert alert-warning";
                    return;
                }

                int total = questions.Count;
                int score = (int)((correct * 100.0) / total);

                var quiz = quizController.GetQuizById(QuizID);
                bool passed = score >= quiz.PassingScore;

                // Create new quiz attempt
                var attempt = new UserQuiz
                {
                    UserID = userId,
                    QuizID = QuizID,
                    CorrectAnswers = correct,
                    TotalQuestions = total,
                    Score = score,
                    IsPassed = passed,
                    AttemptedAt = DateTime.Now,
                    CompletedAt = DateTime.Now
                };

                // Save the attempt
                int userQuizId = userQuizController.SaveNewQuizAttempt(attempt);

                if (userQuizId > 0)
                {
                    // Store result in session for result page
                    Session["LastQuizResult"] = new
                    {
                        QuizTitle = quiz.Title,
                        Score = score,
                        Correct = correct,
                        Total = total,
                        Passed = passed,
                        PassingScore = quiz.PassingScore,
                        UserQuizID = userQuizId
                    };

                    // Redirect to results page
                    Response.Redirect($"QuizResult.aspx?uqid={userQuizId}");
                }
                else
                {
                    lblMessage.Text = "Error saving quiz result. Please try again.";
                    lblMessage.CssClass = "alert alert-danger";
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error submitting quiz: " + ex.Message;
                lblMessage.CssClass = "alert alert-danger";
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/Learner/MyQuiz.aspx");
        }

        // Helper method to bind options to RadioButtonList
        protected void rptQuestions_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                var question = (QuizQuestion)e.Item.DataItem;
                var rbOptions = (RadioButtonList)e.Item.FindControl("rbOptions");

                if (rbOptions != null)
                {
                    rbOptions.Items.Clear();
                    rbOptions.Items.Add(new ListItem($"A. {question.OptionA}", "A"));
                    rbOptions.Items.Add(new ListItem($"B. {question.OptionB}", "B"));
                    rbOptions.Items.Add(new ListItem($"C. {question.OptionC}", "C"));
                    rbOptions.Items.Add(new ListItem($"D. {question.OptionD}", "D"));
                }

                // Set question number
                var lblQuestionNumber = (Label)e.Item.FindControl("lblQuestionNumber");
                if (lblQuestionNumber != null)
                {
                    lblQuestionNumber.Text = $"Question {e.Item.ItemIndex + 1}";
                }
            }
        }
    }
}