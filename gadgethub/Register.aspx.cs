using System;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using data;

namespace gadgethub
{
    public partial class Register : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            // Basic required fields check
            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Please fill in both username and password.";
                return;
            }

            // Username validation: only alphanumeric, 4–20 characters
            if (!Regex.IsMatch(username, @"^[a-zA-Z0-9]{4,20}$"))
            {
                lblMessage.Text = "Username must be 4-20 characters long and contain only letters and numbers.";
                return;
            }

            // Password validation: at least 6 characters, 1 uppercase, 1 digit
            if (password.Length < 6 || !Regex.IsMatch(password, @"[A-Z]") || !Regex.IsMatch(password, @"[0-9]"))
            {
                lblMessage.Text = "Password must be at least 6 characters and include an uppercase letter and a number.";
                return;
            }

            DatabaseOperations db = new DatabaseOperations();

            // Check for existing username
            string checkUser = "SELECT COUNT(*) FROM Customers WHERE Username=@username";
            SqlParameter[] checkParams = {
                new SqlParameter("@username", username)
            };

            int count = Convert.ToInt32(db.ExecuteScalar(checkUser, checkParams));
            if (count > 0)
            {
                lblMessage.Text = "Username already exists. Please choose another.";
                return;
            }

            // Insert user (consider hashing password in production)
            string insertSql = "INSERT INTO Customers (Username, Password) VALUES (@username, @password)";
            SqlParameter[] insertParams = {
                new SqlParameter("@username", username),
                new SqlParameter("@password", password) // ⚠ Store hashed in production!
            };

            db.ExecuteNonQuery(insertSql, insertParams);

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Registration successful. <a href='Login.aspx'>Login now</a>";
        }
    }
}
