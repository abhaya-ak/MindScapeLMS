using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection;
using System.Web;
using MindScapeLMS.Models;



namespace MindScapeLMS.Controllers
{
    public class ModuleController
    {

            private string connectionString = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

            #region CRUD & Filters

            // Insert module
            public bool AddModule(string title, string description, string category, string contentText,
                                  string videoURL, string audioURL, string thumbnailURL, int orderIndex, int? estimatedDuration)
            {
                if (string.IsNullOrWhiteSpace(title) || string.IsNullOrWhiteSpace(category))
                    return false;

                Models.Module module = new Models.Module
                {
                    Title = title,
                    Description = description,
                    Category = category,
                    ContentText = contentText,
                    VideoURL = videoURL,
                    AudioURL = audioURL,
                    ThumbnailURL = thumbnailURL,
                    OrderIndex = orderIndex,
                    EstimatedDuration = estimatedDuration,
                    CreatedAt = DateTime.Now,
                    IsActive = true
                };

                return InsertModule(module);
            }

            // Update module
            public bool UpdateModule(Models.Module module)
            {
                if (module == null || string.IsNullOrWhiteSpace(module.Title))
                    return false;

                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        string query = @"UPDATE Module 
                                     SET Title=@Title, Description=@Description, Category=@Category,
                                         ContentText=@ContentText, VideoURL=@VideoURL, AudioURL=@AudioURL,
                                         ThumbnailURL=@ThumbnailURL, OrderIndex=@OrderIndex, EstimatedDuration=@EstimatedDuration,
                                         IsActive=@IsActive
                                     WHERE ModuleID=@ModuleID";

                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@ModuleID", module.ModuleID);
                        cmd.Parameters.AddWithValue("@Title", module.Title);
                        cmd.Parameters.AddWithValue("@Description", (object)module.Description ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@Category", module.Category);
                        cmd.Parameters.AddWithValue("@ContentText", (object)module.ContentText ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@VideoURL", (object)module.VideoURL ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@AudioURL", (object)module.AudioURL ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@ThumbnailURL", (object)module.ThumbnailURL ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@OrderIndex", module.OrderIndex);
                        cmd.Parameters.AddWithValue("@EstimatedDuration", (object)module.EstimatedDuration ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@IsActive", module.IsActive);

                        conn.Open();
                        int result = cmd.ExecuteNonQuery();
                        return result > 0;
                    }
                }
                catch (Exception)
                {
                    return false;
                }
            }

            // Soft delete
            public bool DeleteModule(int moduleId)
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        string query = "UPDATE Module SET IsActive = 0 WHERE ModuleID=@ModuleID";
                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@ModuleID", moduleId);

                        conn.Open();
                        return cmd.ExecuteNonQuery() > 0;
                    }
                }
                catch (Exception)
                {
                    return false;
                }
            }

            // Get module by ID
            public Models.Module GetModuleById(int moduleId)
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        string query = "SELECT * FROM Module WHERE ModuleID=@ModuleID ";
                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@ModuleID", moduleId);

                        conn.Open();
                        SqlDataReader reader = cmd.ExecuteReader();
                        if (reader.Read())
                            return MapReaderToModule(reader);

                        return null;
                    }
                }
                catch (Exception)
                {
                    return null;
                }
            }

        public List<Models.Module> GetModules(
  string category = null,
  DateTime? createdAfter = null,
  int? maxDuration = null,
  bool includeInactive = false)
        {
            List<Models.Module> modules = new List<Models.Module>();
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM Module WHERE 1=1"; // base query

                    // Only filter by active if includeInactive is false
                    if (!includeInactive)
                        query += " AND IsActive = 1";

                    if (!string.IsNullOrEmpty(category))
                        query += " AND Category=@Category";
                    if (createdAfter.HasValue)
                        query += " AND CreatedAt>=@CreatedAfter";
                    if (maxDuration.HasValue)
                        query += " AND EstimatedDuration<=@MaxDuration";

                    query += " ORDER BY OrderIndex, CreatedAt DESC";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        if (!string.IsNullOrEmpty(category))
                            cmd.Parameters.AddWithValue("@Category", category);
                        if (createdAfter.HasValue)
                            cmd.Parameters.AddWithValue("@CreatedAfter", createdAfter.Value);
                        if (maxDuration.HasValue)
                            cmd.Parameters.AddWithValue("@MaxDuration", maxDuration.Value);

                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                                modules.Add(MapReaderToModule(reader));
                        }
                    }
                }
            }
            catch (Exception)
            {
                // log error
            }
            return modules;
        }


        // Get total module count
        public int GetModuleCount()
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        string query = "SELECT COUNT(*) FROM Module WHERE IsActive=1";
                        SqlCommand cmd = new SqlCommand(query, conn);

                        conn.Open();
                        return (int)cmd.ExecuteScalar();
                    }
                }
                catch (Exception)
                {
                    return 0;
                }
            }

            #endregion

            #region Private Helpers

            private bool InsertModule(Models.Module module)
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        string query = @"INSERT INTO Module (Title, Description, Category, ContentText, VideoURL, AudioURL, ThumbnailURL, OrderIndex, EstimatedDuration, CreatedAt, IsActive)
                                     VALUES (@Title, @Description, @Category, @ContentText, @VideoURL, @AudioURL, @ThumbnailURL, @OrderIndex, @EstimatedDuration, @CreatedAt, @IsActive)";

                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@Title", module.Title);
                        cmd.Parameters.AddWithValue("@Description", (object)module.Description ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@Category", module.Category);
                        cmd.Parameters.AddWithValue("@ContentText", (object)module.ContentText ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@VideoURL", (object)module.VideoURL ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@AudioURL", (object)module.AudioURL ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@ThumbnailURL", (object)module.ThumbnailURL ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@OrderIndex", module.OrderIndex);
                        cmd.Parameters.AddWithValue("@EstimatedDuration", (object)module.EstimatedDuration ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@CreatedAt", module.CreatedAt);
                        cmd.Parameters.AddWithValue("@IsActive", module.IsActive);

                        conn.Open();
                        return cmd.ExecuteNonQuery() > 0;
                    }
                }
                catch (Exception)
                {
                    return false;
                }
            }

            private Models.Module MapReaderToModule(SqlDataReader reader)
            {
                return new Models.Module
                {
                    ModuleID = Convert.ToInt32(reader["ModuleID"]),
                    Title = reader["Title"].ToString(),
                    Description = reader["Description"] != DBNull.Value ? reader["Description"].ToString() : null,
                    Category = reader["Category"].ToString(),
                    ContentText = reader["ContentText"] != DBNull.Value ? reader["ContentText"].ToString() : null,
                    VideoURL = reader["VideoURL"] != DBNull.Value ? reader["VideoURL"].ToString() : null,
                    AudioURL = reader["AudioURL"] != DBNull.Value ? reader["AudioURL"].ToString() : null,
                    ThumbnailURL = reader["ThumbnailURL"] != DBNull.Value ? reader["ThumbnailURL"].ToString() : null,
                    OrderIndex = Convert.ToInt32(reader["OrderIndex"]),
                    EstimatedDuration = reader["EstimatedDuration"] != DBNull.Value ? Convert.ToInt32(reader["EstimatedDuration"]) : (int?)null,
                    CreatedAt = Convert.ToDateTime(reader["CreatedAt"]),
                    IsActive = Convert.ToBoolean(reader["IsActive"])
                };
            }

            #endregion
        }
    }
