using System;
using System.IO;
using System.Web;

namespace FitLearn.Helpers
{
    public static class ErrorLogger
    {
        private static readonly object _lock = new object();
        public static void Log(Exception ex)
        {
            try
            {
                string dir = HttpContext.Current != null
                    ? HttpContext.Current.Server.MapPath("~/App_Data")
                    : AppDomain.CurrentDomain.BaseDirectory;
                lock (_lock)
                {
                    File.AppendAllText(Path.Combine(dir, "error.log"),
                        DateTime.UtcNow.ToString("u") + " " + ex.GetType().Name + ": " + ex.Message + Environment.NewLine + ex.StackTrace + Environment.NewLine);
                }
            }
            catch { }
        }
        public static void LogMessage(string message)
        {
            try
            {
                string dir = HttpContext.Current != null
                    ? HttpContext.Current.Server.MapPath("~/App_Data")
                    : AppDomain.CurrentDomain.BaseDirectory;
                lock (_lock) File.AppendAllText(Path.Combine(dir, "error.log"), DateTime.UtcNow.ToString("u") + " " + message + Environment.NewLine);
            }
            catch { }
        }
    }
}
