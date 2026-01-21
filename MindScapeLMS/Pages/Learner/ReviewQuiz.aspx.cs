using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Learner
{
    public partial class ReviewQuiz : System.Web.UI.Page
    {
        private readonly UserQuizController _userQuizController = new UserQuizController();
        private readonly QuizController _quizController = new QuizController();

        private int UserQuizID => Convert.ToInt32(Request.QueryString["uqid"]);
        private int UserId => Convert.ToInt32(Session["UserID"]);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsAuthenticated())
                return;

            if (!IsPostBack)
                LoadQuizReview();
        }

        private bool IsAuthenticated()
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Pages/Public/Login.aspx");
                return false;
            }
            return true;
        }

        private void LoadQuizReview()
        {
            try
            {
                var userQuiz = _userQuizController.GetUserQuizById(UserQuizID);

                if (userQuiz == null || !ValidateUserOwnership(userQuiz))
                    return;

                DisplayQuizInfo(userQuiz);
                BindQuestions(userQuiz);
            }
            catch (Exception ex)
            {
                ShowErrorMessage($"Error loading quiz review: {ex.Message}");
            }
        }

        private bool ValidateUserOwnership(UserQuiz userQuiz)
        {
            if (userQuiz.UserID != UserId)
            {
                ShowErrorMessage("Access denied. You can only review your own quiz attempts.");
                return false;
            }
            return true;
        }

        private void DisplayQuizInfo(UserQuiz userQuiz)
        {
            lblQuizTitle.Text = userQuiz.QuizTitle ?? "Quiz Review";
            lblAttemptInfo.Text = $"Attempt #{userQuiz.AttemptNumber} - {userQuiz.AttemptedAt:MMM dd, yyyy hh:mm tt}";
            lblScore.Text = $"{userQuiz.Score}%";
            lblCorrect.Text = $"{userQuiz.CorrectAnswers} / {userQuiz.TotalQuestions}";
            lblDate.Text = userQuiz.AttemptedAt.ToString("MMM dd, yyyy");

            if (userQuiz.IsPassed)
            {
                lblStatus.Text = "PASSED";
                lblStatus.CssClass = "badge bg-success fs-6";
            }
            else
            {
                lblStatus.Text = "FAILED";
                lblStatus.CssClass = "badge bg-danger fs-6";
            }
        }

        private void BindQuestions(UserQuiz userQuiz)
        {
            var questions = _quizController.GetQuestionsByQuizId(userQuiz.QuizID);
            var questionsWithAnswers = GetQuestionsWithUserAnswers(questions, userQuiz);

            rptQuestions.DataSource = questionsWithAnswers;
            rptQuestions.DataBind();
        }

        private List<QuizQuestionReview> GetQuestionsWithUserAnswers(List<QuizQuestion> questions, UserQuiz userQuiz)
        {
            var reviewList = new List<QuizQuestionReview>();
            var sessionAnswers = Session["LastQuizAnswers"] as Dictionary<int, string>;

            foreach (var question in questions)
            {
                string userAnswer = GetUserAnswer(question, sessionAnswers, userQuiz);

                reviewList.Add(new QuizQuestionReview
                {
                    QuestionID = question.QuestionID,
                    QuizID = question.QuizID,
                    QuestionText = question.QuestionText,
                    OptionA = question.OptionA,
                    OptionB = question.OptionB,
                    OptionC = question.OptionC,
                    OptionD = question.OptionD,
                    CorrectOption = question.CorrectOption,
                    Explanation = question.Explanation,
                    OrderIndex = question.OrderIndex,
                    UserAnswer = userAnswer,
                    IsCorrect = userAnswer == question.CorrectOption
                });
            }

            return reviewList;
        }

        private string GetUserAnswer(QuizQuestion question, Dictionary<int, string> sessionAnswers, UserQuiz userQuiz)
        {
            if (sessionAnswers != null && sessionAnswers.ContainsKey(question.QuestionID))
                return sessionAnswers[question.QuestionID];

            // Fallback: Simulate answers based on score (for demo only)
            // In production, retrieve from UserQuizAnswer table
            return SimulateUserAnswer(question, userQuiz);
        }

        private string SimulateUserAnswer(QuizQuestion question, UserQuiz userQuiz)
        {
            Random rand = new Random(question.QuestionID + UserQuizID);
            int successRate = (int)((userQuiz.CorrectAnswers * 100.0) / userQuiz.TotalQuestions);

            if (rand.Next(100) < successRate)
                return question.CorrectOption;

            string[] options = { "A", "B", "C", "D" };
            var wrongOptions = options.Where(o => o != question.CorrectOption).ToArray();
            return wrongOptions[rand.Next(wrongOptions.Length)];
        }

        protected void rptQuestions_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem)
                return;

            var question = (QuizQuestionReview)e.Item.DataItem;
            StyleQuestionCard(e, question);
            StyleQuestionStatus(e, question);
            StyleOptions(e, question);
            ShowExplanation(e, question);
        }

        private void StyleQuestionCard(RepeaterItemEventArgs e, QuizQuestionReview question)
        {
            var cardDiv = e.Item.FindControl("questionCard") as HtmlGenericControl;
            if (cardDiv != null)
            {
                cardDiv.Attributes["class"] += question.IsCorrect ? " question-correct" : " question-incorrect";
            }
        }

        private void StyleQuestionStatus(RepeaterItemEventArgs e, QuizQuestionReview question)
        {
            var lblQuestionStatus = (Label)e.Item.FindControl("lblQuestionStatus");
            if (lblQuestionStatus == null) return;

            if (question.IsCorrect)
            {
                lblQuestionStatus.Text = "✓ Correct";
                lblQuestionStatus.CssClass = "badge bg-success fs-6";
            }
            else
            {
                lblQuestionStatus.Text = "✗ Incorrect";
                lblQuestionStatus.CssClass = "badge bg-danger fs-6";
            }
        }

        private void StyleOptions(RepeaterItemEventArgs e, QuizQuestionReview question)
        {
            StyleOption(e, "optionA", "A", question);
            StyleOption(e, "optionB", "B", question);
            StyleOption(e, "optionC", "C", question);
            StyleOption(e, "optionD", "D", question);
        }

        private void StyleOption(RepeaterItemEventArgs e, string controlId, string option, QuizQuestionReview question)
        {
            var optionDiv = e.Item.FindControl(controlId) as HtmlGenericControl;
            var indicatorLabel = e.Item.FindControl($"lbl{controlId}Indicator") as Label;

            if (optionDiv == null || indicatorLabel == null) return;

            if (option == question.CorrectOption)
            {
                optionDiv.Attributes["class"] += " option-correct";
                indicatorLabel.Text = "✓ Correct Answer";
                indicatorLabel.CssClass += " indicator-correct";
                indicatorLabel.Visible = true;
            }
            else if (option == question.UserAnswer)
            {
                optionDiv.Attributes["class"] += " option-incorrect";
                indicatorLabel.Text = "✗ Your Answer";
                indicatorLabel.CssClass += " indicator-incorrect";
                indicatorLabel.Visible = true;
            }
        }

        private void ShowExplanation(RepeaterItemEventArgs e, QuizQuestionReview question)
        {
            var pnlExplanation = (Panel)e.Item.FindControl("pnlExplanation");
            if (pnlExplanation != null && !string.IsNullOrEmpty(question.Explanation))
            {
                pnlExplanation.Visible = true;
            }
        }

        private void ShowErrorMessage(string message)
        {
            lblMessage.Text = message;
            pnlMessage.Visible = true;
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect($"QuizResult.aspx?uqid={UserQuizID}");
        }

        protected void btnRetakeQuiz_Click(object sender, EventArgs e)
        {
            var userQuiz = _userQuizController.GetUserQuizById(UserQuizID);
            if (userQuiz != null)
                Response.Redirect($"TakeQuiz.aspx?qid={userQuiz.QuizID}");
        }

        protected void btnBackToQuizzes_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/Learner/MyQuiz.aspx");
        }
    }

    public class QuizQuestionReview : QuizQuestion
    {
        public string UserAnswer { get; set; }
        public bool IsCorrect { get; set; }
    }
}