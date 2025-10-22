using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;

namespace data
{
    public class DatabaseOperations
    {
        private readonly string connectionString = "Server=(localdb)\\ProjectModels; Database=gadgethub; Trusted_Connection=True";

        public int ExecuteNonQuery(string sql, SqlParameter[] parameters = null)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlCommand com = new SqlCommand(sql, con);
                if (parameters != null)
                {
                    com.Parameters.AddRange(parameters);
                }

                con.Open();
                return com.ExecuteNonQuery();
            }
        }

        public DataTable ExecuteQueryWithResults(string sql, SqlParameter[] parameters = null)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlCommand com = new SqlCommand(sql, con);
                if (parameters != null)
                {
                    com.Parameters.AddRange(parameters);
                }

                SqlDataAdapter adapter = new SqlDataAdapter(com);
                DataTable dt = new DataTable();

                adapter.Fill(dt);
                return dt;
            }
        }

        public object ExecuteScalar(string sql, SqlParameter[] parameters = null)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlCommand com = new SqlCommand(sql, con);
                if (parameters != null)
                {
                    com.Parameters.AddRange(parameters);
                }
                con.Open();
                return com.ExecuteScalar();
            }
        }
    }
}