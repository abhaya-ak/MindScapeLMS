using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Admin
{
    public partial class ManageQuestions : System.Web.UI.Page
    {
        private QuizController quizController = new QuizController();
        private int quizId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!int.TryParse(Request.QueryString["quizId"], out quizId))
            {
                Response.Redirect("ManageQuizzes.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadQuizDetails();
                LoadQuestions();
            }
        }

        private void LoadQuizDetails()
        {
            Quiz quiz = quizController.GetQuizById(quizId);
            if (quiz != null)
            {
                lblQuizTitle.Text = quiz.Title;
            }
        }

        private void LoadQuestions()
        {
            var questions = quizController.GetQuestionsByQuizId(quizId);
            gvQuestions.DataSource = questions;
            gvQuestions.DataBind();
        }

        protected void btnShowAddForm_Click(object sender, EventArgs e)
        {
            ClearForm();
            lblFormTitle.Text = "Add New Question";
            ScriptManager.RegisterStartupScript(this, GetType(), "openModal", "openModal();", true);
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "closeModal", "closeModal();", true);
        }

        private void ClearForm()
        {
            hfQuestionID.Value = "";
            txtQuestionText.Text = "";
            txtOptionA.Text = "";
            txtOptionB.Text = "";
            txtOptionC.Text = "";
            txtOptionD.Text = "";
            txtCorrectOption.Text = "";
            txtExplanation.Text = "";
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                // Keep modal open if validation fails
                ScriptManager.RegisterStartupScript(this, GetType(), "openModal", "openModal();", true);
                return;
            }

            QuizQuestion question = new QuizQuestion
            {
                QuestionID = string.IsNullOrEmpty(hfQuestionID.Value) ? 0 : int.Parse(hfQuestionID.Value),
                QuizID = quizId,
                QuestionText = txtQuestionText.Text,
                OptionA = txtOptionA.Text,
                OptionB = txtOptionB.Text,
                OptionC = txtOptionC.Text,
                OptionD = txtOptionD.Text,
                CorrectOption = txtCorrectOption.Text.ToUpper(),
                Explanation = txtExplanation.Text,
                OrderIndex = 0
            };

            bool result = (question.QuestionID == 0)
                ? quizController.InsertQuizQuestion(question)
                : quizController.UpdateQuizQuestion(question);

            if (result)
            {
                quizController.UpdateQuizQuestionCount(quizId);
                LoadQuestions();
                ClearForm();
                ScriptManager.RegisterStartupScript(this, GetType(), "closeModal", "closeModal();", true);

                lblMessage.Text = "Question saved successfully.";
                lblMessage.CssClass = "success";
                lblMessage.Visible = true;
            }
            else
            {
                lblMessage.Text = "Error saving question.";
                lblMessage.CssClass = "error";
                lblMessage.Visible = true;
            }
        }

        protected void gvQuestions_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int questionId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditQuestion")
            {
                QuizQuestion question = quizController.GetQuestionById(questionId);
                if (question != null)
                {
                    hfQuestionID.Value = question.QuestionID.ToString();
                    txtQuestionText.Text = question.QuestionText;
                    txtOptionA.Text = question.OptionA;
                    txtOptionB.Text = question.OptionB;
                    txtOptionC.Text = question.OptionC;
                    txtOptionD.Text = question.OptionD;
                    txtCorrectOption.Text = question.CorrectOption;
                    txtExplanation.Text = question.Explanation;
                    lblFormTitle.Text = "Edit Question";

                    ScriptManager.RegisterStartupScript(this, GetType(), "openModal", "openModal();", true);
                }
            }
            else if (e.CommandName == "DeleteQuestion")
            {
                if (quizController.DeleteQuizQuestion(questionId, quizId))
                {
                    quizController.UpdateQuizQuestionCount(quizId);
                    LoadQuestions();
                    lblMessage.Text = "Question deleted successfully.";
                    lblMessage.CssClass = "success";
                    lblMessage.Visible = true;
                }
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageQuizzes.aspx");
        }
    }
}
