using System;
using System.Web.UI;

namespace gadgethub
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        // Hardcoded admin credentials
        private const string ADMIN_USERNAME = "admin";
        private const string ADMIN_PASSWORD = "admin123";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Clear any existing error messages on page load
            if (!IsPostBack)
            {
                lblMessage.Text = "";
                lblMessage.Visible = false;
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                // Get the entered credentials
                string enteredUsername = txtUsername.Text.Trim();
                string enteredPassword = txtPassword.Text.Trim();

                // Validate input fields
                if (string.IsNullOrEmpty(enteredUsername) || string.IsNullOrEmpty(enteredPassword))
                {
                    ShowErrorMessage("Please enter both username and password.");
                    return;
                }

                // Check credentials against hardcoded values
                if (enteredUsername.Equals(ADMIN_USERNAME, StringComparison.Ordinal) &&
                    enteredPassword.Equals(ADMIN_PASSWORD, StringComparison.Ordinal))
                {
                    // Successful login
                    ShowSuccessMessage("Login successful! Redirecting to admin panel...");

                    // Store admin session (optional - for maintaining login state)
                    Session["AdminLoggedIn"] = true;
                    Session["AdminUsername"] = ADMIN_USERNAME;
                    Session["LoginTime"] = DateTime.Now;

                    // Add a small delay for user to see success message, then redirect
                    Response.AddHeader("REFRESH", "2;URL=AdminOrders.aspx");
                }
                else
                {
                    // Invalid credentials
                    ShowErrorMessage("Invalid username or password. Access denied.");

                    // Clear the password field for security
                    txtPassword.Text = "";

                    // Log failed login attempt (in a real application, you might want to log this)
                    LogFailedLoginAttempt(enteredUsername);
                }
            }
            catch (Exception ex)
            {
                // Handle any unexpected errors
                ShowErrorMessage("An error occurred during login. Please try again.");

                // In a production environment, you would log this error
                // LogError(ex);
            }
        }

        /// <summary>
        /// Display error message to user
        /// </summary>
        /// <param name="message">Error message to display</param>
        private void ShowErrorMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "error-message";
            lblMessage.Visible = true;
        }

        /// <summary>
        /// Display success message to user
        /// </summary>
        /// <param name="message">Success message to display</param>
        private void ShowSuccessMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "success-message";
            lblMessage.Visible = true;
        }

        /// <summary>
        /// Log failed login attempts for security monitoring
        /// </summary>
        /// <param name="attemptedUsername">The username that was attempted</param>
        private void LogFailedLoginAttempt(string attemptedUsername)
        {
            // In a real application, you would log this to a database or file
            // For this example, we'll just store it in session for demonstration

            string logEntry = $"Failed admin login attempt - Username: {attemptedUsername}, Time: {DateTime.Now}, IP: {GetUserIP()}";

            // You could store this in:
            // - Database table for audit logs
            // - Text file
            // - Windows Event Log
            // - Application logging framework

            // For demonstration, store in session
            if (Session["FailedLoginAttempts"] == null)
            {
                Session["FailedLoginAttempts"] = logEntry;
            }
            else
            {
                Session["FailedLoginAttempts"] += Environment.NewLine + logEntry;
            }
        }

        /// <summary>
        /// Get the user's IP address for logging purposes
        /// </summary>
        /// <returns>User's IP address</returns>
        private string GetUserIP()
        {
            string ipAddress = "";

            try
            {
                // Check for IP address in various headers (useful if behind proxy/load balancer)
                ipAddress = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];

                if (string.IsNullOrEmpty(ipAddress) || ipAddress.ToLower() == "unknown")
                {
                    ipAddress = Request.ServerVariables["HTTP_X_REAL_IP"];
                }

                if (string.IsNullOrEmpty(ipAddress) || ipAddress.ToLower() == "unknown")
                {
                    ipAddress = Request.ServerVariables["REMOTE_ADDR"];
                }

                // Handle comma-separated IPs (when behind multiple proxies)
                if (!string.IsNullOrEmpty(ipAddress) && ipAddress.Contains(","))
                {
                    ipAddress = ipAddress.Split(',')[0].Trim();
                }
            }
            catch
            {
                ipAddress = "Unknown";
            }

            return ipAddress;
        }

        /// <summary>
        /// Check if admin is already logged in (useful for other pages)
        /// </summary>
        /// <returns>True if admin is logged in</returns>
        public static bool IsAdminLoggedIn()
        {
            return System.Web.HttpContext.Current.Session["AdminLoggedIn"] != null &&
                   (bool)System.Web.HttpContext.Current.Session["AdminLoggedIn"];
        }

        /// <summary>
        /// Get the logged-in admin's username
        /// </summary>
        /// <returns>Admin username or empty string if not logged in</returns>
        public static string GetLoggedInAdmin()
        {
            if (IsAdminLoggedIn())
            {
                return System.Web.HttpContext.Current.Session["AdminUsername"]?.ToString() ?? "";
            }
            return "";
        }

        /// <summary>
        /// Logout admin (clear session)
        /// </summary>
        public static void LogoutAdmin()
        {
            var context = System.Web.HttpContext.Current;
            if (context != null && context.Session != null)
            {
                context.Session["AdminLoggedIn"] = null;
                context.Session["AdminUsername"] = null;
                context.Session["LoginTime"] = null;
                context.Session.Abandon();
            }
        }
    }
}