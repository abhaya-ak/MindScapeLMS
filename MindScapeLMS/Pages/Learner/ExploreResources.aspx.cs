using MindScapeLMS.Controllers;
using MindScapeLMS.Models;
using System;
using System.Linq;
using System.Web.UI;

namespace MindScapeLMS.Pages.Learner
{
    public partial class ExploreResources : System.Web.UI.Page
    {
        ResourceController resourceController = new ResourceController();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadResources();
            }
        }

        private void LoadResources()
        {
            var resources = resourceController.GetResources()
                                             .Where(r => r.IsActive)
                                             .OrderByDescending(r => r.CreatedAt)
                                             .ToList();

            rptResources.DataSource = resources;
            rptResources.DataBind();
        }
    }
}
