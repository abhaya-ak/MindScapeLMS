using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using MindScapeLMS.Models;

namespace MindScapeLMS.Controllers
{
    public class QuizController
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        // ============================================================
        // QUIZ ATTEMPT LOGIC (From first file)
        // ============================================================

        // Get quiz (simple version used during quiz attempt)
        public Quiz GetQuiz(int quizId)
        {
            Quiz quiz = null;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                string sql = @"SELECT QuizID, ModuleID, Title, Description, PassingScore, TotalQuestions 
                               FROM Quiz WHERE QuizID=@QuizID";

                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@QuizID", quizId);
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        quiz = new Quiz
                        {
                            QuizID = dr.GetInt32(0),
                            ModuleID = dr.GetInt32(1),
                            Title = dr.GetString(2),
                            Description = dr["Description"].ToString(),
                            PassingScore = dr.GetInt32(4),
                            TotalQuestions = dr.GetInt32(5)
                        };
                    }
                }
            }

            return quiz;
        }

        // Get questions in sorted order (alias for compatibility)
        public List<QuizQuestion> GetQuestions(int quizId)
        {
            return GetQuestionsByQuizId(quizId);
        }

        // Get questions in sorted order (alias for compatibility)
        public List<QuizQuestion> GetQuizQuestions(int quizId)
        {
            return GetQuestionsByQuizId(quizId);
        }

        // ============================================================
        // QUIZ CRUD (From second file)
        // ============================================================

        public bool InsertQuiz(Quiz quiz)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"INSERT INTO Quiz (ModuleID, Title, Description, PassingScore, TotalQuestions, CreatedAt, IsActive)
                                     VALUES (@ModuleID, @Title, @Description, @PassingScore, @TotalQuestions, @CreatedAt, @IsActive);
                                     SELECT SCOPE_IDENTITY();";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@ModuleID", quiz.ModuleID);
                    cmd.Parameters.AddWithValue("@Title", quiz.Title);
                    cmd.Parameters.AddWithValue("@Description", (object)quiz.Description ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@PassingScore", quiz.PassingScore);
                    cmd.Parameters.AddWithValue("@TotalQuestions", quiz.TotalQuestions);
                    cmd.Parameters.AddWithValue("@CreatedAt", quiz.CreatedAt);
                    cmd.Parameters.AddWithValue("@IsActive", quiz.IsActive);

                    conn.Open();
                    object result = cmd.ExecuteScalar();
                    return result != null;
                }
            }
            catch { return false; }
        }

        public List<Quiz> GetAllQuizzes(bool includeInactive = false, int? moduleId = null)
        {
            List<Quiz> quizzes = new List<Quiz>();

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT q.*, m.Title AS ModuleTitle 
                                     FROM Quiz q 
                                     INNER JOIN Module m ON q.ModuleID = m.ModuleID
                                     WHERE 1=1";

                    if (!includeInactive)
                        query += " AND q.IsActive = 1";

                    if (moduleId.HasValue)
                        query += " AND q.ModuleID = @ModuleID";

                    query += " ORDER BY q.CreatedAt DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);

                    if (moduleId.HasValue)
                        cmd.Parameters.AddWithValue("@ModuleID", moduleId.Value);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    while (reader.Read())
                        quizzes.Add(MapReaderToQuiz(reader));
                }
            }
            catch { }

            return quizzes;
        }

        public Quiz GetQuizById(int quizId, bool allowInactive = true)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT q.*, m.Title AS ModuleTitle 
                                     FROM Quiz q 
                                     INNER JOIN Module m ON q.ModuleID = m.ModuleID
                                     WHERE q.QuizID = @QuizID";

                    if (!allowInactive)
                        query += " AND q.IsActive = 1";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                        return MapReaderToQuiz(reader);

                    return null;
                }
            }
            catch { return null; }
        }

        public bool UpdateQuiz(Quiz quiz)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"UPDATE Quiz SET 
                                     ModuleID=@ModuleID, Title=@Title, Description=@Description,
                                     PassingScore=@PassingScore, TotalQuestions=@TotalQuestions,
                                     IsActive=@IsActive
                                     WHERE QuizID=@QuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@QuizID", quiz.QuizID);
                    cmd.Parameters.AddWithValue("@ModuleID", quiz.ModuleID);
                    cmd.Parameters.AddWithValue("@Title", quiz.Title);
                    cmd.Parameters.AddWithValue("@Description", (object)quiz.Description ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@PassingScore", quiz.PassingScore);
                    cmd.Parameters.AddWithValue("@TotalQuestions", quiz.TotalQuestions);
                    cmd.Parameters.AddWithValue("@IsActive", quiz.IsActive);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
            catch { return false; }
        }

        public bool DeleteQuiz(int quizId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "UPDATE Quiz SET IsActive=0 WHERE QuizID=@QuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
            catch { return false; }
        }

        public bool HardDeleteQuiz(int quizId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "DELETE FROM Quiz WHERE QuizID=@QuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
            catch { return false; }
        }

        public bool RestoreQuiz(int quizId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "UPDATE Quiz SET IsActive=1 WHERE QuizID=@QuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
            catch { return false; }
        }

        public bool UpdateQuizQuestionCount(int quizId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"UPDATE Quiz 
                                     SET TotalQuestions = (SELECT COUNT(*) FROM QuizQuestion WHERE QuizID=@QuizID)
                                     WHERE QuizID=@QuizID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
            catch { return false; }
        }

        // ============================================================
        // QUIZ QUESTION CRUD
        // ============================================================

        public bool InsertQuizQuestion(QuizQuestion q)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"INSERT INTO QuizQuestion
                                     (QuizID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectOption, Explanation, OrderIndex)
                                     VALUES (@QuizID, @Text, @A, @B, @C, @D, @Correct, @Explanation, @OrderIndex)";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@QuizID", q.QuizID);
                    cmd.Parameters.AddWithValue("@Text", q.QuestionText);
                    cmd.Parameters.AddWithValue("@A", q.OptionA);
                    cmd.Parameters.AddWithValue("@B", q.OptionB);
                    cmd.Parameters.AddWithValue("@C", q.OptionC);
                    cmd.Parameters.AddWithValue("@D", q.OptionD);
                    cmd.Parameters.AddWithValue("@Correct", q.CorrectOption);
                    cmd.Parameters.AddWithValue("@Explanation", (object)q.Explanation ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@OrderIndex", q.OrderIndex);

                    conn.Open();
                    int result = cmd.ExecuteNonQuery();

                    if (result > 0)
                        UpdateQuizQuestionCount(q.QuizID);

                    return result > 0;
                }
            }
            catch { return false; }
        }

        public List<QuizQuestion> GetQuestionsByQuizId(int quizId)
        {
            List<QuizQuestion> list = new List<QuizQuestion>();

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT * FROM QuizQuestion WHERE QuizID=@QuizID ORDER BY OrderIndex";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    while (reader.Read())
                        list.Add(MapReaderToQuizQuestion(reader));
                }
            }
            catch { }

            return list;
        }

        public QuizQuestion GetQuestionById(int questionId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT * FROM QuizQuestion WHERE QuestionID=@QID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@QID", questionId);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                        return MapReaderToQuizQuestion(reader);

                    return null;
                }
            }
            catch { return null; }
        }

        public bool UpdateQuizQuestion(QuizQuestion q)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"UPDATE QuizQuestion SET 
                                     QuestionText=@Text, OptionA=@A, OptionB=@B, OptionC=@C, OptionD=@D,
                                     CorrectOption=@Correct, Explanation=@Explanation, OrderIndex=@OrderIndex
                                     WHERE QuestionID=@QID";

                    SqlCommand cmd = new SqlCommand(query, conn);

                    cmd.Parameters.AddWithValue("@QID", q.QuestionID);
                    cmd.Parameters.AddWithValue("@Text", q.QuestionText);
                    cmd.Parameters.AddWithValue("@A", q.OptionA);
                    cmd.Parameters.AddWithValue("@B", q.OptionB);
                    cmd.Parameters.AddWithValue("@C", q.OptionC);
                    cmd.Parameters.AddWithValue("@D", q.OptionD);
                    cmd.Parameters.AddWithValue("@Correct", q.CorrectOption);
                    cmd.Parameters.AddWithValue("@Explanation", (object)q.Explanation ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@OrderIndex", q.OrderIndex);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
            catch { return false; }
        }

        public bool DeleteQuizQuestion(int questionId, int quizId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "DELETE FROM QuizQuestion WHERE QuestionID=@QID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@QID", questionId);

                    conn.Open();
                    int result = cmd.ExecuteNonQuery();

                    if (result > 0)
                        UpdateQuizQuestionCount(quizId);

                    return result > 0;
                }
            }
            catch { return false; }
        }

        // ============================================================
        // HELPERS
        // ============================================================

        private Quiz MapReaderToQuiz(SqlDataReader reader)
        {
            return new Quiz
            {
                QuizID = Convert.ToInt32(reader["QuizID"]),
                ModuleID = Convert.ToInt32(reader["ModuleID"]),
                Title = reader["Title"].ToString(),
                Description = reader["Description"] != DBNull.Value ? reader["Description"].ToString() : null,
                PassingScore = Convert.ToInt32(reader["PassingScore"]),
                TotalQuestions = Convert.ToInt32(reader["TotalQuestions"]),
                CreatedAt = Convert.ToDateTime(reader["CreatedAt"]),
                IsActive = Convert.ToBoolean(reader["IsActive"]),
                ModuleTitle = reader["ModuleTitle"].ToString()
            };
        }

        private QuizQuestion MapReaderToQuizQuestion(SqlDataReader reader)
        {
            return new QuizQuestion
            {
                QuestionID = Convert.ToInt32(reader["QuestionID"]),
                QuizID = Convert.ToInt32(reader["QuizID"]),
                QuestionText = reader["QuestionText"].ToString(),
                OptionA = reader["OptionA"].ToString(),
                OptionB = reader["OptionB"].ToString(),
                OptionC = reader["OptionC"].ToString(),
                OptionD = reader["OptionD"].ToString(),
                CorrectOption = reader["CorrectOption"].ToString(),
                Explanation = reader["Explanation"] != DBNull.Value ? reader["Explanation"].ToString() : null,
                OrderIndex = Convert.ToInt32(reader["OrderIndex"])
            };
        }

        // Dropdown modules
        public DataTable GetModulesForDropdown()
        {
            DataTable dt = new DataTable();

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT ModuleID, Title FROM Module WHERE IsActive=1 ORDER BY Title";

                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    da.Fill(dt);
                }
            }
            catch { }

            return dt;
        }
    }
}