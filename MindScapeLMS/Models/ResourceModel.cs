using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace MindScapeLMS.Models
{
        public class ResourceModel
        {
            public int ResourceID { get; set; }
            public string Title { get; set; }
            public string Description { get; set; }
            public string Type { get; set; } // Audio, Video, Document, Exercise, Article
            public string URL { get; set; } // File path
            public string ThumbnailURL { get; set; }
            public string Category { get; set; } // Mindfulness, Stress Relief, Meditation, General
            public int? Duration { get; set; } // in minutes
            public string FileSize { get; set; } // e.g., "2.5 MB"
            public int UploadedBy { get; set; }
            public DateTime CreatedAt { get; set; }
            public bool IsActive { get; set; }
            public int DownloadCount { get; set; }
        }
    }
