using System;

namespace MindScapeLMS.Models
{
    public class UserQuiz
    {
        // ============================================================
        // DATABASE FIELDS (from UserQuiz table)
        // ============================================================
        public int UserQuizID { get; set; }
        public int UserID { get; set; }
        public int QuizID { get; set; }
        public int Score { get; set; }
        public int CorrectAnswers { get; set; }
        public int TotalQuestions { get; set; }
        public bool IsPassed { get; set; }
        public int AttemptNumber { get; set; }
        public DateTime AttemptedAt { get; set; }
        public DateTime? CompletedAt { get; set; }

        // ============================================================
        // ADDITIONAL PROPERTIES (for joins and display purposes)
        // ============================================================

        /// <summary>
        /// Quiz title (from Quiz table join)
        /// </summary>
        public string QuizTitle { get; set; }

        /// <summary>
        /// Module title (from Module table join)
        /// </summary>
        public string ModuleTitle { get; set; }

        /// <summary>
        /// User's full name (from User table join)
        /// </summary>
        public string UserName { get; set; }

        /// <summary>
        /// User's email (from User table join)
        /// </summary>
        public string UserEmail { get; set; }

        /// <summary>
        /// Quiz passing score (from Quiz table join)
        /// </summary>
        public int PassingScore { get; set; }

        // ============================================================
        // COMPUTED PROPERTIES
        // ============================================================

        /// <summary>
        /// Percentage of correct answers (computed)
        /// </summary>
        public double CorrectPercentage => TotalQuestions > 0
            ? (CorrectAnswers * 100.0 / TotalQuestions)
            : 0;

        /// <summary>
        /// Number of incorrect answers (computed)
        /// </summary>
        public int IncorrectAnswers => TotalQuestions - CorrectAnswers;

        /// <summary>
        /// Pass/Fail status text (computed)
        /// </summary>
        public string PassStatus => IsPassed ? "Passed" : "Failed";

        /// <summary>
        /// Time spent on quiz (if both dates available)
        /// </summary>
        public TimeSpan? TimeSpent => CompletedAt.HasValue
            ? CompletedAt.Value - AttemptedAt
            : (TimeSpan?)null;

        /// <summary>
        /// Formatted time spent string
        /// </summary>
        public string TimeSpentFormatted
        {
            get
            {
                if (!TimeSpent.HasValue) return "N/A";

                var ts = TimeSpent.Value;
                if (ts.TotalHours >= 1)
                    return $"{(int)ts.TotalHours}h {ts.Minutes}m";
                else if (ts.TotalMinutes >= 1)
                    return $"{(int)ts.TotalMinutes}m {ts.Seconds}s";
                else
                    return $"{ts.Seconds}s";
            }
        }
    }
}