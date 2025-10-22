using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using data;

namespace gadgethub
{
    public partial class DistributorDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["DistributorId"] == null)
                Response.Redirect("DistributorLogin.aspx");
            lblDistributorName.Text = Session["DistributorName"].ToString();
            if (!IsPostBack)
            {
                BindRequests();
                BindAssignedOrders();
            }
        }


        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear(); // or Session.Abandon();
            Response.Redirect("DistributorLogin.aspx"); 
        }


        void BindRequests()
        {
            string distributor = Session["DistributorName"].ToString();
            DatabaseOperations db = new DatabaseOperations();
            string sql = "SELECT qr.QuotationRequestId, qr.OrderId FROM QuotationRequests qr WHERE qr.Distributor=@dis AND qr.Status='Pending'";
            var dt = db.ExecuteQueryWithResults(sql, new SqlParameter[] { new SqlParameter("@dis", distributor) });

            // Add ProductList column dynamically
            dt.Columns.Add("ProductList", typeof(string));

            foreach (DataRow row in dt.Rows)
            {
                int oid = (int)row["OrderId"];
                var dtDetails = db.ExecuteQueryWithResults("SELECT ProductName, Quantity FROM OrderDetails WHERE OrderId=@oid", new SqlParameter[] { new SqlParameter("@oid", oid) });
                StringBuilder sb = new StringBuilder();
                foreach (DataRow dr in dtDetails.Rows)
                    sb.Append(dr["ProductName"] + " (Qty: " + dr["Quantity"] + ")<br />");
                row["ProductList"] = sb.ToString();
            }
            rptRequests.DataSource = dt;
            rptRequests.DataBind();
        }

        void BindAssignedOrders()
        {
            string distributor = Session["DistributorName"].ToString();
            DatabaseOperations db = new DatabaseOperations();
            string sql = @"SELECT o.OrderId, od.ProductName, od.Quantity, ISNULL(od.Status,'Assigned') as Status
                           FROM OrderDetails od
                           JOIN Orders o ON od.OrderId = o.OrderId
                           WHERE od.Supplier = @supplier";
            var dt = db.ExecuteQueryWithResults(sql, new SqlParameter[] { new SqlParameter("@supplier", distributor) });
            rptAssignedOrders.DataSource = dt;
            rptAssignedOrders.DataBind();
        }

        protected void rptAssignedOrders_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ConfirmOrder")
            {
                string[] args = e.CommandArgument.ToString().Split('|');
                int orderId = int.Parse(args[0]);
                string productName = args[1];

                DatabaseOperations db = new DatabaseOperations();
                db.ExecuteNonQuery("UPDATE OrderDetails SET Status='Confirmed' WHERE OrderId=@oid AND ProductName=@product",
                    new SqlParameter[] {
                        new SqlParameter("@oid", orderId),
                        new SqlParameter("@product", productName)
                    });

                // Optionally check if this was the last item to confirm for the order and update Orders table, plus notify admin/customer
                var dt = db.ExecuteQueryWithResults("SELECT COUNT(*) FROM OrderDetails WHERE OrderId=@oid AND (Status IS NULL OR Status<>'Confirmed')", new SqlParameter[] { new SqlParameter("@oid", orderId) });
                if (Convert.ToInt32(dt.Rows[0][0]) == 0)
                {
                    db.ExecuteNonQuery("UPDATE Orders SET Status='Confirmed' WHERE OrderId=@oid", new SqlParameter[] { new SqlParameter("@oid", orderId) });
                }

                lblMessage.Text = "Order confirmed.";
                BindAssignedOrders();
            }
        }
    }
}