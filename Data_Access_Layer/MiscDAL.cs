using System.Data;

namespace FitLearn.Data_Access_Layer
{
    public static class PlanDAL
    {
        public static DataTable ByUser(int userId) { return DbHelper.Query(@"SELECT w.*, (SELECT COUNT(*) FROM PlanExercises p WHERE p.WorkoutPlanID=w.WorkoutPlanID) AS ExerciseCount FROM WorkoutPlans w WHERE w.UserID=@u ORDER BY w.UpdatedAt DESC", DbHelper.Param("@u", userId)); }
        public static DataRow ById(int id) { DataTable dt = DbHelper.Query("SELECT * FROM WorkoutPlans WHERE WorkoutPlanID=@id", DbHelper.Param("@id", id)); return dt.Rows.Count > 0 ? dt.Rows[0] : null; }
        public static int Add(int userId, string name, string desc, string goal, string level, int days, int dur, bool active)
        {
            return System.Convert.ToInt32(DbHelper.Scalar(@"INSERT INTO WorkoutPlans(UserID,PlanName,Description,Goal,FitnessLevel,DaysPerWeek,EstimatedDurationMinutes,IsActive,CreatedAt,UpdatedAt)
                OUTPUT INSERTED.WorkoutPlanID VALUES(@u,@n,@d,@g,@l,@days,@dur,@a,GETUTCDATE(),GETUTCDATE())",
                DbHelper.Param("@u", userId), DbHelper.Param("@n", name), DbHelper.Param("@d", (object)desc ?? System.DBNull.Value),
                DbHelper.Param("@g", goal), DbHelper.Param("@l", level), DbHelper.Param("@days", days), DbHelper.Param("@dur", dur), DbHelper.Param("@a", active)));
        }
        public static void Edit(int id, string name, string desc, string goal, string level, int days, int dur, bool active)
        {
            DbHelper.NonQuery("UPDATE WorkoutPlans SET PlanName=@n,Description=@d,Goal=@g,FitnessLevel=@l,DaysPerWeek=@days,EstimatedDurationMinutes=@dur,IsActive=@a,UpdatedAt=GETUTCDATE() WHERE WorkoutPlanID=@id",
                DbHelper.Param("@n", name), DbHelper.Param("@d", (object)desc ?? System.DBNull.Value), DbHelper.Param("@g", goal), DbHelper.Param("@l", level), DbHelper.Param("@days", days), DbHelper.Param("@dur", dur), DbHelper.Param("@a", active), DbHelper.Param("@id", id));
        }
        public static void Remove(int id) { DbHelper.NonQuery("DELETE FROM WorkoutPlans WHERE WorkoutPlanID=@id", DbHelper.Param("@id", id)); }
        public static DataTable Items(int planId) { return DbHelper.Query("SELECT p.*, e.ExerciseName FROM PlanExercises p JOIN Exercises e ON e.ExerciseID=p.ExerciseID WHERE p.WorkoutPlanID=@id ORDER BY p.SortOrder", DbHelper.Param("@id", planId)); }
        public static void ItemAdd(int planId, int exId, int sort, object sets, object reps, object dur, object rest, string notes)
        {
            DbHelper.NonQuery("INSERT INTO PlanExercises(WorkoutPlanID,ExerciseID,SortOrder,Sets,Repetitions,DurationSeconds,RestSeconds,Notes) VALUES(@p,@e,@s,@se,@r,@d,@re,@n)",
                DbHelper.Param("@p", planId), DbHelper.Param("@e", exId), DbHelper.Param("@s", sort), DbHelper.Param("@se", sets), DbHelper.Param("@r", reps), DbHelper.Param("@d", dur), DbHelper.Param("@re", rest), DbHelper.Param("@n", (object)notes ?? System.DBNull.Value));
        }
        public static void ItemRemove(int id) { DbHelper.NonQuery("DELETE FROM PlanExercises WHERE PlanExerciseID=@id", DbHelper.Param("@id", id)); }
        public static DataRow ItemById(int id) { DataTable dt = DbHelper.Query("SELECT * FROM PlanExercises WHERE PlanExerciseID=@id", DbHelper.Param("@id", id)); return dt.Rows.Count > 0 ? dt.Rows[0] : null; }
    }

    public static class LogDAL
    {
        public static DataTable ByUser(int userId, object from, object to, int? planId)
        {
            return DbHelper.Query(@"SELECT l.*, w.PlanName FROM ProgressLogs l LEFT JOIN WorkoutPlans w ON w.WorkoutPlanID=l.WorkoutPlanID
                WHERE l.UserID=@u AND (@f IS NULL OR l.WorkoutDate>=@f) AND (@t IS NULL OR l.WorkoutDate<=@t) AND (@p IS NULL OR l.WorkoutPlanID=@p) ORDER BY l.WorkoutDate DESC, l.ProgressLogID DESC",
                DbHelper.Param("@u", userId), DbHelper.Param("@f", from), DbHelper.Param("@t", to), DbHelper.Param("@p", (object)planId ?? System.DBNull.Value));
        }
        public static DataRow ById(int id) { DataTable dt = DbHelper.Query("SELECT * FROM ProgressLogs WHERE ProgressLogID=@id", DbHelper.Param("@id", id)); return dt.Rows.Count > 0 ? dt.Rows[0] : null; }
        public static void Add(int userId, object planId, System.DateTime date, int mins, object cals, string notes)
        {
            DbHelper.NonQuery("INSERT INTO ProgressLogs(UserID,WorkoutPlanID,WorkoutDate,DurationMinutes,CaloriesBurned,Notes,CreatedAt) VALUES(@u,@p,@d,@m,@c,@n,GETUTCDATE())",
                DbHelper.Param("@u", userId), DbHelper.Param("@p", planId), DbHelper.Param("@d", date), DbHelper.Param("@m", mins), DbHelper.Param("@c", cals), DbHelper.Param("@n", (object)notes ?? System.DBNull.Value));
        }
        public static void Edit(int id, object planId, System.DateTime date, int mins, object cals, string notes)
        {
            DbHelper.NonQuery("UPDATE ProgressLogs SET WorkoutPlanID=@p,WorkoutDate=@d,DurationMinutes=@m,CaloriesBurned=@c,Notes=@n WHERE ProgressLogID=@id",
                DbHelper.Param("@p", planId), DbHelper.Param("@d", date), DbHelper.Param("@m", mins), DbHelper.Param("@c", cals), DbHelper.Param("@n", (object)notes ?? System.DBNull.Value), DbHelper.Param("@id", id));
        }
        public static void Remove(int id) { DbHelper.NonQuery("DELETE FROM ProgressLogs WHERE ProgressLogID=@id", DbHelper.Param("@id", id)); }
        public static DataTable Recent(int n) { return DbHelper.Query("SELECT TOP (@n) l.*, u.FullName, w.PlanName FROM ProgressLogs l JOIN Users u ON u.UserID=l.UserID LEFT JOIN WorkoutPlans w ON w.WorkoutPlanID=l.WorkoutPlanID ORDER BY l.CreatedAt DESC", DbHelper.Param("@n", n)); }
        public static DataTable Weekly(int userId) { return DbHelper.Query("SELECT CAST(WorkoutDate AS DATE) AS D, SUM(DurationMinutes) AS Mins, COUNT(*) AS Cnt FROM ProgressLogs WHERE UserID=@u AND WorkoutDate>=DATEADD(day,-6,CAST(GETUTCDATE() AS DATE)) GROUP BY CAST(WorkoutDate AS DATE)", DbHelper.Param("@u", userId)); }
    }

    public static class BadgeDAL
    {
        public static DataTable All(bool activeOnly) { string f = activeOnly ? "WHERE IsActive=1" : ""; return DbHelper.Query("SELECT * FROM Badges " + f + " ORDER BY BadgeID"); }
        public static DataRow ById(int id) { DataTable dt = DbHelper.Query("SELECT * FROM Badges WHERE BadgeID=@id", DbHelper.Param("@id", id)); return dt.Rows.Count > 0 ? dt.Rows[0] : null; }
        public static void Add(string n, string d, string icon, string crit, bool a) { DbHelper.NonQuery("INSERT INTO Badges(BadgeName,Description,IconClass,Criteria,IsActive) VALUES(@n,@d,@i,@c,@a)", DbHelper.Param("@n", n), DbHelper.Param("@d", d), DbHelper.Param("@i", icon), DbHelper.Param("@c", crit), DbHelper.Param("@a", a)); }
        public static void Edit(int id, string n, string d, string icon, string crit, bool a) { DbHelper.NonQuery("UPDATE Badges SET BadgeName=@n,Description=@d,IconClass=@i,Criteria=@c,IsActive=@a WHERE BadgeID=@id", DbHelper.Param("@n", n), DbHelper.Param("@d", d), DbHelper.Param("@i", icon), DbHelper.Param("@c", crit), DbHelper.Param("@a", a), DbHelper.Param("@id", id)); }
        public static void Remove(int id) { DbHelper.NonQuery("DELETE FROM Badges WHERE BadgeID=@id", DbHelper.Param("@id", id)); }
        public static DataTable ByUser(int userId) { return DbHelper.Query("SELECT b.*, ub.EarnedAt FROM UserBadges ub JOIN Badges b ON b.BadgeID=ub.BadgeID WHERE ub.UserID=@u ORDER BY ub.EarnedAt DESC", DbHelper.Param("@u", userId)); }
        public static bool Has(int userId, int badgeId) { return System.Convert.ToInt32(DbHelper.Scalar("SELECT COUNT(*) FROM UserBadges WHERE UserID=@u AND BadgeID=@b", DbHelper.Param("@u", userId), DbHelper.Param("@b", badgeId))) > 0; }
        public static void Award(int userId, int badgeId) { DbHelper.NonQuery("IF NOT EXISTS(SELECT 1 FROM UserBadges WHERE UserID=@u AND BadgeID=@b) INSERT INTO UserBadges(UserID,BadgeID,EarnedAt) VALUES(@u,@b,GETUTCDATE())", DbHelper.Param("@u", userId), DbHelper.Param("@b", badgeId)); }
        public static int ByCode(string code) { object o = DbHelper.Scalar("SELECT BadgeID FROM Badges WHERE Criteria=@c", DbHelper.Param("@c", code)); return o == null || o == System.DBNull.Value ? 0 : System.Convert.ToInt32(o); }
    }

    public static class FeedbackDAL
    {
        public static void Add(object userId, string n, string e, string s, string m) { DbHelper.NonQuery("INSERT INTO Feedback(UserID,Name,Email,Subject,Message,IsRead,CreatedAt) VALUES(@u,@n,@e,@s,@m,0,GETUTCDATE())", DbHelper.Param("@u", userId), DbHelper.Param("@n", n), DbHelper.Param("@e", e), DbHelper.Param("@s", s), DbHelper.Param("@m", m)); }
        public static DataTable All() { return DbHelper.Query("SELECT * FROM Feedback ORDER BY CreatedAt DESC"); }
        public static void MarkRead(int id, bool read) { DbHelper.NonQuery("UPDATE Feedback SET IsRead=@r WHERE FeedbackID=@id", DbHelper.Param("@r", read), DbHelper.Param("@id", id)); }
        public static void Remove(int id) { DbHelper.NonQuery("DELETE FROM Feedback WHERE FeedbackID=@id", DbHelper.Param("@id", id)); }
    }

    public static class StatsDAL
    {
        public static int Count(string sql) { return System.Convert.ToInt32(DbHelper.Scalar(sql)); }
    }
}
