using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace MindScapeLMS.Models
{
        public class Module
        {
            public int ModuleID { get; set; }
            public string Title { get; set; }
            public string Description { get; set; }
            public string Category { get; set; }
            public string ContentText { get; set; }
            public string VideoURL { get; set; }
            public string AudioURL { get; set; }
            public string ThumbnailURL { get; set; }
            public int OrderIndex { get; set; }
            public int? EstimatedDuration { get; set; }
            public DateTime CreatedAt { get; set; }
            public bool IsActive { get; set; }

            public Module()
            {
                CreatedAt = DateTime.Now;
                IsActive = true;
                OrderIndex = 0;
            }
        }
    }