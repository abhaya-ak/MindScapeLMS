using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace MindScapeLMS.Models
{
    public class User
    {
        public int UserID { get; set; }
        public string FullName { get; set; }
        public string Email { get; set; }
        public string PasswordHash { get; set; }
        public string Role { get; set; }
        public int? Age { get; set; }
        public DateTime? DateOfBirth { get; set; }
        public string Address { get; set; }
        public DateTime CreatedAt { get; set; }
        public bool IsActive { get; set; }

        // Constructor
        public User()
        {
            IsActive = true;
            CreatedAt = DateTime.Now;
            Role = "Learner";
        }
    }
}