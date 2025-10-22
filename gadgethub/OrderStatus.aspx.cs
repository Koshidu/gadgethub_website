using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using data;

namespace gadgethub
{
    public partial class OrderStatus : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["CustomerId"] == null)
                Response.Redirect("Login.aspx");
            if (!IsPostBack)
                BindOrders();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear(); // or Session.Abandon();
            Response.Redirect("Login.aspx"); // adjust if your login page has a different name
        }


        void BindOrders()
        {
            int customerId = int.Parse(Session["CustomerId"].ToString());
            DatabaseOperations db = new DatabaseOperations();
            string sql = "SELECT OrderId, OrderDate, ISNULL(Status, 'Processing') as Status FROM Orders WHERE CustomerId=@cid";
            var dt = db.ExecuteQueryWithResults(sql, new SqlParameter[] { new SqlParameter("@cid", customerId) });

            // Add ProductList column dynamically
            dt.Columns.Add("ProductList", typeof(string));

            foreach (DataRow row in dt.Rows)
            {
                int oid = (int)row["OrderId"];
                var dtDetails = db.ExecuteQueryWithResults(
                    "SELECT ProductName, Quantity, ISNULL(Supplier,'-') as Supplier, ISNULL(Status,'Pending') as Status, " +
                    "ISNULL(CONVERT(VARCHAR(10),EstimatedDeliveryDate,120),'N/A') as EstimatedDeliveryDate " +
                    "FROM OrderDetails WHERE OrderId=@oid",
                    new SqlParameter[] { new SqlParameter("@oid", oid) }
                );
                StringBuilder sb = new StringBuilder();
                foreach (DataRow dr in dtDetails.Rows)
                {
                    sb.Append("<li>");
                    sb.Append(dr["ProductName"] + " (Qty: " + dr["Quantity"] + ")");
                    sb.Append(" - Supplier: " + dr["Supplier"]);
                    sb.Append(" - Status: " + dr["Status"]);
                    sb.Append(" - ETA: " + dr["EstimatedDeliveryDate"]);
                    sb.Append("</li>");
                }
                row["ProductList"] = sb.ToString();
            }
            rptOrders.DataSource = dt;
            rptOrders.DataBind();
        }
    }
}