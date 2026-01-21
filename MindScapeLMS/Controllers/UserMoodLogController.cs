using MindScapeLMS.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;

namespace MindScapeLMS.Controllers
{
    public class UserMoodLogController
    {
        private string connString = System.Configuration.ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        public bool AddMoodLog(UserMoodLogModel log)
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string sql = @"INSERT INTO UserMoodLog (UserID, MoodLevel, StressLevel, Notes, LoggedAt)
                               VALUES (@UserID, @MoodLevel, @StressLevel, @Notes, @LoggedAt)";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@UserID", log.UserID);
                cmd.Parameters.AddWithValue("@MoodLevel", log.MoodLevel);
                cmd.Parameters.AddWithValue("@StressLevel", log.StressLevel);
                cmd.Parameters.AddWithValue("@Notes", log.Notes ?? "");
                cmd.Parameters.AddWithValue("@LoggedAt", log.LoggedAt);

                conn.Open();
                int rows = cmd.ExecuteNonQuery();
                return rows > 0;
            }
        }

        public List<UserMoodLogModel> GetRecentMoodLogs(int userId, int count = 5)
        {
            List<UserMoodLogModel> logs = new List<UserMoodLogModel>();

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string sql = @"SELECT TOP(@Count) MoodLogID, UserID, MoodLevel, StressLevel, Notes, LoggedAt
                               FROM UserMoodLog
                               WHERE UserID = @UserID
                               ORDER BY LoggedAt DESC";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@UserID", userId);
                cmd.Parameters.AddWithValue("@Count", count);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    logs.Add(new UserMoodLogModel
                    {
                        MoodLogID = (int)reader["MoodLogID"],
                        UserID = (int)reader["UserID"],
                        MoodLevel = (int)reader["MoodLevel"],
                        StressLevel = (int)reader["StressLevel"],
                        Notes = reader["Notes"].ToString(),
                        LoggedAt = (DateTime)reader["LoggedAt"]
                    });
                }
            }

            return logs;
        }

        public bool DeleteMoodLog(int moodLogId, int userId)
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string sql = @"DELETE FROM UserMoodLog 
                       WHERE MoodLogID = @MoodLogID AND UserID = @UserID";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@MoodLogID", moodLogId);
                cmd.Parameters.AddWithValue("@UserID", userId);

                conn.Open();
                int rows = cmd.ExecuteNonQuery();
                return rows > 0;
            }
        }

        public List<UserMoodLogModel> GetAllMoodLogs(int userId, string sortOrder = "DESC")
        {
            List<UserMoodLogModel> logs = new List<UserMoodLogModel>();

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string sql = $@"SELECT MoodLogID, UserID, MoodLevel, StressLevel, Notes, LoggedAt
                                FROM UserMoodLog
                                WHERE UserID = @UserID
                                ORDER BY LoggedAt {sortOrder}";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    logs.Add(new UserMoodLogModel
                    {
                        MoodLogID = (int)reader["MoodLogID"],
                        UserID = (int)reader["UserID"],
                        MoodLevel = (int)reader["MoodLevel"],
                        StressLevel = (int)reader["StressLevel"],
                        Notes = reader["Notes"].ToString(),
                        LoggedAt = (DateTime)reader["LoggedAt"]
                    });
                }
            }

            return logs;
        }
    }
}
