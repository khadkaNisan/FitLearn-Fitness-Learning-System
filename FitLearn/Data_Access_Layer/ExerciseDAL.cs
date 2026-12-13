using System.Data;

namespace FitLearn.Data_Access_Layer
{
    public static class ExerciseDAL
    {
        public static DataTable GetPaged(string keyword, int catId, string difficulty, string target, bool publishedOnly, int page, int size)
        {
            return DbHelper.Query(@"SELECT e.*, c.CategoryName FROM Exercises e JOIN Categories c ON c.CategoryID=e.CategoryID
                WHERE (@k='' OR e.ExerciseName LIKE '%'+@k+'%' OR e.ShortDescription LIKE '%'+@k+'%' OR e.TargetArea LIKE '%'+@k+'%')
                AND (@c=0 OR e.CategoryID=@c) AND (@d='' OR e.DifficultyLevel=@d) AND (@t='' OR e.TargetArea LIKE '%'+@t+'%')
                AND (@p=0 OR e.IsPublished=1) ORDER BY e.ExerciseID DESC OFFSET @o ROWS FETCH NEXT @s ROWS ONLY",
                DbHelper.Param("@k", keyword ?? ""), DbHelper.Param("@c", catId), DbHelper.Param("@d", difficulty ?? ""),
                DbHelper.Param("@t", target ?? ""), DbHelper.Param("@p", publishedOnly ? 1 : 0),
                DbHelper.Param("@o", (page - 1) * size), DbHelper.Param("@s", size));
        }
        public static int GetPagedCount(string keyword, int catId, string difficulty, string target, bool publishedOnly)
        {
            return System.Convert.ToInt32(DbHelper.Scalar(@"SELECT COUNT(*) FROM Exercises e WHERE (@k='' OR e.ExerciseName LIKE '%'+@k+'%' OR e.ShortDescription LIKE '%'+@k+'%')
                AND (@c=0 OR e.CategoryID=@c) AND (@d='' OR e.DifficultyLevel=@d) AND (@t='' OR e.TargetArea LIKE '%'+@t+'%') AND (@p=0 OR e.IsPublished=1)",
                DbHelper.Param("@k", keyword ?? ""), DbHelper.Param("@c", catId), DbHelper.Param("@d", difficulty ?? ""),
                DbHelper.Param("@t", target ?? ""), DbHelper.Param("@p", publishedOnly ? 1 : 0)));
        }
        public static DataRow GetById(int id) { DataTable dt = DbHelper.Query("SELECT e.*, c.CategoryName FROM Exercises e JOIN Categories c ON c.CategoryID=e.CategoryID WHERE e.ExerciseID=@id", DbHelper.Param("@id", id)); return dt.Rows.Count > 0 ? dt.Rows[0] : null; }
        public static DataTable Related(int id, int catId) { return DbHelper.Query("SELECT TOP 4 e.*, c.CategoryName FROM Exercises e JOIN Categories c ON c.CategoryID=e.CategoryID WHERE e.CategoryID=@c AND e.ExerciseID<>@id AND e.IsPublished=1 ORDER BY e.ExerciseID DESC", DbHelper.Param("@c", catId), DbHelper.Param("@id", id)); }
        public static DataTable Featured(int n) { return DbHelper.Query("SELECT TOP (@n) e.*, c.CategoryName FROM Exercises e JOIN Categories c ON c.CategoryID=e.CategoryID WHERE e.IsPublished=1 ORDER BY e.ExerciseID DESC", DbHelper.Param("@n", n)); }
        public static DataTable Recommend(string level, string goal, int n)
        {
            return DbHelper.Query(@"SELECT TOP (@n) e.*, c.CategoryName FROM Exercises e JOIN Categories c ON c.CategoryID=e.CategoryID WHERE e.IsPublished=1
                AND (@l='' OR e.DifficultyLevel=@l OR (@l='Beginner' AND e.DifficultyLevel IN ('Beginner')))
                ORDER BY CASE WHEN (@g='Strength' AND c.CategoryName IN ('Strength','Core','Full Body')) THEN 0 WHEN (@g IN ('Flexibility','Mobility') AND c.CategoryName IN ('Mobility','Flexibility','Core')) THEN 0 WHEN (@g IN ('Endurance','Weight Management') AND c.CategoryName IN ('Cardio','Full Body','Core')) THEN 0 ELSE 1 END, e.ExerciseID",
                DbHelper.Param("@n", n), DbHelper.Param("@l", level ?? ""), DbHelper.Param("@g", goal ?? ""));
        }
        public static int Add(int cat, string name, string shortD, string detail, string diff, string target, string equip, string instr, string safety, string video, string img, bool pub)
        {
            object o = DbHelper.Scalar(@"INSERT INTO Exercises(CategoryID,ExerciseName,ShortDescription,DetailedDescription,DifficultyLevel,TargetArea,Equipment,Instructions,SafetyNotes,VideoUrl,ImagePath,IsPublished,CreatedAt,UpdatedAt)
                OUTPUT INSERTED.ExerciseID VALUES(@c,@n,@s,@d,@l,@t,@e,@i,@sa,@v,@im,@p,GETUTCDATE(),GETUTCDATE())",
                DbHelper.Param("@c", cat), DbHelper.Param("@n", name), DbHelper.Param("@s", shortD), DbHelper.Param("@d", detail),
                DbHelper.Param("@l", diff), DbHelper.Param("@t", target), DbHelper.Param("@e", equip), DbHelper.Param("@i", instr),
                DbHelper.Param("@sa", safety), DbHelper.Param("@v", (object)video ?? System.DBNull.Value), DbHelper.Param("@im", (object)img ?? System.DBNull.Value), DbHelper.Param("@p", pub));
            return System.Convert.ToInt32(o);
        }
        public static void Edit(int id, int cat, string name, string shortD, string detail, string diff, string target, string equip, string instr, string safety, string video, string img, bool pub)
        {
            DbHelper.NonQuery(@"UPDATE Exercises SET CategoryID=@c,ExerciseName=@n,ShortDescription=@s,DetailedDescription=@d,DifficultyLevel=@l,TargetArea=@t,Equipment=@e,Instructions=@i,SafetyNotes=@sa,VideoUrl=@v,ImagePath=ISNULL(@im,ImagePath),IsPublished=@p,UpdatedAt=GETUTCDATE() WHERE ExerciseID=@id",
                DbHelper.Param("@c", cat), DbHelper.Param("@n", name), DbHelper.Param("@s", shortD), DbHelper.Param("@d", detail),
                DbHelper.Param("@l", diff), DbHelper.Param("@t", target), DbHelper.Param("@e", equip), DbHelper.Param("@i", instr),
                DbHelper.Param("@sa", safety), DbHelper.Param("@v", (object)video ?? System.DBNull.Value), DbHelper.Param("@im", (object)img ?? System.DBNull.Value), DbHelper.Param("@p", pub), DbHelper.Param("@id", id));
        }
        public static void Remove(int id) { DbHelper.NonQuery("DELETE FROM Exercises WHERE ExerciseID=@id", DbHelper.Param("@id", id)); }
    }
}
