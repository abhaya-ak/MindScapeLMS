
using MindScapeLMS.Models;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.IO;
using System.Configuration;

namespace MindScapeLMS.Controllers
{
 
        public class ResourceController
        {
            private string connString = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

            public bool AddResource(ResourceModel resource)
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string sql = @"INSERT INTO Resource 
                               (Title, Description, Type, URL, ThumbnailURL, Category, Duration, FileSize, UploadedBy, CreatedAt, IsActive)
                               VALUES 
                               (@Title, @Description, @Type, @URL, @ThumbnailURL, @Category, @Duration, @FileSize, @UploadedBy, @CreatedAt, @IsActive)";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@Title", resource.Title);
                    cmd.Parameters.AddWithValue("@Description", resource.Description ?? "");
                    cmd.Parameters.AddWithValue("@Type", resource.Type);
                    cmd.Parameters.AddWithValue("@URL", resource.URL);
                    cmd.Parameters.AddWithValue("@ThumbnailURL", resource.ThumbnailURL ?? "");
                    cmd.Parameters.AddWithValue("@Category", resource.Category ?? "");
                    cmd.Parameters.AddWithValue("@Duration", (object)resource.Duration ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@FileSize", resource.FileSize ?? "");
                    cmd.Parameters.AddWithValue("@UploadedBy", resource.UploadedBy);
                    cmd.Parameters.AddWithValue("@CreatedAt", DateTime.Now);
                    cmd.Parameters.AddWithValue("@IsActive", resource.IsActive);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        public bool DeleteResource(int resourceId)
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string sql = "DELETE FROM Resource WHERE ResourceID = @ResourceID";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@ResourceID", resourceId);

                conn.Open();
                return cmd.ExecuteNonQuery() > 0;
            }
        }
        public List<ResourceModel> GetResources()
            {
                List<ResourceModel> list = new List<ResourceModel>();
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string sql = "SELECT * FROM Resource ORDER BY CreatedAt DESC";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    while (reader.Read())
                    {
                        list.Add(new ResourceModel
                        {
                            ResourceID = (int)reader["ResourceID"],
                            Title = reader["Title"].ToString(),
                            Description = reader["Description"].ToString(),
                            Type = reader["Type"].ToString(),
                            URL = reader["URL"].ToString(),
                            ThumbnailURL = reader["ThumbnailURL"].ToString(),
                            Category = reader["Category"].ToString(),
                            Duration = reader["Duration"] == DBNull.Value ? (int?)null : Convert.ToInt32(reader["Duration"]),
                            FileSize = reader["FileSize"].ToString(),
                            UploadedBy = (int)reader["UploadedBy"],
                            CreatedAt = (DateTime)reader["CreatedAt"],
                            IsActive = (bool)reader["IsActive"],
                            DownloadCount = (int)reader["DownloadCount"]
                        });
                    }
                }
                return list;
            }
        }
    }
