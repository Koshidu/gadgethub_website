using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using data;

namespace gadgethub
{
    public partial class ViewQuotations : System.Web.UI.Page
    {
        protected int orderId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                orderId = Convert.ToInt32(Request.QueryString["orderid"]);
                lblOrderId.Text = orderId.ToString();
                BindQuotations();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear(); // or Session.Abandon() if needed
            Response.Redirect("AdminLogin.aspx");
        }


        void BindQuotations()
        {
            DatabaseOperations db = new DatabaseOperations();
            // For each quotation, check if selected/rejected in OrderDetails
            string sql = @"
                SELECT qr.QuotationRequestId, qr.Distributor, dq.ProductName, dq.AvailableStock, dq.PricePerUnit, dq.AdditionalDetails,
                ISNULL(od.Status,'Pending') as CurrentStatus
                FROM QuotationRequests qr
                JOIN DistributorQuotations dq ON qr.QuotationRequestId = dq.QuotationRequestId
                JOIN OrderDetails od ON od.OrderId = qr.OrderId AND od.ProductName = dq.ProductName
                WHERE qr.OrderId = @oid";
            var dt = db.ExecuteQueryWithResults(sql, new SqlParameter[] {
                new SqlParameter("@oid", orderId)
            });

            rptQuotations.DataSource = dt;
            rptQuotations.DataBind();
        }

        protected void rptQuotations_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string[] args = e.CommandArgument.ToString().Split('|');
            string distributor = args[0];
            string productName = args[1];
            int orderId = Convert.ToInt32(lblOrderId.Text);

            DatabaseOperations db = new DatabaseOperations();

            if (e.CommandName == "SelectSupplier")
            {
                // Set this one as Selected, all others for this product as Rejected
                db.ExecuteNonQuery(
                    "UPDATE OrderDetails SET Supplier=@supplier, Status='Selected' WHERE OrderId=@oid AND ProductName=@product",
                    new SqlParameter[] {
                        new SqlParameter("@supplier", distributor),
                        new SqlParameter("@oid", orderId),
                        new SqlParameter("@product", productName)
                    });

                db.ExecuteNonQuery(
                    @"UPDATE QuotationRequests SET Status='Selected' WHERE OrderId=@oid AND Distributor=@distributor",
                    new SqlParameter[] {
                        new SqlParameter("@oid", orderId),
                        new SqlParameter("@distributor", distributor)
                    });

                // Set all other quotations for this product as Rejected
                db.ExecuteNonQuery(
                    @"UPDATE OrderDetails SET Status='Rejected' WHERE OrderId=@oid AND ProductName=@product AND Supplier<>@supplier",
                    new SqlParameter[] {
                        new SqlParameter("@oid", orderId),
                        new SqlParameter("@product", productName),
                        new SqlParameter("@supplier", distributor)
                    });

                db.ExecuteNonQuery(
                    @"UPDATE QuotationRequests SET Status='Rejected' 
                      WHERE OrderId=@oid AND Distributor<>@distributor",
                    new SqlParameter[] {
                        new SqlParameter("@oid", orderId),
                        new SqlParameter("@distributor", distributor)
                    });
                lblMsg.Text = "Supplier selected for " + productName;
            }
            else if (e.CommandName == "RejectSupplier")
            {
                // Mark this quotation as Rejected
                db.ExecuteNonQuery(
                    "UPDATE OrderDetails SET Status='Rejected' WHERE OrderId=@oid AND ProductName=@product AND Supplier=@supplier",
                    new SqlParameter[] {
                        new SqlParameter("@oid", orderId),
                        new SqlParameter("@product", productName),
                        new SqlParameter("@supplier", distributor)
                    });
                db.ExecuteNonQuery(
                    "UPDATE QuotationRequests SET Status='Rejected' WHERE OrderId=@oid AND Distributor=@distributor",
                    new SqlParameter[] {
                        new SqlParameter("@oid", orderId),
                        new SqlParameter("@distributor", distributor)
                    });
                lblMsg.Text = "Quotation rejected for " + productName;
            }

            BindQuotations();
        }
    }
}