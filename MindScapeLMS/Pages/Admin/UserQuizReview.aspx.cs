using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Admin
{
    public partial class UserQuizReview : Page
    {
        UserQuizController userQuizController = new UserQuizController();
        UserController userController = new UserController();
        QuizController quizController = new QuizController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDropdowns();
                LoadQuizAttempts();
            }
        }

        private void LoadDropdowns()
        {
            ddlUsers.Items.Clear();
            ddlUsers.Items.Add(new ListItem("-- All Users --", "0"));

            foreach (var u in userController.GetAllUsers())
                ddlUsers.Items.Add(new ListItem(u.FullName, u.UserID.ToString()));

            ddlQuizzes.Items.Clear();
            ddlQuizzes.Items.Add(new ListItem("-- All Quizzes --", "0"));

            foreach (var q in quizController.GetAllQuizzes(false))
                ddlQuizzes.Items.Add(new ListItem(q.Title, q.QuizID.ToString()));
        }

        private void LoadQuizAttempts(int? userId = null, int? quizId = null, string status = "All")
        {
            var data = userQuizController.GetAllUserQuizResults(userId, quizId);

            if (status == "Passed")
                data = data.Where(x => x.IsPassed).ToList();
            else if (status == "Failed")
                data = data.Where(x => !x.IsPassed).ToList();

            gvQuizAttempts.DataSource = data;
            gvQuizAttempts.DataBind();
        }

        protected void ddlUsers_SelectedIndexChanged(object sender, EventArgs e) => ApplyFilters();
        protected void ddlQuizzes_SelectedIndexChanged(object sender, EventArgs e) => ApplyFilters();
        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e) => ApplyFilters();

        private void ApplyFilters()
        {
            int? userId = ddlUsers.SelectedValue == "0" ? null : (int?)int.Parse(ddlUsers.SelectedValue);
            int? quizId = ddlQuizzes.SelectedValue == "0" ? null : (int?)int.Parse(ddlQuizzes.SelectedValue);
            LoadQuizAttempts(userId, quizId, ddlStatus.SelectedValue);
        }

        protected void gvQuizAttempts_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvQuizAttempts.PageIndex = e.NewPageIndex;
            ApplyFilters();
        }

        protected void gvQuizAttempts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ViewDetails")
                Response.Redirect("AdminQuizResult.aspx?uqid=" + id);

            if (e.CommandName == "DeleteAttempt")
            {
                userQuizController.DeleteUserQuizAttempt(id);
                ApplyFilters();
            }
        }
    }
}
