using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using MindScapeLMS.Controllers;
using MindScapeLMS.Models;

namespace MindScapeLMS.Pages.Public
{
    public partial class ExploreVisitorModules : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadModules();
            }
        }

        private void LoadModules()
        {
            try
            {
                ModuleController moduleController = new ModuleController();

                // Get active modules for public view
                List<Module> modules = moduleController.GetModules(includeInactive: false);

                if (modules != null && modules.Count > 0)
                {
                    rptModules.DataSource = modules;
                    rptModules.DataBind();
                    pnlNoModules.Visible = false;
                }
                else
                {
                    rptModules.Visible = false;
                    pnlNoModules.Visible = true;
                }
            }
            catch (Exception ex)
            {
                // Log error (in real application)
                // For now, show no modules message
                rptModules.Visible = false;
                pnlNoModules.Visible = true;
            }
        }

        protected void rptModules_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                Module module = (Module)e.Item.DataItem;

                // Set thumbnail image
                Image imgThumbnail = (Image)e.Item.FindControl("imgThumbnail");
                Literal ltFallbackIcon = (Literal)e.Item.FindControl("ltFallbackIcon");

                if (!string.IsNullOrEmpty(module.ThumbnailURL))
                {
                    imgThumbnail.ImageUrl = module.ThumbnailURL;
                    imgThumbnail.Visible = true;
                    ltFallbackIcon.Visible = false;
                }
                else
                {
                    imgThumbnail.Visible = false;
                    ltFallbackIcon.Visible = true;
                    ltFallbackIcon.Text = GetCategoryIcon(module.Category);
                }

                // Set category
                Literal ltCategory = (Literal)e.Item.FindControl("ltCategory");
                ltCategory.Text = module.Category ?? "General";

                // Set title
                Literal ltTitle = (Literal)e.Item.FindControl("ltTitle");
                ltTitle.Text = module.Title;

                // Set description (truncate if too long)
                Literal ltDescription = (Literal)e.Item.FindControl("ltDescription");
                string description = module.Description ?? "Learn valuable emotional intelligence skills.";
                if (description.Length > 120)
                    description = description.Substring(0, 117) + "...";
                ltDescription.Text = description;

                // Set duration
                Literal ltDuration = (Literal)e.Item.FindControl("ltDuration");
                ltDuration.Text = module.EstimatedDuration.HasValue ?
                    $"{module.EstimatedDuration.Value} min" : "Self-paced";

                // Set difficulty based on order index
                Literal ltDifficulty = (Literal)e.Item.FindControl("ltDifficulty");
                ltDifficulty.Text = GetDifficultyLevel(module.OrderIndex);

                // Set enroll link
                HyperLink hlEnroll = (HyperLink)e.Item.FindControl("hlEnroll");
                hlEnroll.NavigateUrl = "/Pages/Public/Login.aspx?returnUrl=" +
                    Server.UrlEncode(Request.Url.PathAndQuery);
                hlEnroll.Text = "Enroll Now";
            }
        }

        private string GetCategoryIcon(string category)
        {
            if (string.IsNullOrEmpty(category))
                return "🧠";

            switch (category.ToLower())
            {
                case "self-awareness":
                    return "🧠";
                case "empathy":
                    return "🤝";
                case "stress management":
                    return "⚡";
                case "communication":
                    return "💬";
                case "mindfulness":
                    return "💭";
                case "relationships":
                    return "❤️";
                default:
                    return "📚";
            }
        }

        private string GetDifficultyLevel(int orderIndex)
        {
            if (orderIndex <= 3)
                return "Beginner";
            else if (orderIndex <= 7)
                return "Intermediate";
            else
                return "Advanced";
        }
    }
}