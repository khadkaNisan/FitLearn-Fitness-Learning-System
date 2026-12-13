using System.Data;

namespace FitLearn.Data_Access_Layer
{
    public static class CategoryDAL
    {
        public static DataTable GetAll(bool onlyActive)
        {
            if (onlyActive) return DbHelper.Query("SELECT * FROM Categories WHERE IsActive=1 ORDER BY CategoryName");
            return DbHelper.Query("SELECT * FROM Categories ORDER BY CategoryName");
        }
        public static DataRow GetById(int id) { DataTable dt = DbHelper.Query("SELECT * FROM Categories WHERE CategoryID=@id", DbHelper.Param("@id", id)); return dt.Rows.Count > 0 ? dt.Rows[0] : null; }
        public static void Add(string name, string desc, bool active) { DbHelper.NonQuery("INSERT INTO Categories(CategoryName,Description,IsActive) VALUES(@n,@d,@a)", DbHelper.Param("@n", name), DbHelper.Param("@d", (object)desc ?? System.DBNull.Value), DbHelper.Param("@a", active)); }
        public static void Edit(int id, string name, string desc, bool active) { DbHelper.NonQuery("UPDATE Categories SET CategoryName=@n,Description=@d,IsActive=@a WHERE CategoryID=@id", DbHelper.Param("@n", name), DbHelper.Param("@d", (object)desc ?? System.DBNull.Value), DbHelper.Param("@a", active), DbHelper.Param("@id", id)); }
        public static void Remove(int id) { DbHelper.NonQuery("DELETE FROM Categories WHERE CategoryID=@id", DbHelper.Param("@id", id)); }
    }
}
