using System;
using System.Web;

namespace FitLearn
{
    public class Global : HttpApplication
    {
        protected void Application_Start(object sender, EventArgs e)
        {
        }

        protected void Application_Error(object sender, EventArgs e)
        {
            Exception ex = Server.GetLastError();
            // Response.Redirect throws ThreadAbortException by design; not an error.
            while (ex != null)
            {
                if (ex is System.Threading.ThreadAbortException) return;
                if (ex is HttpException http && (http.GetHttpCode() == 302 || http.GetHttpCode() == 301)) return;
                ex = ex.InnerException;
            }
            ex = Server.GetLastError();
            if (ex != null)
            {
                try { Helpers.ErrorLogger.Log(ex); } catch { }
            }
        }

        protected void Application_BeginRequest(object sender, EventArgs e)
        {
            // Canonical root: redirect / to public home
            string path = Request.AppRelativeCurrentExecutionFilePath ?? "";
            if (path.Equals("~/", StringComparison.OrdinalIgnoreCase) || path.Equals("~/default.aspx", StringComparison.OrdinalIgnoreCase))
            {
                Context.RewritePath("~/Pages/Default.aspx");
            }
        }
    }
}
