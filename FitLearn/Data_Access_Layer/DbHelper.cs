using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace FitLearn.Data_Access_Layer
{
    public static class DbHelper
    {
        public static string ConnectionString
        {
            get { return ConfigurationManager.ConnectionStrings["FitLearnDB"].ConnectionString; }
        }
        public static SqlConnection GetConnection()
        {
            return new SqlConnection(ConnectionString);
        }
        public static SqlParameter Param(string name, object value)
        {
            return new SqlParameter(name, value ?? DBNull.Value);
        }
        public static DataTable Query(string sql, params SqlParameter[] parameters)
        {
            using (SqlConnection cn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, cn))
            {
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                using (SqlDataAdapter da = new SqlDataAdapter(cmd)) { DataTable dt = new DataTable(); da.Fill(dt); return dt; }
            }
        }
        public static object Scalar(string sql, params SqlParameter[] parameters)
        {
            using (SqlConnection cn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, cn))
            {
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                cn.Open(); return cmd.ExecuteScalar();
            }
        }
        public static int NonQuery(string sql, params SqlParameter[] parameters)
        {
            using (SqlConnection cn = GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, cn))
            {
                if (parameters != null) cmd.Parameters.AddRange(parameters);
                cn.Open(); return cmd.ExecuteNonQuery();
            }
        }
        public static string GetStr(object o) { return o == null || o == DBNull.Value ? null : Convert.ToString(o); }
        public static string GetStrReq(object o) { return o == null || o == DBNull.Value ? "" : Convert.ToString(o); }
        public static int GetInt(object o) { return o == null || o == DBNull.Value ? 0 : Convert.ToInt32(o); }
        public static int? GetNInt(object o) { return o == null || o == DBNull.Value ? (int?)null : Convert.ToInt32(o); }
        public static bool GetBool(object o) { return o != null && o != DBNull.Value && Convert.ToBoolean(o); }
        public static DateTime GetDate(object o) { return o == null || o == DBNull.Value ? DateTime.MinValue : Convert.ToDateTime(o); }
        public static DateTime? GetNDate(object o) { return o == null || o == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(o); }
        public static decimal? GetNDec(object o) { return o == null || o == DBNull.Value ? (decimal?)null : Convert.ToDecimal(o); }
    }
}
