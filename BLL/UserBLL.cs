using System;
using System.Data;
using FitLearn.Data_Access_Layer;

namespace FitLearn.BLL
{
    public static class UserBLL
    {
        public static DataTable Search(string q, int page, int size) { return UserDAL.Search(q ?? "", page < 1 ? 1 : page, size); }
        public static int SearchCount(string q) { return UserDAL.SearchCount(q ?? ""); }
        public static void SetActive(int id, bool active, int adminId)
        {
            if (id == adminId && !active) throw new ValidationException("You cannot deactivate your own admin account.");
            UserDAL.SetActive(id, active);
        }
        public static void SetRole(int id, string role, int adminId)
        {
            if (id == adminId && !string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase)) throw new ValidationException("You cannot demote your own admin account.");
            UserDAL.SetRole(id, UserDAL.GetRoleId(role));
        }
        public static void Unlock(int id) { UserDAL.Unlock(id); }
        /// <summary>True while a lockout is still in force (same rule as login: DB stores UTC).</summary>
        public static bool IsCurrentlyLocked(object lockoutEndUtc)
        {
            if (lockoutEndUtc == null || lockoutEndUtc == System.DBNull.Value) return false;
            System.DateTime end;
            if (lockoutEndUtc is System.DateTime) end = (System.DateTime)lockoutEndUtc;
            else if (!System.DateTime.TryParse(System.Convert.ToString(lockoutEndUtc), out end)) return false;
            return end > System.DateTime.UtcNow;
        }
        public static void UpdateProfile(int userId, string name, string phone)
        {
            name = (name ?? "").Trim();
            if (name.Length < 2 || name.Length > 100) throw new ValidationException("Full name must be 2-100 characters.");
            phone = (phone ?? "").Trim();
            if (phone.Length > 30) throw new ValidationException("Phone number is too long.");
            UserDAL.UpdateProfile(userId, name, string.IsNullOrEmpty(phone) ? null : phone);
            if (System.Web.HttpContext.Current != null && System.Web.HttpContext.Current.Session != null)
                System.Web.HttpContext.Current.Session["FullName"] = name;
        }
        public static void ChangePassword(int userId, string current, string next)
        {
            if (string.IsNullOrEmpty(next) || next.Length < 8) throw new ValidationException("New password must be at least 8 characters.");
            DataRow r = UserDAL.GetById(userId);
            if (r == null) throw new ValidationException("Account not found.");
            if (!Helpers.PasswordHelper.Verify(current ?? "", Convert.ToString(r["PasswordHash"]))) throw new ValidationException("Your current password is incorrect.");
            UserDAL.ChangePassword(userId, Helpers.PasswordHelper.CreateHash(next));
        }
    }

    public static class UserProfileBLL
    {
        private static readonly string[] Goals = { "General Fitness", "Strength", "Endurance", "Flexibility", "Weight Management", "Mobility", "Healthy Lifestyle" };
        private static readonly string[] Levels = { "Beginner", "Intermediate", "Advanced" };
        private static readonly string[] Ages = { "Under 18", "18-29", "30-44", "45-59", "60+" };
        public static void Save(int userId, string age, string weight, string height, string goal, string level)
        {
            bool ageOk = false; foreach (string a in Ages) if (a == age) ageOk = true;
            bool goalOk = false; foreach (string g in Goals) if (g == goal) goalOk = true;
            bool lvlOk = false; foreach (string l in Levels) if (l == level) lvlOk = true;
            if (!ageOk) throw new ValidationException("Please select a valid age range.");
            if (!goalOk) throw new ValidationException("Please select a valid fitness goal.");
            if (!lvlOk) throw new ValidationException("Please select a valid fitness level.");
            object wt = DBNull.Value, ht = DBNull.Value;
            decimal d;
            if (!string.IsNullOrWhiteSpace(weight)) { if (!decimal.TryParse(weight, out d) || d < 25 || d > 350) throw new ValidationException("Weight must be between 25 and 350 kg."); wt = d; }
            if (!string.IsNullOrWhiteSpace(height)) { if (!decimal.TryParse(height, out d) || d < 100 || d > 250) throw new ValidationException("Height must be between 100 and 250 cm."); ht = d; }
            UserProfileDAL.Upsert(userId, age, wt, ht, goal, level);
        }
    }

    public static class CategoryBLL
    {
        public static void Validate(string name)
        {
            name = (name ?? "").Trim();
            if (name.Length < 2 || name.Length > 60) throw new ValidationException("Category name must be 2-60 characters.");
        }
    }
}
