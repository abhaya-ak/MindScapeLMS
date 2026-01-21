using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace MindScapeLMS.Models
{

        public class Quiz
        {
            public int QuizID { get; set; }
            public int ModuleID { get; set; }
            public string Title { get; set; }
            public string Description { get; set; }
            public int PassingScore { get; set; }
            public int TotalQuestions { get; set; }
            public DateTime CreatedAt { get; set; }
            public bool IsActive { get; set; }

            // Additional properties for display (not in database)
            public string ModuleTitle { get; set; }
            public List<QuizQuestion> Questions { get; set; }

            public Quiz()
            {
                CreatedAt = DateTime.Now;
                IsActive = true;
                PassingScore = 60;
                TotalQuestions = 0;
                Questions = new List<QuizQuestion>();
            }
        }
    }