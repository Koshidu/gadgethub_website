using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using data;

namespace gadgethub
{
    public partial class RespondQuotation : System.Web.UI.Page
    {
        protected int QuotationRequestId;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["DistributorId"] == null)
                Response.Redirect("DistributorLogin.aspx");
            QuotationRequestId = Convert.ToInt32(Request.QueryString["qrid"]);
            if (!IsPostBack)
                BindOrderProducts();
        }

        void BindOrderProducts()
        {
            DatabaseOperations db = new DatabaseOperations();
            var dt = db.ExecuteQueryWithResults(
                "SELECT od.ProductName, od.Quantity FROM OrderDetails od JOIN QuotationRequests qr ON od.OrderId = qr.OrderId WHERE qr.QuotationRequestId=@qrid",
                new SqlParameter[] { new SqlParameter("@qrid", QuotationRequestId) });
            rptProducts.DataSource = dt;
            rptProducts.DataBind();
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            DatabaseOperations db = new DatabaseOperations();
            foreach (RepeaterItem item in rptProducts.Items)
            {
                string productName = ((HiddenField)item.FindControl("hfProductName")).Value;
                int availableStock = int.Parse(((TextBox)item.FindControl("txtStock")).Text);
                int pricePerUnit = int.Parse(((TextBox)item.FindControl("txtPrice")).Text);
                string details = ((TextBox)item.FindControl("txtDetails")).Text;

                string sql = "INSERT INTO DistributorQuotations (QuotationRequestId, ProductName, AvailableStock, PricePerUnit, AdditionalDetails, RespondedDate) VALUES (@qrid, @name, @stock, @price, @details, GETDATE())";
                SqlParameter[] p = {
                    new SqlParameter("@qrid", QuotationRequestId),
                    new SqlParameter("@name", productName),
                    new SqlParameter("@stock", availableStock),
                    new SqlParameter("@price", pricePerUnit),
                    new SqlParameter("@details", details)
                };
                db.ExecuteNonQuery(sql, p);
            }
            // Mark request as responded
            db.ExecuteNonQuery("UPDATE QuotationRequests SET Status='Responded' WHERE QuotationRequestId=@qrid", new SqlParameter[] { new SqlParameter("@qrid", QuotationRequestId) });
            lblMessage.Text = "Quotation sent!";
        }
    }
}