using System.Data;
using FitLearn.Models;

namespace FitLearn.Data_Access_Layer
{
    public static class UserDAL
    {
        public static DataRow GetByEmail(string email)
        {
            DataTable dt = DbHelper.Query("SELECT u.*, r.RoleName FROM Users u JOIN Roles r ON r.RoleID=u.RoleID WHERE u.Email=@e", DbHelper.Param("@e", email));
            return dt.Rows.Count > 0 ? dt.Rows[0] : null;
        }
        public static DataRow GetById(int id)
        {
            DataTable dt = DbHelper.Query("SELECT u.*, r.RoleName FROM Users u JOIN Roles r ON r.RoleID=u.RoleID WHERE u.UserID=@id", DbHelper.Param("@id", id));
            return dt.Rows.Count > 0 ? dt.Rows[0] : null;
        }
        public static int Add(string fullName, string email, string hash, int roleId)
        {
            object o = DbHelper.Scalar("INSERT INTO Users(RoleID,FullName,Email,PasswordHash,IsActive,FailedLoginAttempts,CreatedAt) OUTPUT INSERTED.UserID VALUES(@r,@n,@e,@h,1,0,GETUTCDATE())",
                DbHelper.Param("@r", roleId), DbHelper.Param("@n", fullName), DbHelper.Param("@e", email), DbHelper.Param("@h", hash));
            return System.Convert.ToInt32(o);
        }
        public static void UpdateLoginState(int userId, int failed, object lockoutEnd)
        {
            DbHelper.NonQuery("UPDATE Users SET FailedLoginAttempts=@f, LockoutEndUtc=@l WHERE UserID=@id",
                DbHelper.Param("@f", failed), DbHelper.Param("@l", lockoutEnd), DbHelper.Param("@id", userId));
        }
        public static DataTable Search(string q, int page, int size)
        {
            return DbHelper.Query(@"SELECT u.UserID,u.FullName,u.Email,u.Phone,u.IsActive,u.FailedLoginAttempts,u.LockoutEndUtc,u.CreatedAt,r.RoleName FROM Users u JOIN Roles r ON r.RoleID=u.RoleID
                WHERE (@q='' OR u.FullName LIKE '%'+@q+'%' OR u.Email LIKE '%'+@q+'%') ORDER BY u.UserID DESC OFFSET @o ROWS FETCH NEXT @s ROWS ONLY",
                DbHelper.Param("@q", q ?? ""), DbHelper.Param("@o", (page - 1) * size), DbHelper.Param("@s", size));
        }
        public static int SearchCount(string q)
        {
            return System.Convert.ToInt32(DbHelper.Scalar("SELECT COUNT(*) FROM Users u WHERE (@q='' OR u.FullName LIKE '%'+@q+'%' OR u.Email LIKE '%'+@q+'%')", DbHelper.Param("@q", q ?? "")));
        }
        public static void SetActive(int id, bool active) { DbHelper.NonQuery("UPDATE Users SET IsActive=@a WHERE UserID=@id", DbHelper.Param("@a", active), DbHelper.Param("@id", id)); }
        public static void SetRole(int id, int roleId) { DbHelper.NonQuery("UPDATE Users SET RoleID=@r WHERE UserID=@id", DbHelper.Param("@r", roleId), DbHelper.Param("@id", id)); }
        public static void Unlock(int id) { DbHelper.NonQuery("UPDATE Users SET FailedLoginAttempts=0, LockoutEndUtc=NULL WHERE UserID=@id", DbHelper.Param("@id", id)); }
        public static void UpdateProfile(int id, string name, string phone) { DbHelper.NonQuery("UPDATE Users SET FullName=@n, Phone=@p WHERE UserID=@id", DbHelper.Param("@n", name), DbHelper.Param("@p", (object)phone ?? System.DBNull.Value), DbHelper.Param("@id", id)); }
        public static void ChangePassword(int id, string hash) { DbHelper.NonQuery("UPDATE Users SET PasswordHash=@h WHERE UserID=@id", DbHelper.Param("@h", hash), DbHelper.Param("@id", id)); }
        public static int GetRoleId(string name) { return System.Convert.ToInt32(DbHelper.Scalar("SELECT RoleID FROM Roles WHERE RoleName=@n", DbHelper.Param("@n", name))); }
        public static DataTable Recent(int n) { return DbHelper.Query("SELECT TOP (@n) u.FullName,u.Email,u.CreatedAt,r.RoleName FROM Users u JOIN Roles r ON r.RoleID=u.RoleID ORDER BY u.UserID DESC", DbHelper.Param("@n", n)); }
        public static User Map(DataRow r)
        {
            return new User
            {
                UserID = DbHelper.GetInt(r["UserID"]), RoleID = DbHelper.GetInt(r["RoleID"]), RoleName = DbHelper.GetStrReq(r["RoleName"]),
                FullName = DbHelper.GetStrReq(r["FullName"]), Email = DbHelper.GetStrReq(r["Email"]),
                PasswordHash = DbHelper.GetStrReq(r["PasswordHash"]), Phone = DbHelper.GetStr(r["Phone"]),
                IsActive = DbHelper.GetBool(r["IsActive"]), FailedLoginAttempts = DbHelper.GetInt(r["FailedLoginAttempts"]),
                LockoutEndUtc = DbHelper.GetNDate(r["LockoutEndUtc"]), CreatedAt = DbHelper.GetDate(r["CreatedAt"])
            };
        }
    }
}
