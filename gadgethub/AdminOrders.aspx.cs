using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using data;

namespace gadgethub
{
    public partial class AdminOrders : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                BindOrders();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear(); // or Session.Abandon() if needed
            Response.Redirect("AdminLogin.aspx");
        }


        protected void btnRequestQuotation_Click(object sender, EventArgs e)
        {
            var btn = (Button)sender;
            int orderId = Convert.ToInt32(btn.CommandArgument);
            string[] distributors = { "TechWorld", "ElectroCom", "Gadget Central" };
            DatabaseOperations db = new DatabaseOperations();

            // Prevent duplicate requests
            string checkSql = "SELECT COUNT(*) FROM QuotationRequests WHERE OrderId=@oid";
            int count = Convert.ToInt32(db.ExecuteScalar(checkSql, new SqlParameter[] { new SqlParameter("@oid", orderId) }));
            if (count == 0)
            {
                foreach (string distributor in distributors)
                {
                    string sql = "INSERT INTO QuotationRequests (OrderId, Distributor, RequestedDate, Status) VALUES (@oid, @dis, GETDATE(), 'Pending')";
                    SqlParameter[] p = {
                        new SqlParameter("@oid", orderId),
                        new SqlParameter("@dis", distributor)
                    };
                    db.ExecuteNonQuery(sql, p);
                }
                // Update order status to "QuotationRequested"
                string updateOrder = "UPDATE Orders SET Status='QuotationRequested' WHERE OrderId=@oid";
                db.ExecuteNonQuery(updateOrder, new SqlParameter[] { new SqlParameter("@oid", orderId) });
            }
            // Reload orders
            BindOrders();
        }

        // Handler for nested repeater to set ETA
        // Modify the existing rptDetails_ItemCommand method
        protected void rptDetails_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "SetEta")
            {
                string[] args = e.CommandArgument.ToString().Split('|');
                int orderId = int.Parse(args[0]);
                string productName = args[1];
                string eta = ((TextBox)e.Item.FindControl("txtEta")).Text;

                if (string.IsNullOrEmpty(eta))
                {
                    lblMsg.Text = "Please select a date first";
                    return;
                }

                try
                {
                    DateTime etaDate = DateTime.Parse(eta);
                    if (etaDate < DateTime.Today)
                    {
                        lblMsg.Text = "ETA cannot be in the past";
                        return;
                    }

                    DatabaseOperations db = new DatabaseOperations();
                    db.ExecuteNonQuery(
                        "UPDATE OrderDetails SET EstimatedDeliveryDate=@eta WHERE OrderId=@oid AND ProductName=@product",
                        new SqlParameter[] {
                    new SqlParameter("@eta", etaDate),
                    new SqlParameter("@oid", orderId),
                    new SqlParameter("@product", productName)
                        });

                    lblMsg.Text = $"ETA set for {productName} in Order {orderId}";
                    BindOrders();
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Invalid date format";
                }
            }
        }

        protected void calEta_SelectionChanged(object sender, EventArgs e)
        {
            Calendar calendar = (Calendar)sender;
            RepeaterItem item = (RepeaterItem)calendar.NamingContainer;
            TextBox txtEta = (TextBox)item.FindControl("txtEta");
            txtEta.Text = calendar.SelectedDate.ToString("yyyy-MM-dd");
            calendar.Visible = false;
        }

        void BindOrders()
        {
            DatabaseOperations db = new DatabaseOperations();
            string sql = "SELECT o.OrderId, c.Username, o.OrderDate, ISNULL(o.Status, 'New') as Status FROM Orders o JOIN Customers c ON o.CustomerId = c.CustomerId";
            DataTable dt = db.ExecuteQueryWithResults(sql);

            var orders = new List<dynamic>();
            foreach (DataRow row in dt.Rows)
            {
                int oid = (int)row["OrderId"];
                string detailSql = "SELECT * FROM OrderDetails WHERE OrderId=@oid";
                SqlParameter[] p = { new SqlParameter("@oid", oid) };
                DataTable dtDetails = db.ExecuteQueryWithResults(detailSql, p);

                var details = new List<dynamic>();
                foreach (DataRow d in dtDetails.Rows)
                {
                    details.Add(new
                    {
                        OrderId = oid,
                        ProductName = d["ProductName"].ToString(),
                        Quantity = (int)d["Quantity"],
                        Price = (int)d["Price"],
                        Supplier = d.Table.Columns.Contains("Supplier") ? d["Supplier"].ToString() : "",
                        Status = d.Table.Columns.Contains("Status") ? d["Status"].ToString() : "",
                        EstimatedDeliveryDate = d.Table.Columns.Contains("EstimatedDeliveryDate") && d["EstimatedDeliveryDate"] != DBNull.Value
                            ? Convert.ToDateTime(d["EstimatedDeliveryDate"]).ToString("yyyy-MM-dd")
                            : ""
                    });
                }
                orders.Add(new
                {
                    OrderId = oid,
                    Username = row["Username"].ToString(),
                    OrderDate = Convert.ToDateTime(row["OrderDate"]).ToString("yyyy-MM-dd"),
                    Status = row["Status"].ToString(),
                    Details = details
                });
            }
            rptOrders.DataSource = orders;
            rptOrders.DataBind();
        }
    }
}