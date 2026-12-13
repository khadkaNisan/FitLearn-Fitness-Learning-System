using System;
using System.Data;
using System.Text.RegularExpressions;
using System.Web;
using FitLearn.Data_Access_Layer;
using FitLearn.Helpers;

namespace FitLearn.BLL
{
    public static class AuthBLL
    {
        private const int MaxAttempts = 5;
        private static readonly TimeSpan LockoutSpan = TimeSpan.FromMinutes(15);

        public static bool IsLoggedIn { get { return HttpContext.Current != null && HttpContext.Current.Session != null && HttpContext.Current.Session["UserId"] != null; } }
        public static int CurrentUserId { get { return IsLoggedIn ? (int)HttpContext.Current.Session["UserId"] : 0; } }
        public static string CurrentUserName { get { return IsLoggedIn && HttpContext.Current.Session["FullName"] != null ? (string)HttpContext.Current.Session["FullName"] : ""; } }
        public static bool IsAdmin { get { return IsLoggedIn && HttpContext.Current.Session["IsAdmin"] != null && (bool)HttpContext.Current.Session["IsAdmin"]; } }

        public static void RequireLogin()
        {
            if (!IsLoggedIn)
            {
                HttpContext.Current.Response.Redirect("~/Account/Login.aspx?returnUrl=" + HttpUtility.UrlEncode(HttpContext.Current.Request.RawUrl), false);
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
        }
        public static void RequireAdmin()
        {
            RequireLogin();
            if (!IsAdmin)
            {
                HttpContext.Current.Response.Redirect("~/Errors/404.aspx", false);
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
        }

        public static string Login(string email, string password)
        {
            email = (email ?? "").Trim().ToLowerInvariant();
            if (string.IsNullOrWhiteSpace(email) || string.IsNullOrWhiteSpace(password)) return "Invalid email or password.";
            DataRow row = UserDAL.GetByEmail(email);
            // Generic response to avoid account enumeration
            if (row == null) return "Invalid email or password.";
            var user = UserDAL.Map(row);
            if (!user.IsActive) return "Invalid email or password.";
            if (user.LockoutEndUtc.HasValue && user.LockoutEndUtc.Value > DateTime.UtcNow)
                return "Your account is temporarily locked. Please try again later.";
            if (!PasswordHelper.Verify(password, user.PasswordHash))
            {
                int fails = user.FailedLoginAttempts + 1;
                object lockout = DBNull.Value;
                string msg = "Invalid email or password.";
                if (fails >= MaxAttempts) { lockout = DateTime.UtcNow.Add(LockoutSpan); fails = 0; msg = "Too many failed attempts. Your account is locked for 15 minutes."; }
                UserDAL.UpdateLoginState(user.UserID, fails, lockout);
                return msg;
            }
            UserDAL.UpdateLoginState(user.UserID, 0, DBNull.Value);
            HttpContext.Current.Session["UserId"] = user.UserID;
            HttpContext.Current.Session["FullName"] = user.FullName;
            HttpContext.Current.Session["IsAdmin"] = string.Equals(user.RoleName, "Admin", StringComparison.OrdinalIgnoreCase);
            return null; // success
        }

        public static void Logout()
        {
            if (HttpContext.Current != null && HttpContext.Current.Session != null) HttpContext.Current.Session.Clear();
        }

        public static void Register(string fullName, string email, string password, string phone)
        {
            fullName = (fullName ?? "").Trim();
            email = (email ?? "").Trim().ToLowerInvariant();
            if (fullName.Length < 2 || fullName.Length > 100) throw new ValidationException("Please enter your full name (2-100 characters).");
            if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$")) throw new ValidationException("Please enter a valid email address.");
            if (string.IsNullOrEmpty(password) || password.Length < 8) throw new ValidationException("Password must be at least 8 characters.");
            if (!Regex.IsMatch(password, @"[A-Za-z]") || !Regex.IsMatch(password, @"[0-9]")) throw new ValidationException("Password must contain at least one letter and one number.");
            if (UserDAL.GetByEmail(email) != null) throw new ValidationException("An account with that email already exists. Please log in.");
            int memberRole = UserDAL.GetRoleId("Member");
            int id = UserDAL.Add(fullName, email, PasswordHelper.CreateHash(password), memberRole);
            UserProfileDAL.Upsert(id, "18-29", DBNull.Value, DBNull.Value, "General Fitness", "Beginner");
        }
    }
}
