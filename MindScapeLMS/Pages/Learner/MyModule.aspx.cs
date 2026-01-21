using MindScapeLMS.Controllers;
using System;
using System.Linq;

namespace MindScapeLMS.Pages.Learner
{
    public partial class MyModule : System.Web.UI.Page
    {
        UserModuleController umController = new UserModuleController();
        ModuleController moduleController = new ModuleController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("~/Pages/Public/Login.aspx");

            if (!IsPostBack)
                LoadMyModules();
        }

        private void LoadMyModules()
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            var list = umController.GetUserModules(userId);

            var modules = list.Select(um => new
            {
                um.UserModuleID,
                moduleController.GetModuleById(um.ModuleID).Title,
                moduleController.GetModuleById(um.ModuleID).Description
            });

            rptMyModules.DataSource = modules;
            rptMyModules.DataBind();
        }
    }
}
