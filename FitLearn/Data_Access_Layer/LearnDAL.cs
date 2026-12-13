using System.Data;

namespace FitLearn.Data_Access_Layer
{
    public static class LearnDAL
    {
        public static DataTable Modules(bool publishedOnly)
        {
            string f = publishedOnly ? "WHERE m.IsPublished=1" : "";
            return DbHelper.Query("SELECT m.*, (SELECT COUNT(*) FROM Lessons l WHERE l.ModuleID=m.ModuleID) AS LessonCount, (SELECT ISNULL(SUM(DurationMinutes),0) FROM Lessons l WHERE l.ModuleID=m.ModuleID) AS TotalMinutes FROM LearningModules m " + f + " ORDER BY m.SortOrder");
        }
        public static DataTable ModulesWithProgress(int userId)
        {
            return DbHelper.Query(@"SELECT m.*, (SELECT COUNT(*) FROM Lessons l WHERE l.ModuleID=m.ModuleID) AS LessonCount,
                (SELECT ISNULL(SUM(DurationMinutes),0) FROM Lessons l WHERE l.ModuleID=m.ModuleID) AS TotalMinutes,
                (SELECT COUNT(*) FROM LessonProgress lp JOIN Lessons l ON l.LessonID=lp.LessonID WHERE l.ModuleID=m.ModuleID AND lp.UserID=@u) AS CompletedLessons
                FROM LearningModules m WHERE m.IsPublished=1 ORDER BY m.SortOrder", DbHelper.Param("@u", userId));
        }
        public static DataRow ModuleById(int id) { DataTable dt = DbHelper.Query("SELECT * FROM LearningModules WHERE ModuleID=@id", DbHelper.Param("@id", id)); return dt.Rows.Count > 0 ? dt.Rows[0] : null; }
        public static void ModuleAdd(string t, string d, string l, int s, bool p) { DbHelper.NonQuery("INSERT INTO LearningModules(Title,Description,DifficultyLevel,SortOrder,IsPublished) VALUES(@t,@d,@l,@s,@p)", DbHelper.Param("@t", t), DbHelper.Param("@d", d), DbHelper.Param("@l", l), DbHelper.Param("@s", s), DbHelper.Param("@p", p)); }
        public static void ModuleEdit(int id, string t, string d, string l, int s, bool p) { DbHelper.NonQuery("UPDATE LearningModules SET Title=@t,Description=@d,DifficultyLevel=@l,SortOrder=@s,IsPublished=@p WHERE ModuleID=@id", DbHelper.Param("@t", t), DbHelper.Param("@d", d), DbHelper.Param("@l", l), DbHelper.Param("@s", s), DbHelper.Param("@p", p), DbHelper.Param("@id", id)); }
        public static void ModuleRemove(int id) { DbHelper.NonQuery("DELETE FROM LearningModules WHERE ModuleID=@id", DbHelper.Param("@id", id)); }

        public static DataTable Lessons(int moduleId, bool publishedOnly)
        {
            string f = publishedOnly ? "AND l.IsPublished=1" : "";
            return DbHelper.Query("SELECT l.*, m.Title AS ModuleTitle FROM Lessons l JOIN LearningModules m ON m.ModuleID=l.ModuleID WHERE l.ModuleID=@m " + f + " ORDER BY l.SortOrder", DbHelper.Param("@m", moduleId));
        }
        public static DataTable LessonsWithProgress(int moduleId, int userId)
        {
            return DbHelper.Query(@"SELECT l.*, m.Title AS ModuleTitle, CASE WHEN lp.ProgressID IS NULL THEN 0 ELSE 1 END AS IsCompleted FROM Lessons l
                JOIN LearningModules m ON m.ModuleID=l.ModuleID LEFT JOIN LessonProgress lp ON lp.LessonID=l.LessonID AND lp.UserID=@u
                WHERE l.ModuleID=@m AND l.IsPublished=1 ORDER BY l.SortOrder", DbHelper.Param("@m", moduleId), DbHelper.Param("@u", userId));
        }
        public static DataTable AllLessonsAdmin() { return DbHelper.Query("SELECT l.*, m.Title AS ModuleTitle FROM Lessons l JOIN LearningModules m ON m.ModuleID=l.ModuleID ORDER BY m.SortOrder, l.SortOrder"); }
        public static DataRow LessonById(int id) { DataTable dt = DbHelper.Query("SELECT l.*, m.Title AS ModuleTitle FROM Lessons l JOIN LearningModules m ON m.ModuleID=l.ModuleID WHERE l.LessonID=@id", DbHelper.Param("@id", id)); return dt.Rows.Count > 0 ? dt.Rows[0] : null; }
        public static void LessonAdd(int m, string t, string c, string v, int s, int dur, bool p) { DbHelper.NonQuery("INSERT INTO Lessons(ModuleID,Title,Content,VideoUrl,SortOrder,DurationMinutes,IsPublished) VALUES(@m,@t,@c,@v,@s,@d,@p)", DbHelper.Param("@m", m), DbHelper.Param("@t", t), DbHelper.Param("@c", c), DbHelper.Param("@v", (object)v ?? System.DBNull.Value), DbHelper.Param("@s", s), DbHelper.Param("@d", dur), DbHelper.Param("@p", p)); }
        public static void LessonEdit(int id, int m, string t, string c, string v, int s, int dur, bool p) { DbHelper.NonQuery("UPDATE Lessons SET ModuleID=@m,Title=@t,Content=@c,VideoUrl=@v,SortOrder=@s,DurationMinutes=@d,IsPublished=@p WHERE LessonID=@id", DbHelper.Param("@m", m), DbHelper.Param("@t", t), DbHelper.Param("@c", c), DbHelper.Param("@v", (object)v ?? System.DBNull.Value), DbHelper.Param("@s", s), DbHelper.Param("@d", dur), DbHelper.Param("@p", p), DbHelper.Param("@id", id)); }
        public static void LessonRemove(int id) { DbHelper.NonQuery("DELETE FROM Lessons WHERE LessonID=@id", DbHelper.Param("@id", id)); }

        public static bool IsComplete(int userId, int lessonId) { return System.Convert.ToInt32(DbHelper.Scalar("SELECT COUNT(*) FROM LessonProgress WHERE UserID=@u AND LessonID=@l", DbHelper.Param("@u", userId), DbHelper.Param("@l", lessonId))) > 0; }
        public static void MarkComplete(int userId, int lessonId) { DbHelper.NonQuery("IF NOT EXISTS(SELECT 1 FROM LessonProgress WHERE UserID=@u AND LessonID=@l) INSERT INTO LessonProgress(UserID,LessonID,CompletedAt) VALUES(@u,@l,GETUTCDATE())", DbHelper.Param("@u", userId), DbHelper.Param("@l", lessonId)); }
        public static DataTable UserProgress(int userId) { return DbHelper.Query("SELECT lp.*, l.Title, m.Title AS ModuleTitle FROM LessonProgress lp JOIN Lessons l ON l.LessonID=lp.LessonID JOIN LearningModules m ON m.ModuleID=l.ModuleID WHERE lp.UserID=@u ORDER BY lp.CompletedAt DESC", DbHelper.Param("@u", userId)); }
        public static int CompletedCount(int userId) { return System.Convert.ToInt32(DbHelper.Scalar("SELECT COUNT(*) FROM LessonProgress WHERE UserID=@u", DbHelper.Param("@u", userId))); }
        public static int TotalLessons() { return System.Convert.ToInt32(DbHelper.Scalar("SELECT COUNT(*) FROM Lessons WHERE IsPublished=1")); }
    }
}
