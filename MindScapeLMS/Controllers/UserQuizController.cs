using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using MindScapeLMS.Models;

namespace MindScapeLMS.Controllers
{
    public class UserQuizController
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        // ============================================================
        // USER QUIZ ATTEMPTS
        // ============================================================

        /// <summary>
        /// Get the most recent quiz attempt for a user (alias for compatibility)
        /// </summary>
        public UserQuiz GetUserQuiz(int userId, int quizId)
        {
            return GetLatestUserQuizAttempt(userId, quizId);
        }

        /// <summary>
        /// Get the most recent quiz attempt for a user
        /// </summary>
        public UserQuiz GetLatestUserQuizAttempt(int userId, int quizId)
        {
            UserQuiz uq = null;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT TOP 1 * FROM UserQuiz
                                     WHERE UserID=@UserID AND QuizID=@QuizID
                                     ORDER BY AttemptNumber DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                        uq = MapReaderToUserQuiz(reader);
                }
            }
            catch { }

            return uq;
        }

        /// <summary>
        /// Get all quiz attempts for a specific user and quiz
        /// </summary>
        public List<UserQuiz> GetAllUserQuizAttempts(int userId, int quizId)
        {
            List<UserQuiz> attempts = new List<UserQuiz>();

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT uq.*, q.Title AS QuizTitle
                                     FROM UserQuiz uq
                                     INNER JOIN Quiz q ON uq.QuizID = q.QuizID
                                     WHERE uq.UserID=@UserID AND uq.QuizID=@QuizID
                                     ORDER BY uq.AttemptNumber DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    while (reader.Read())
                    {
                        UserQuiz uq = MapReaderToUserQuiz(reader);
                        if (reader.GetOrdinal("QuizTitle") >= 0 && reader["QuizTitle"] != DBNull.Value)
                            uq.QuizTitle = reader["QuizTitle"].ToString();
                        attempts.Add(uq);
                    }
                }
            }
            catch { }

            return attempts;
        }

        /// <summary>
        /// Get all quiz attempts for a specific user across all quizzes (alias for compatibility)
        /// </summary>
        public List<UserQuiz> GetUserQuizzes(int userId)
        {
            return GetAllUserQuizzes(userId);
        }

        /// <summary>
        /// Get all quiz attempts for a specific user across all quizzes
        /// </summary>
        public List<UserQuiz> GetAllUserQuizzes(int userId)
        {
            List<UserQuiz> quizzes = new List<UserQuiz>();

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT uq.*, q.Title AS QuizTitle, q.ModuleID
                                     FROM UserQuiz uq
                                     INNER JOIN Quiz q ON uq.QuizID = q.QuizID
                                     WHERE uq.UserID=@UserID
                                     ORDER BY uq.AttemptedAt DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    while (reader.Read())
                    {
                        UserQuiz uq = MapReaderToUserQuiz(reader);
                        if (reader.GetOrdinal("QuizTitle") >= 0 && reader["QuizTitle"] != DBNull.Value)
                            uq.QuizTitle = reader["QuizTitle"].ToString();
                        quizzes.Add(uq);
                    }
                }
            }
            catch { }

            return quizzes;
        }

        /// <summary>
        /// Get a specific user quiz attempt by ID
        /// </summary>
        public UserQuiz GetUserQuizById(int userQuizId)
        {
            UserQuiz uq = null;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT uq.*, q.Title AS QuizTitle, q.PassingScore
                                     FROM UserQuiz uq
                                     INNER JOIN Quiz q ON uq.QuizID = q.QuizID
                                     WHERE uq.UserQuizID=@UserQuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserQuizID", userQuizId);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        uq = MapReaderToUserQuiz(reader);
                        if (reader.GetOrdinal("QuizTitle") >= 0 && reader["QuizTitle"] != DBNull.Value)
                            uq.QuizTitle = reader["QuizTitle"].ToString();
                        if (reader.GetOrdinal("PassingScore") >= 0 && reader["PassingScore"] != DBNull.Value)
                            uq.PassingScore = Convert.ToInt32(reader["PassingScore"]);
                    }
                }
            }
            catch { }

            return uq;
        }

        // ============================================================
        // SAVE/UPDATE QUIZ RESULTS
        // ============================================================

        /// <summary>
        /// Save a new quiz attempt
        /// </summary>
        public int SaveNewQuizAttempt(UserQuiz userQuiz)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    // Get the next attempt number
                    int nextAttemptNumber = GetNextAttemptNumber(userQuiz.UserID, userQuiz.QuizID);

                    string query = @"INSERT INTO UserQuiz
                                     (UserID, QuizID, Score, CorrectAnswers, TotalQuestions, 
                                      IsPassed, AttemptNumber, AttemptedAt, CompletedAt)
                                     VALUES 
                                     (@UserID, @QuizID, @Score, @CorrectAnswers, @TotalQuestions,
                                      @IsPassed, @AttemptNumber, @AttemptedAt, @CompletedAt);
                                     SELECT SCOPE_IDENTITY();";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userQuiz.UserID);
                    cmd.Parameters.AddWithValue("@QuizID", userQuiz.QuizID);
                    cmd.Parameters.AddWithValue("@Score", userQuiz.Score);
                    cmd.Parameters.AddWithValue("@CorrectAnswers", userQuiz.CorrectAnswers);
                    cmd.Parameters.AddWithValue("@TotalQuestions", userQuiz.TotalQuestions);
                    cmd.Parameters.AddWithValue("@IsPassed", userQuiz.IsPassed);
                    cmd.Parameters.AddWithValue("@AttemptNumber", nextAttemptNumber);
                    cmd.Parameters.AddWithValue("@AttemptedAt", userQuiz.AttemptedAt);
                    cmd.Parameters.AddWithValue("@CompletedAt",
                        userQuiz.CompletedAt.HasValue ? (object)userQuiz.CompletedAt.Value : DBNull.Value);

                    conn.Open();
                    object result = cmd.ExecuteScalar();

                    return result != null ? Convert.ToInt32(result) : 0;
                }
            }
            catch { return 0; }
        }

        /// <summary>
        /// Update an existing quiz attempt (for incomplete quizzes)
        /// </summary>
        public bool UpdateQuizAttempt(UserQuiz userQuiz)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"UPDATE UserQuiz SET
                                     Score=@Score,
                                     CorrectAnswers=@CorrectAnswers,
                                     TotalQuestions=@TotalQuestions,
                                     IsPassed=@IsPassed,
                                     CompletedAt=@CompletedAt
                                     WHERE UserQuizID=@UserQuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserQuizID", userQuiz.UserQuizID);
                    cmd.Parameters.AddWithValue("@Score", userQuiz.Score);
                    cmd.Parameters.AddWithValue("@CorrectAnswers", userQuiz.CorrectAnswers);
                    cmd.Parameters.AddWithValue("@TotalQuestions", userQuiz.TotalQuestions);
                    cmd.Parameters.AddWithValue("@IsPassed", userQuiz.IsPassed);
                    cmd.Parameters.AddWithValue("@CompletedAt",
                        userQuiz.CompletedAt.HasValue ? (object)userQuiz.CompletedAt.Value : DBNull.Value);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
            catch { return false; }
        }

        // ============================================================
        // STATISTICS & ANALYTICS
        // ============================================================

        /// <summary>
        /// Get quiz statistics for a specific user
        /// </summary>
        public UserQuizStatistics GetUserQuizStatistics(int userId, int? quizId = null)
        {
            UserQuizStatistics stats = new UserQuizStatistics();

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT 
                                     COUNT(*) AS TotalAttempts,
                                     SUM(CASE WHEN IsPassed = 1 THEN 1 ELSE 0 END) AS PassedCount,
                                     AVG(CAST(Score AS FLOAT)) AS AverageScore,
                                     MAX(Score) AS HighestScore,
                                     MIN(Score) AS LowestScore
                                     FROM UserQuiz
                                     WHERE UserID=@UserID";

                    if (quizId.HasValue)
                        query += " AND QuizID=@QuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    if (quizId.HasValue)
                        cmd.Parameters.AddWithValue("@QuizID", quizId.Value);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        stats.TotalAttempts = reader["TotalAttempts"] != DBNull.Value
                            ? Convert.ToInt32(reader["TotalAttempts"]) : 0;
                        stats.PassedCount = reader["PassedCount"] != DBNull.Value
                            ? Convert.ToInt32(reader["PassedCount"]) : 0;
                        stats.AverageScore = reader["AverageScore"] != DBNull.Value
                            ? Convert.ToDouble(reader["AverageScore"]) : 0;
                        stats.HighestScore = reader["HighestScore"] != DBNull.Value
                            ? Convert.ToInt32(reader["HighestScore"]) : 0;
                        stats.LowestScore = reader["LowestScore"] != DBNull.Value
                            ? Convert.ToInt32(reader["LowestScore"]) : 0;
                    }
                }
            }
            catch { }

            return stats;
        }

        /// <summary>
        /// Check if user has passed a specific quiz
        /// </summary>
        public bool HasUserPassedQuiz(int userId, int quizId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT COUNT(*) FROM UserQuiz
                                     WHERE UserID=@UserID AND QuizID=@QuizID AND IsPassed=1";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    int count = (int)cmd.ExecuteScalar();

                    return count > 0;
                }
            }
            catch { return false; }
        }

        /// <summary>
        /// Get user's best score for a quiz
        /// </summary>
        public int GetUserBestScore(int userId, int quizId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT MAX(Score) FROM UserQuiz
                                     WHERE UserID=@UserID AND QuizID=@QuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    object result = cmd.ExecuteScalar();

                    return result != DBNull.Value ? Convert.ToInt32(result) : 0;
                }
            }
            catch { return 0; }
        }

        /// <summary>
        /// Get total number of attempts for a quiz by user
        /// </summary>
        public int GetUserQuizAttemptCount(int userId, int quizId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT COUNT(*) FROM UserQuiz
                                     WHERE UserID=@UserID AND QuizID=@QuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    return (int)cmd.ExecuteScalar();
                }
            }
            catch { return 0; }
        }

        // ============================================================
        // ADMIN/REPORTING METHODS
        // ============================================================

        /// <summary>
        /// Get all user quiz results (for admin reports)
        /// </summary>
        public List<UserQuiz> GetAllUserQuizResults(int? userId = null, int? quizId = null)
        {
            List<UserQuiz> results = new List<UserQuiz>();

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    // FIXED QUERY: Using FullName instead of FirstName/LastName
                    string query = @"SELECT uq.*, u.FullName AS UserName, u.Email, 
                         q.Title AS QuizTitle, m.Title AS ModuleTitle, q.PassingScore
                         FROM UserQuiz uq
                         LEFT JOIN [User] u ON uq.UserID = u.UserID
                         LEFT JOIN Quiz q ON uq.QuizID = q.QuizID
                         LEFT JOIN Module m ON q.ModuleID = m.ModuleID
                         WHERE 1=1";

                    if (userId.HasValue)
                        query += " AND uq.UserID=@UserID";

                    if (quizId.HasValue)
                        query += " AND uq.QuizID=@QuizID";

                    query += " ORDER BY uq.AttemptedAt DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);

                    if (userId.HasValue)
                        cmd.Parameters.AddWithValue("@UserID", userId.Value);

                    if (quizId.HasValue)
                        cmd.Parameters.AddWithValue("@QuizID", quizId.Value);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    while (reader.Read())
                    {
                        UserQuiz uq = MapReaderToUserQuiz(reader);

                        // FIXED: Use FullName directly
                        if (reader.GetOrdinal("UserName") >= 0 && reader["UserName"] != DBNull.Value)
                            uq.UserName = reader["UserName"].ToString();

                        if (reader.GetOrdinal("Email") >= 0 && reader["Email"] != DBNull.Value)
                            uq.UserEmail = reader["Email"].ToString();

                        if (reader.GetOrdinal("QuizTitle") >= 0 && reader["QuizTitle"] != DBNull.Value)
                            uq.QuizTitle = reader["QuizTitle"].ToString();

                        if (reader.GetOrdinal("ModuleTitle") >= 0 && reader["ModuleTitle"] != DBNull.Value)
                            uq.ModuleTitle = reader["ModuleTitle"].ToString();

                        if (reader.GetOrdinal("PassingScore") >= 0 && reader["PassingScore"] != DBNull.Value)
                            uq.PassingScore = Convert.ToInt32(reader["PassingScore"]);

                        results.Add(uq);
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the error instead of hiding it
                System.Diagnostics.Debug.WriteLine($"Error in GetAllUserQuizResults: {ex.Message}");
                // Optionally rethrow or handle as needed
            }

            return results;
        }
        /// <summary>
        /// Get quiz performance summary (for a specific quiz)
        /// </summary>
        public QuizPerformanceSummary GetQuizPerformanceSummary(int quizId)
        {
            QuizPerformanceSummary summary = new QuizPerformanceSummary();

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT 
                                     COUNT(DISTINCT UserID) AS TotalUsers,
                                     COUNT(*) AS TotalAttempts,
                                     SUM(CASE WHEN IsPassed = 1 THEN 1 ELSE 0 END) AS PassedAttempts,
                                     AVG(CAST(Score AS FLOAT)) AS AverageScore,
                                     MAX(Score) AS HighestScore,
                                     MIN(Score) AS LowestScore
                                     FROM UserQuiz
                                     WHERE QuizID=@QuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        summary.TotalUsers = Convert.ToInt32(reader["TotalUsers"]);
                        summary.TotalAttempts = Convert.ToInt32(reader["TotalAttempts"]);
                        summary.PassedAttempts = Convert.ToInt32(reader["PassedAttempts"]);
                        summary.AverageScore = reader["AverageScore"] != DBNull.Value
                            ? Convert.ToDouble(reader["AverageScore"]) : 0;
                        summary.HighestScore = reader["HighestScore"] != DBNull.Value
                            ? Convert.ToInt32(reader["HighestScore"]) : 0;
                        summary.LowestScore = reader["LowestScore"] != DBNull.Value
                            ? Convert.ToInt32(reader["LowestScore"]) : 0;
                        summary.PassRate = summary.TotalAttempts > 0
                            ? (summary.PassedAttempts * 100.0 / summary.TotalAttempts) : 0;
                    }
                }
            }
            catch { }

            return summary;
        }

        /// <summary>
        /// Delete a specific user quiz attempt
        /// </summary>
        public bool DeleteUserQuizAttempt(int userQuizId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "DELETE FROM UserQuiz WHERE UserQuizID=@UserQuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserQuizID", userQuizId);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
            catch { return false; }
        }

        // ============================================================
        // HELPER METHODS
        // ============================================================

        private int GetNextAttemptNumber(int userId, int quizId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT ISNULL(MAX(AttemptNumber), 0) + 1 
                                     FROM UserQuiz
                                     WHERE UserID=@UserID AND QuizID=@QuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    return (int)cmd.ExecuteScalar();
                }
            }
            catch { return 1; }
        }
        public UserQuiz GetUserQuizDetailsById(int userQuizId)
        {
            UserQuiz uq = null;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"
            SELECT uq.*, 
                   u.FullName AS UserName,
                   u.Email,
                   q.Title AS QuizTitle,
                   q.PassingScore,
                   m.Title AS ModuleTitle
            FROM UserQuiz uq
            INNER JOIN [User] u ON uq.UserID = u.UserID
            INNER JOIN Quiz q ON uq.QuizID = q.QuizID
            INNER JOIN Module m ON q.ModuleID = m.ModuleID
            WHERE uq.UserQuizID = @UserQuizID";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserQuizID", userQuizId);

                conn.Open();
                SqlDataReader r = cmd.ExecuteReader();

                if (r.Read())
                {
                    uq = MapReaderToUserQuiz(r);
                    uq.UserName = r["UserName"].ToString();
                    uq.UserEmail = r["Email"].ToString();
                    uq.QuizTitle = r["QuizTitle"].ToString();
                    uq.ModuleTitle = r["ModuleTitle"].ToString();
                    uq.PassingScore = Convert.ToInt32(r["PassingScore"]);
                }
            }

            return uq;
        }

        private UserQuiz MapReaderToUserQuiz(SqlDataReader reader)
        {
            return new UserQuiz
            {
                UserQuizID = Convert.ToInt32(reader["UserQuizID"]),
                UserID = Convert.ToInt32(reader["UserID"]),
                QuizID = Convert.ToInt32(reader["QuizID"]),
                Score = Convert.ToInt32(reader["Score"]),
                CorrectAnswers = Convert.ToInt32(reader["CorrectAnswers"]),
                TotalQuestions = Convert.ToInt32(reader["TotalQuestions"]),
                IsPassed = Convert.ToBoolean(reader["IsPassed"]),
                AttemptNumber = Convert.ToInt32(reader["AttemptNumber"]),
                AttemptedAt = Convert.ToDateTime(reader["AttemptedAt"]),
                CompletedAt = reader["CompletedAt"] != DBNull.Value
                    ? Convert.ToDateTime(reader["CompletedAt"])
                    : (DateTime?)null
            };
        }
    }

}
