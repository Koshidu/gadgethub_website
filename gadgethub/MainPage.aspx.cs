using System;
using System.Web.UI;

namespace GadgetHub
{
    public partial class MainPage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Any initialization logic can go here
            if (!IsPostBack)
            {
                // Set page title dynamically if needed
                Page.Title = "GadgetHub - Your Technology Partner";

                // You can add any welcome message or session checks here
                // For example, check if user is already logged in and redirect accordingly
                CheckExistingSession();
            }
        }

        protected void btnCustomerLogin_Click(object sender, EventArgs e)
        {
            try
            {
                // Redirect to Customer Login Page
                Response.Redirect("Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                // Log error and show user-friendly message
                LogError("Customer Login Redirect", ex);
                ShowErrorMessage("Unable to navigate to Customer Login. Please try again.");
            }
        }

        protected void btnDistributorLogin_Click(object sender, EventArgs e)
        {
            try
            {
                // Redirect to Distributor Login Page
                Response.Redirect("DistributorLogin.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                // Log error and show user-friendly message
                LogError("Distributor Login Redirect", ex);
                ShowErrorMessage("Unable to navigate to Distributor Login. Please try again.");
            }
        }

        protected void btnAdminLogin_Click(object sender, EventArgs e)
        {
            try
            {
                // Redirect to Admin Login Page
                Response.Redirect("AdminLogin.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                // Log error and show user-friendly message
                LogError("Admin Login Redirect", ex);
                ShowErrorMessage("Unable to navigate to Admin Login. Please try again.");
            }
        }

        #region Helper Methods

        /// <summary>
        /// Check if user already has an active session and redirect accordingly
        /// </summary>
        private void CheckExistingSession()
        {
            try
            {
                // Check if user is already logged in
                if (Session["UserType"] != null && Session["UserId"] != null)
                {
                    string userType = Session["UserType"].ToString().ToLower();

                    switch (userType)
                    {
                        case "customer":
                            Response.Redirect("CustomerDashboard.aspx", false);
                            break;
                        case "distributor":
                            Response.Redirect("DistributorDashboard.aspx", false);
                            break;
                        case "admin":
                            Response.Redirect("AdminDashboard.aspx", false);
                            break;
                        default:
                            // Clear invalid session
                            Session.Clear();
                            Session.Abandon();
                            break;
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error but don't show to user as this is background check
                LogError("Session Check", ex);

                // Clear potentially corrupted session
                Session.Clear();
                Session.Abandon();
            }
        }

        /// <summary>
        /// Log errors for debugging and monitoring
        /// </summary>
        /// <param name="action">The action being performed when error occurred</param>
        /// <param name="ex">The exception details</param>
        private void LogError(string action, Exception ex)
        {
            try
            {
                // You can implement your preferred logging mechanism here
                // Examples: Write to Event Log, Database, File, or Third-party logging service

                string errorMessage = $"[{DateTime.Now:yyyy-MM-dd HH:mm:ss}] " +
                                     $"Action: {action} | " +
                                     $"Error: {ex.Message} | " +
                                     $"Stack Trace: {ex.StackTrace}";

                // For now, we'll use System.Diagnostics.Debug for development
                System.Diagnostics.Debug.WriteLine($"GadgetHub Error - {errorMessage}");

                // In production, you might want to use:
                // - System.Diagnostics.EventLog.WriteEntry() for Windows Event Log
                // - File logging using StreamWriter
                // - Database logging
                // - Third-party services like NLog, Serilog, etc.
            }
            catch
            {
                // Suppress logging errors to prevent cascading failures
            }
        }

        /// <summary>
        /// Display error message to user using client-side alert
        /// In production, you might want to use a more sophisticated notification system
        /// </summary>
        /// <param name="message">Error message to display</param>
        private void ShowErrorMessage(string message)
        {
            try
            {
                string script = $"alert('{message.Replace("'", "\\'")}');";
                ClientScript.RegisterStartupScript(this.GetType(), "ErrorAlert", script, true);
            }
            catch
            {
                // If even showing error message fails, we'll suppress it
                // to prevent further cascading errors
            }
        }

        #endregion

        #region Page Event Handlers

        /// <summary>
        /// Handle any unhandled errors on the page
        /// </summary>
        protected override void OnError(EventArgs e)
        {
            Exception ex = Server.GetLastError();
            if (ex != null)
            {
                LogError("Page Error", ex);
                Server.ClearError();

                // Redirect to a generic error page or show friendly message
                ShowErrorMessage("An unexpected error occurred. Please refresh the page and try again.");
            }

            base.OnError(e);
        }

        /// <summary>
        /// Clean up resources when page is unloaded
        /// </summary>
        protected override void OnUnload(EventArgs e)
        {
            // Clean up any resources if needed
            base.OnUnload(e);
        }

        #endregion
    }
}