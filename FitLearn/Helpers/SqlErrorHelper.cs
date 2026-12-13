using System;
using System.Data.SqlClient;

namespace FitLearn.Helpers
{
    public static class SqlErrorHelper
    {
        public static string FriendlyMessage(Exception ex)
        {
            SqlException sql = ex as SqlException;
            if (sql != null)
            {
                if (sql.Number == 2627 || sql.Number == 2601) return "That record already exists. Please use a different value.";
                if (sql.Number == 547) return "This record cannot be changed or deleted because other records depend on it.";
                return "A database error occurred. Please try again.";
            }
            if (ex is BLL.ValidationException) return ex.Message;
            return "Something went wrong. Please try again.";
        }
    }
}
