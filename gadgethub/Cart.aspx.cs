using System;
using System.Collections.Generic;

namespace gadgethub
{
    public partial class Cart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["CustomerId"] == null)
                Response.Redirect("Login.aspx");

            if (!IsPostBack)
                BindCart();
        }

        void BindCart()
        {
            var cart = Session["Cart"] as List<dynamic> ?? new List<dynamic>();
            rptCart.DataSource = cart;
            rptCart.DataBind();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            var btn = (System.Web.UI.WebControls.Button)sender;
            var item = (System.Web.UI.WebControls.RepeaterItem)btn.NamingContainer;
            int prodId = Convert.ToInt32(btn.CommandArgument);
            var txtQty = (System.Web.UI.WebControls.TextBox)item.FindControl("txtQty");
            int qty = int.Parse(txtQty.Text);

            var cart = Session["Cart"] as List<dynamic>;
            var existing = cart.Find(x => x.ProductId == prodId);
            if (existing != null)
                existing.Quantity = qty;
            Session["Cart"] = cart;
            BindCart();
        }

        protected void btnRemove_Click(object sender, EventArgs e)
        {
            var btn = (System.Web.UI.WebControls.Button)sender;
            int prodId = Convert.ToInt32(btn.CommandArgument);

            var cart = Session["Cart"] as List<dynamic>;
            cart.RemoveAll(x => x.ProductId == prodId);
            Session["Cart"] = cart;
            BindCart();
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            if (Session["Cart"] == null)
            {
                lblMessage.Text = "Cart is empty!";
                return;
            }
            Response.Redirect("PlaceOrder.aspx");
        }
    }
}