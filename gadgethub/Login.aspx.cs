using System;
using System.Data.SqlClient;
using data;

namespace gadgethub
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            DatabaseOperations db = new DatabaseOperations();
            string sql = "SELECT CustomerId FROM Customers WHERE Username=@username AND Password=@password";
            SqlParameter[] parameters = {
                new SqlParameter("@username", username),
                new SqlParameter("@password", password)
            };
            object result = db.ExecuteScalar(sql, parameters);

            if (result != null)
            {
                Session["CustomerId"] = result.ToString();
                Session["Username"] = username;
                Response.Redirect("Default.aspx");
            }
            else
            {
                lblMessage.Text = "Invalid credentials.";
            }
        }
    }
}