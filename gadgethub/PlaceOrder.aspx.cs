using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using data;

namespace gadgethub
{
    public partial class PlaceOrder : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["CustomerId"] == null)
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
            {
                var cart = Session["Cart"] as List<dynamic>;
                rptOrder.DataSource = cart;
                rptOrder.DataBind();
            }
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            var cart = Session["Cart"] as List<dynamic>;
            if (cart == null || cart.Count == 0)
            {
                lblMessage.Text = "Cart is empty!";
                return;
            }
            int customerId = int.Parse(Session["CustomerId"].ToString());

            DatabaseOperations db = new DatabaseOperations();
            string insertOrder = "INSERT INTO Orders (CustomerId, OrderDate) OUTPUT INSERTED.OrderId VALUES (@cid, GETDATE())";
            SqlParameter[] pOrder = { new SqlParameter("@cid", customerId) };
            int orderId = Convert.ToInt32(db.ExecuteScalar(insertOrder, pOrder));

            foreach (var item in cart)
            {
                string insertDetail = "INSERT INTO OrderDetails (OrderId, ProductName, Quantity, Price) VALUES (@oid, @name, @qty, @price)";
                SqlParameter[] pDetail = {
                    new SqlParameter("@oid", orderId),
                    new SqlParameter("@name", item.ProductName),
                    new SqlParameter("@qty", item.Quantity),
                    new SqlParameter("@price", item.Price)
                };
                db.ExecuteNonQuery(insertDetail, pDetail);
            }
            Session["Cart"] = null;
            lblMessage.Text = "Order placed! Your Order Number is " + orderId;
        }
    }
}