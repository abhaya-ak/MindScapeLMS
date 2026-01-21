using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Learner
{
    public partial class MyQuiz : System.Web.UI.Page
    {
        private readonly UserQuizController _uqController = new UserQuizController();
        private readonly QuizController _quizController = new QuizController();

        private int UserId => Convert.ToInt32(Session["UserID"]);
        private string CurrentFilter => ViewState["SearchFilter"] as string ?? "";
        private ViewMode CurrentViewMode
        {
            get => ViewState["ViewMode"] as ViewMode? ?? ViewMode.All;
            set => ViewState["ViewMode"] = value;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsAuthenticated())
                return;

            if (!IsPostBack)
            {
                InitializePage();
                LoadQuizzes();
            }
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

        private void InitializePage()
        {
            CurrentViewMode = ViewMode.All;
            txtSearch.Text = "";
            searchPanel.Visible = true;
        }

        private void LoadQuizzes()
        {
            try
            {
                // Get all active quizzes
                var allQuizzes = _quizController.GetAllQuizzes(includeInactive: false);
                if (allQuizzes == null || allQuizzes.Count == 0)
                {
                    ShowNoQuizzesMessage();
                    return;
                }

                // Get user's quiz attempts
                var userQuizzes = _uqController.GetUserQuizzes(UserId);

                // Separate taken and untaken quizzes
                var takenQuizzes = new List<QuizAttemptInfo>();
                var untakenQuizzes = new List<QuizAttemptInfo>();

                foreach (var quiz in allQuizzes)
                {
                    var attempts = userQuizzes.Where(uq => uq.QuizID == quiz.QuizID).ToList();

                    if (attempts.Any())
                    {
                        // User has taken this quiz
                        var bestAttempt = attempts.OrderByDescending(a => a.Score).FirstOrDefault();
                        takenQuizzes.Add(new QuizAttemptInfo
                        {
                            QuizID = quiz.QuizID,
                            QuizTitle = quiz.Title,
                            ModuleTitle = quiz.ModuleTitle,
                            Score = bestAttempt?.Score ?? 0,
                            IsPassed = bestAttempt?.IsPassed ?? false,
                            UserQuizID = bestAttempt?.UserQuizID ?? 0,
                            AttemptCount = attempts.Count,
                            LastAttempt = bestAttempt?.AttemptedAt
                        });
                    }
                    else
                    {
                        // User hasn't taken this quiz
                        untakenQuizzes.Add(new QuizAttemptInfo
                        {
                            QuizID = quiz.QuizID,
                            QuizTitle = quiz.Title,
                            ModuleTitle = quiz.ModuleTitle,
                            Score = 0,
                            IsPassed = false,
                            UserQuizID = 0,
                            AttemptCount = 0,
                            LastAttempt = null
                        });
                    }
                }

                // Apply search filter only to untaken quizzes
                if (!string.IsNullOrWhiteSpace(CurrentFilter))
                {
                    untakenQuizzes = untakenQuizzes
                        .Where(q => q.QuizTitle.IndexOf(CurrentFilter, StringComparison.OrdinalIgnoreCase) >= 0 ||
                                   q.ModuleTitle.IndexOf(CurrentFilter, StringComparison.OrdinalIgnoreCase) >= 0)
                        .ToList();
                }

                // Apply view mode filter
                switch (CurrentViewMode)
                {
                    case ViewMode.Taken:
                        untakenQuizzes.Clear();
                        break;
                    case ViewMode.Untaken:
                        takenQuizzes.Clear();
                        break;
                        // ViewMode.All shows both
                }

                // Bind taken quizzes
                if (takenQuizzes.Any())
                {
                    rptTakenQuizzes.DataSource = takenQuizzes;
                    rptTakenQuizzes.DataBind();
                    pnlNoTakenQuizzes.Visible = false;
                    lblTakenCount.Text = takenQuizzes.Count.ToString();
                }
                else
                {
                    pnlNoTakenQuizzes.Visible = true;
                    rptTakenQuizzes.Visible = false;
                    lblTakenCount.Text = "0";
                }

                // Bind untaken quizzes
                if (untakenQuizzes.Any())
                {
                    rptUntakenQuizzes.DataSource = untakenQuizzes;
                    rptUntakenQuizzes.DataBind();
                    pnlNoUntakenQuizzes.Visible = false;
                    lblUntakenCount.Text = untakenQuizzes.Count.ToString();

                    // Show search panel only when there are untaken quizzes
                    searchPanel.Visible = true;
                }
                else
                {
                    pnlNoUntakenQuizzes.Visible = true;
                    rptUntakenQuizzes.Visible = false;
                    lblUntakenCount.Text = "0";

                    // Hide search panel if no untaken quizzes
                    if (CurrentViewMode == ViewMode.Untaken || takenQuizzes.Any())
                        searchPanel.Visible = false;
                }
            }
            catch (Exception ex)
            {
                ShowErrorMessage($"Error loading quizzes: {ex.Message}");
            }
        }

        protected string FormatDate(object date)
        {
            if (date == null || Convert.IsDBNull(date))
                return "Never";

            DateTime dt = Convert.ToDateTime(date);
            return dt.ToString("MMM dd, yyyy");
        }

        protected void rptQuizzes_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            try
            {
                switch (e.CommandName)
                {
                    case "take":
                        int quizId = Convert.ToInt32(e.CommandArgument);
                        Response.Redirect($"~/Pages/Learner/TakeQuiz.aspx?qid={quizId}");
                        break;

                    case "viewresults":
                        int userQuizId = Convert.ToInt32(e.CommandArgument);
                        Response.Redirect($"~/Pages/Learner/QuizResult.aspx?uqid={userQuizId}");
                        break;

                    case "review":
                        int reviewQuizId = Convert.ToInt32(e.CommandArgument);
                        Response.Redirect($"~/Pages/Learner/ReviewQuiz.aspx?uqid={reviewQuizId}");
                        break;
                }
            }
            catch (Exception ex)
            {
                ShowErrorMessage($"Error: {ex.Message}");
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            ViewState["SearchFilter"] = txtSearch.Text.Trim();
            CurrentViewMode = ViewMode.Untaken; // Auto-switch to untaken view when searching
            LoadQuizzes();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ViewState["SearchFilter"] = "";
            CurrentViewMode = ViewMode.All;
            LoadQuizzes();
        }

        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            CurrentViewMode = ViewMode.All;
            LoadQuizzes();
        }

        protected void btnShowTaken_Click(object sender, EventArgs e)
        {
            CurrentViewMode = ViewMode.Taken;
            LoadQuizzes();
        }

        protected void btnShowUntaken_Click(object sender, EventArgs e)
        {
            CurrentViewMode = ViewMode.Untaken;
            LoadQuizzes();
        }

        private void ShowNoQuizzesMessage()
        {
            pnlNoTakenQuizzes.Visible = false;
            pnlNoUntakenQuizzes.Visible = false;
            searchPanel.Visible = false;

            lblMessage.Text = "There are currently no quizzes available. Please check back later.";
            lblMessage.CssClass = "alert alert-info";
            lblMessage.Visible = true;
        }

        private void ShowErrorMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-danger";
            lblMessage.Visible = true;
        }

        // Helper classes
        private enum ViewMode
        {
            All,
            Taken,
            Untaken
        }

        private class QuizAttemptInfo
        {
            public int QuizID { get; set; }
            public string QuizTitle { get; set; }
            public string ModuleTitle { get; set; }
            public decimal Score { get; set; }
            public bool IsPassed { get; set; }
            public int UserQuizID { get; set; }
            public int AttemptCount { get; set; }
            public DateTime? LastAttempt { get; set; }
        }
    }
}