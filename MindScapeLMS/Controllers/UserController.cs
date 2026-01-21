using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using MindScapeLMS.Models;
using MindScapeLMS.Helpers;

namespace MindScapeLMS.Controllers
{

    public class UserController
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        #region CRUD & Database Operations

        /// <summary>
        /// Insert new user into database
        /// </summary>
        public bool InsertUser(User user)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"INSERT INTO [User] (FullName, Email, PasswordHash, Role, Age, DateOfBirth, Address, CreatedAt, IsActive)
                                     VALUES (@FullName, @Email, @PasswordHash, @Role, @Age, @DateOfBirth, @Address, @CreatedAt, @IsActive)";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@FullName", user.FullName);
                    cmd.Parameters.AddWithValue("@Email", user.Email);
                    cmd.Parameters.AddWithValue("@PasswordHash", user.PasswordHash);
                    cmd.Parameters.AddWithValue("@Role", user.Role);
                    cmd.Parameters.AddWithValue("@Age", (object)user.Age ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@DateOfBirth", (object)user.DateOfBirth ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Address", (object)user.Address ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@CreatedAt", user.CreatedAt);
                    cmd.Parameters.AddWithValue("@IsActive", user.IsActive);

                    conn.Open();
                    int result = cmd.ExecuteNonQuery();
                    return result > 0;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("InsertUser ERROR: " + ex.Message);
                return false;
            }
        }

        public User GetUserByEmail(string email)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM [User] WHERE Email = @Email AND IsActive = 1";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Email", email);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                        return MapReaderToUser(reader);

                    return null;
                }
            }
            catch (Exception)
            {
                return null;
            }
        }

        public User GetUserById(int userId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM [User] WHERE UserID = @UserID";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                        return MapReaderToUser(reader);

                    return null;
                }
            }
            catch (Exception)
            {
                return null;
            }
        }

        public List<User> GetAllUsers()
        {
            List<User> users = new List<User>();
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT * FROM [User] ORDER BY CreatedAt DESC";
                    SqlCommand cmd = new SqlCommand(query, conn);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    while (reader.Read())
                        users.Add(MapReaderToUser(reader));
                }
            }
            catch (Exception) { }
            return users;
        }

        public bool UpdateUser(User user)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"UPDATE [User] 
                                     SET FullName = @FullName, 
                                         Email = @Email, 
                                         Role = @Role,
                                         Age = @Age, 
                                         DateOfBirth = @DateOfBirth, 
                                         Address = @Address,
                                         IsActive = @IsActive
                                     WHERE UserID = @UserID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", user.UserID);
                    cmd.Parameters.AddWithValue("@FullName", user.FullName);
                    cmd.Parameters.AddWithValue("@Email", user.Email);
                    cmd.Parameters.AddWithValue("@Role", user.Role);
                    cmd.Parameters.AddWithValue("@Age", (object)user.Age ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@DateOfBirth", (object)user.DateOfBirth ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Address", (object)user.Address ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@IsActive", user.IsActive);

                    conn.Open();
                    int result = cmd.ExecuteNonQuery();
                    return result > 0;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("UpdateUser ERROR: " + ex.Message);
                return false;
            }

        }

        public bool UpdatePassword(int userId, string newPasswordHash)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "UPDATE [User] SET PasswordHash = @PasswordHash WHERE UserID = @UserID";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@PasswordHash", newPasswordHash);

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

        public bool DeleteUser(int userId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "UPDATE [User] SET IsActive = 0 WHERE UserID = @UserID";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);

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

        public bool EmailExists(string email)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT COUNT(*) FROM [User] WHERE Email = @Email";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Email", email);

                    conn.Open();
                    int count = (int)cmd.ExecuteScalar();
                    return count > 0;
                }
            }
            catch (Exception)
            {
                return false;
            }
        }

        private User MapReaderToUser(SqlDataReader reader)
        {
            return new User
            {
                UserID = Convert.ToInt32(reader["UserID"]),
                FullName = reader["FullName"].ToString(),
                Email = reader["Email"].ToString(),
                PasswordHash = reader["PasswordHash"].ToString(),
                Role = reader["Role"].ToString(),
                Age = reader["Age"] != DBNull.Value ? Convert.ToInt32(reader["Age"]) : (int?)null,
                DateOfBirth = reader["DateOfBirth"] != DBNull.Value ? Convert.ToDateTime(reader["DateOfBirth"]) : (DateTime?)null,
                Address = reader["Address"] != DBNull.Value ? reader["Address"].ToString() : null,
                CreatedAt = Convert.ToDateTime(reader["CreatedAt"]),
                IsActive = Convert.ToBoolean(reader["IsActive"])
            };
        }

        #endregion

        #region Business Logic

        public bool RegisterUser(string fullName, string email, string password, int? age, DateTime? dob, string address)
        {
            if (string.IsNullOrWhiteSpace(fullName) || string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(password))
                return false;

            if (EmailExists(email))
                return false;

            User user = new User
            {
                FullName = fullName,
                Email = email,
                PasswordHash = SecurityHelper.HashPassword(password),
                Role = "Learner",
                Age = age,
                DateOfBirth = dob,
                Address = address,
                CreatedAt = DateTime.Now,
                IsActive = true
            };

            return InsertUser(user);
        }

        public User ValidateLogin(string email, string password)
        {
            if (string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(password))
                return null;

            User user = GetUserByEmail(email);

            if (user != null && SecurityHelper.VerifyPassword(password, user.PasswordHash))
                return user;

            return null;
        }

        public bool ChangePassword(int userId, string oldPassword, string newPassword)
        {
            User user = GetUserById(userId);
            if (user == null) return false;

            if (!SecurityHelper.VerifyPassword(oldPassword, user.PasswordHash))
                return false;

            string newHash = SecurityHelper.HashPassword(newPassword);
            return UpdatePassword(userId, newHash);
        }

        public bool ResetPassword(string email, string newPassword)
        {
            User user = GetUserByEmail(email);
            if (user == null) return false;

            string newHash = SecurityHelper.HashPassword(newPassword);
            return UpdatePassword(user.UserID, newHash);
        }

        #endregion
    }
}
