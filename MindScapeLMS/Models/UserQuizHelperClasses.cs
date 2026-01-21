using System;

namespace MindScapeLMS.Models
{
    /// <summary>
    /// Statistics for a user's quiz performance
    /// </summary>
    public class UserQuizStatistics
    {
        public int TotalAttempts { get; set; }
        public int PassedCount { get; set; }
        public double AverageScore { get; set; }
        public int HighestScore { get; set; }
        public int LowestScore { get; set; }
        public double PassRate => TotalAttempts > 0 ? (PassedCount * 100.0 / TotalAttempts) : 0;
    }

    /// <summary>
    /// Summary of quiz performance across all users
    /// </summary>
    public class QuizPerformanceSummary
    {
        public int TotalUsers { get; set; }
        public int TotalAttempts { get; set; }
        public int PassedAttempts { get; set; }
        public double AverageScore { get; set; }
        public int HighestScore { get; set; }
        public int LowestScore { get; set; }
        public double PassRate { get; set; }
    }
}