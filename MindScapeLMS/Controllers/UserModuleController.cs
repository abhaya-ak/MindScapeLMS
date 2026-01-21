using global::MindScapeLMS.Models;
using MindScapeLMS.Models;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;


namespace MindScapeLMS.Controllers
{

        public class UserModuleController
        {
            private string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

            // ENROLL USER INTO MODULE
            public bool EnrollModule(int userId, int moduleId)
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connStr))
                    {
                        string query = @"
                        INSERT INTO UserModule (UserID, ModuleID, CompletionPercentage, IsCompleted)
                        VALUES (@UserID, @ModuleID, 0, 0)";

                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        cmd.Parameters.AddWithValue("@ModuleID", moduleId);

                        conn.Open();
                        return cmd.ExecuteNonQuery() > 0;
                    }
                }
                catch
                {
                    return false;
                }
            }

            // GET USER’S MODULES
            public List<UserModule> GetUserModules(int userId)
            {
                List<UserModule> list = new List<UserModule>();

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT * FROM UserModule WHERE UserID=@UserID";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    conn.Open();
                    SqlDataReader r = cmd.ExecuteReader();

                    while (r.Read())
                    {
                        list.Add(new UserModule
                        {
                            UserModuleID = (int)r["UserModuleID"],
                            UserID = (int)r["UserID"],
                            ModuleID = (int)r["ModuleID"],
                            CompletionPercentage = (int)r["CompletionPercentage"],
                            IsCompleted = (bool)r["IsCompleted"],
                            StartedAt = (DateTime)r["StartedAt"],
                            LastAccessedAt = (DateTime)r["LastAccessedAt"],
                            CompletedAt = r["CompletedAt"] != DBNull.Value ? (DateTime?)r["CompletedAt"] : null
                        });
                    }
                }
                return list;
            }
        }
    }
