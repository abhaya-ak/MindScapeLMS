using MindScapeLMS.Controllers;
using System;

namespace MindScapeLMS.Pages.Learner
{
    public partial class ViewModule : System.Web.UI.Page
    {
        UserModuleController umController = new UserModuleController();
        ModuleController moduleController = new ModuleController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("~/Pages/Public/Login.aspx");

            if (!IsPostBack)
            {
                string qs = Request.QueryString["umid"];
                if (!string.IsNullOrEmpty(qs))
                {
                    int umid = Convert.ToInt32(qs);
                    LoadModule(umid);
                }
            }
        }

        private void LoadModule(int umid)
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            // Get user modules
            var modules = umController.GetUserModules(userId);

            var um = modules.Find(x => x.UserModuleID == umid);

            if (um == null)
            {
                Response.Redirect("~/Pages/Learner/MyModule.aspx");
                return;
            }

            var module = moduleController.GetModuleById(um.ModuleID);

            // Set text
            lblTitle.Text = module.Title;
            lblDescription.Text = module.Description;

            // Load content (video / audio)
            string url = module.VideoURL ?? module.AudioURL ?? "";
            moduleFrame.Attributes["src"] = url;
        }
    }
}
