using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace MindScapeLMS.Models
{
        public class UserMoodLogModel
        {
            public int MoodLogID { get; set; }
            public int UserID { get; set; }
            public int MoodLevel { get; set; } // 1-10
            public int StressLevel { get; set; } // 1-10
            public string Notes { get; set; }
            public DateTime LoggedAt { get; set; }
        }
    }
