using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace MindScapeLMS.Models
{
   
        public class UserModule
        {
            public int UserModuleID { get; set; }
            public int UserID { get; set; }
            public int ModuleID { get; set; }
            public int CompletionPercentage { get; set; }
            public bool IsCompleted { get; set; }
            public DateTime StartedAt { get; set; }
            public DateTime? CompletedAt { get; set; }
            public DateTime LastAccessedAt { get; set; }
            public int TimeSpentMinutes { get; set; }
        }
    }

