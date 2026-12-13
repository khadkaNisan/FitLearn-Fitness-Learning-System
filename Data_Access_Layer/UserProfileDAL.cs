using System.Data;

namespace FitLearn.Data_Access_Layer
{
    public static class UserProfileDAL
    {
        public static DataRow GetByUser(int userId)
        {
            DataTable dt = DbHelper.Query("SELECT * FROM UserProfiles WHERE UserID=@u", DbHelper.Param("@u", userId));
            return dt.Rows.Count > 0 ? dt.Rows[0] : null;
        }
        public static void Upsert(int userId, string age, object wt, object ht, string goal, string level)
        {
            int c = System.Convert.ToInt32(DbHelper.Scalar("SELECT COUNT(*) FROM UserProfiles WHERE UserID=@u", DbHelper.Param("@u", userId)));
            if (c == 0)
                DbHelper.NonQuery("INSERT INTO UserProfiles(UserID,AgeRange,WeightKg,HeightCm,FitnessGoal,FitnessLevel,CreatedAt,UpdatedAt) VALUES(@u,@a,@w,@h,@g,@l,GETUTCDATE(),GETUTCDATE())",
                    DbHelper.Param("@u", userId), DbHelper.Param("@a", age), DbHelper.Param("@w", wt), DbHelper.Param("@h", ht), DbHelper.Param("@g", goal), DbHelper.Param("@l", level));
            else
                DbHelper.NonQuery("UPDATE UserProfiles SET AgeRange=@a,WeightKg=@w,HeightCm=@h,FitnessGoal=@g,FitnessLevel=@l,UpdatedAt=GETUTCDATE() WHERE UserID=@u",
                    DbHelper.Param("@u", userId), DbHelper.Param("@a", age), DbHelper.Param("@w", wt), DbHelper.Param("@h", ht), DbHelper.Param("@g", goal), DbHelper.Param("@l", level));
        }
    }
}
