using System.Data;

namespace FitLearn.Data_Access_Layer
{
    public static class QuizDAL
    {
        public static DataTable Quizzes(bool publishedOnly) { string f = publishedOnly ? "WHERE q.IsPublished=1" : ""; return DbHelper.Query("SELECT q.*, m.Title AS ModuleTitle, (SELECT COUNT(*) FROM Questions WHERE QuizID=q.QuizID) AS QuestionCount FROM Quizzes q LEFT JOIN LearningModules m ON m.ModuleID=q.ModuleID " + f + " ORDER BY q.QuizID DESC"); }
        public static DataRow QuizById(int id) { DataTable dt = DbHelper.Query("SELECT q.*, m.Title AS ModuleTitle FROM Quizzes q LEFT JOIN LearningModules m ON m.ModuleID=q.ModuleID WHERE q.QuizID=@id", DbHelper.Param("@id", id)); return dt.Rows.Count > 0 ? dt.Rows[0] : null; }
        public static int QuizAdd(int? moduleId, string t, string d, int pass, bool pub) { return System.Convert.ToInt32(DbHelper.Scalar("INSERT INTO Quizzes(ModuleID,Title,Description,PassingScorePercent,IsPublished) OUTPUT INSERTED.QuizID VALUES(@m,@t,@d,@p,@pu)", DbHelper.Param("@m", (object)moduleId ?? System.DBNull.Value), DbHelper.Param("@t", t), DbHelper.Param("@d", d), DbHelper.Param("@p", pass), DbHelper.Param("@pu", pub))); }
        public static void QuizEdit(int id, int? moduleId, string t, string d, int pass, bool pub) { DbHelper.NonQuery("UPDATE Quizzes SET ModuleID=@m,Title=@t,Description=@d,PassingScorePercent=@p,IsPublished=@pu WHERE QuizID=@id", DbHelper.Param("@m", (object)moduleId ?? System.DBNull.Value), DbHelper.Param("@t", t), DbHelper.Param("@d", d), DbHelper.Param("@p", pass), DbHelper.Param("@pu", pub), DbHelper.Param("@id", id)); }
        public static void QuizRemove(int id) { DbHelper.NonQuery("DELETE FROM Quizzes WHERE QuizID=@id", DbHelper.Param("@id", id)); }
        public static DataTable Questions(int quizId) { return DbHelper.Query("SELECT * FROM Questions WHERE QuizID=@q ORDER BY SortOrder", DbHelper.Param("@q", quizId)); }
        public static DataRow QuestionById(int id) { DataTable dt = DbHelper.Query("SELECT * FROM Questions WHERE QuestionID=@id", DbHelper.Param("@id", id)); return dt.Rows.Count > 0 ? dt.Rows[0] : null; }
        public static int QuestionAdd(int quizId, string text, string type, int marks, int sort) { return System.Convert.ToInt32(DbHelper.Scalar("INSERT INTO Questions(QuizID,QuestionText,QuestionType,Marks,SortOrder) OUTPUT INSERTED.QuestionID VALUES(@q,@t,@ty,@m,@s)", DbHelper.Param("@q", quizId), DbHelper.Param("@t", text), DbHelper.Param("@ty", type), DbHelper.Param("@m", marks), DbHelper.Param("@s", sort))); }
        public static void QuestionEdit(int id, string text, string type, int marks, int sort) { DbHelper.NonQuery("UPDATE Questions SET QuestionText=@t,QuestionType=@ty,Marks=@m,SortOrder=@s WHERE QuestionID=@id", DbHelper.Param("@t", text), DbHelper.Param("@ty", type), DbHelper.Param("@m", marks), DbHelper.Param("@s", sort), DbHelper.Param("@id", id)); }
        public static void QuestionRemove(int id) { DbHelper.NonQuery("DELETE FROM Questions WHERE QuestionID=@id", DbHelper.Param("@id", id)); }
        public static DataTable Options(int questionId) { return DbHelper.Query("SELECT * FROM QuestionOptions WHERE QuestionID=@q ORDER BY SortOrder", DbHelper.Param("@q", questionId)); }
        public static void OptionAdd(int qid, string text, bool correct, int sort) { DbHelper.NonQuery("INSERT INTO QuestionOptions(QuestionID,OptionText,IsCorrect,SortOrder) VALUES(@q,@t,@c,@s)", DbHelper.Param("@q", qid), DbHelper.Param("@t", text), DbHelper.Param("@c", correct), DbHelper.Param("@s", sort)); }
        public static void OptionRemove(int id) { DbHelper.NonQuery("DELETE FROM QuestionOptions WHERE OptionID=@id", DbHelper.Param("@id", id)); }
        public static void OptionSetCorrect(int id, bool c) { DbHelper.NonQuery("UPDATE QuestionOptions SET IsCorrect=@c WHERE OptionID=@id", DbHelper.Param("@c", c), DbHelper.Param("@id", id)); }
        public static int AttemptAdd(int quizId, int userId, int score, int max, decimal percent, bool passed) { return System.Convert.ToInt32(DbHelper.Scalar("INSERT INTO QuizAttempts(QuizID,UserID,Score,MaxScore,[Percent],Passed,AttemptedAt) OUTPUT INSERTED.AttemptID VALUES(@q,@u,@s,@m,@p,@pa,GETUTCDATE())", DbHelper.Param("@q", quizId), DbHelper.Param("@u", userId), DbHelper.Param("@s", score), DbHelper.Param("@m", max), DbHelper.Param("@p", percent), DbHelper.Param("@pa", passed))); }
        public static DataTable AttemptsByUser(int userId) { return DbHelper.Query("SELECT a.*, q.Title AS QuizTitle FROM QuizAttempts a JOIN Quizzes q ON q.QuizID=a.QuizID WHERE a.UserID=@u ORDER BY a.AttemptedAt DESC", DbHelper.Param("@u", userId)); }
        public static DataTable RecentAttempts(int n) { return DbHelper.Query("SELECT TOP (@n) a.*, q.Title AS QuizTitle, u.FullName FROM QuizAttempts a JOIN Quizzes q ON q.QuizID=a.QuizID JOIN Users u ON u.UserID=a.UserID ORDER BY a.AttemptedAt DESC", DbHelper.Param("@n", n)); }
        public static double AvgPercent(int userId) { object o = DbHelper.Scalar("SELECT AVG(CAST([Percent] AS FLOAT)) FROM QuizAttempts WHERE UserID=@u", DbHelper.Param("@u", userId)); return o == null || o == System.DBNull.Value ? 0 : System.Convert.ToDouble(o); }
    }
}
