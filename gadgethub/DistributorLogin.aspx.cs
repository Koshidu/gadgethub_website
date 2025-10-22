using System;
using System.Data.SqlClient;
using data;

namespace gadgethub
{
    public partial class DistributorLogin : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            DatabaseOperations db = new DatabaseOperations();
            string sql = "SELECT DistributorId, Name FROM Distributors WHERE Username=@username AND Password=@password";
            SqlParameter[] parameters = {
                new SqlParameter("@username", username),
                new SqlParameter("@password", password)
            };
            var dr = db.ExecuteQueryWithResults(sql, parameters);
            if (dr.Rows.Count > 0)
            {
                Session["DistributorId"] = dr.Rows[0]["DistributorId"].ToString();
                Session["DistributorName"] = dr.Rows[0]["Name"].ToString();
                Response.Redirect("DistributorDashboard.aspx");
            }
            else
            {
                lblMessage.Text = "Invalid credentials.";
            }
        }
    }
}