using MindScapeLMS.Controllers;
using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MindScapeLMS.Pages.Learner
{
    public partial class MyMoodLog : System.Web.UI.Page
    {
        UserMoodLogController moodLogController = new UserMoodLogController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("~/Pages/Public/Login.aspx");

            if (!IsPostBack)
            {
                LoadMoodLogs();
            }
        }

        private void LoadMoodLogs()
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            string sortOrder = ddlSortOrder.SelectedValue ?? "DESC";

            var allLogs = moodLogController.GetAllMoodLogs(userId, sortOrder);

            rptMoodLogs.DataSource = allLogs;
            rptMoodLogs.DataBind();
        }

        protected void rptMoodLogs_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "delete")
            {
                int moodLogId = Convert.ToInt32(e.CommandArgument);
                int userId = Convert.ToInt32(Session["UserID"]);

                bool deleted = moodLogController.DeleteMoodLog(moodLogId, userId);
                if (deleted)
                {
                    // Reload the logs after deletion
                    LoadMoodLogs();
                }
            }
        }


        protected void ddlSortOrder_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadMoodLogs();
        }
    }
}
