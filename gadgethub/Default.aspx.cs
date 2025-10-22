using System;
using System.Collections.Generic;

namespace gadgethub
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["CustomerId"] == null)
                Response.Redirect("Login.aspx");

            lblWelcome.Text = "Hello, " + Session["Username"];

            if (!IsPostBack)
            {
                // Hardcoded 5 products
                var products = new List<dynamic> {
                    new { ProductId=1, ProductName="Smartphone Pro", Price=700 },
                    new { ProductId=2, ProductName="Wireless Earbuds", Price=120 },
                    new { ProductId=3, ProductName="Smart Watch", Price=250 },
                    new { ProductId=4, ProductName="Bluetooth Speaker", Price=80 },
                    new { ProductId=5, ProductName="Gaming Console", Price=400 }
                };
                rptProducts.DataSource = products;
                rptProducts.DataBind();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear(); // or Session.Abandon();
            Response.Redirect("Login.aspx"); // adjust if your login page has a different name
        }



        protected void btnAdd_Click(object sender, EventArgs e)
        {
            var btn = (System.Web.UI.WebControls.Button)sender;
            var item = ((System.Web.UI.WebControls.RepeaterItem)btn.NamingContainer);
            int prodId = Convert.ToInt32(btn.CommandArgument);
            string name = ((System.Web.UI.WebControls.Label)item.FindControl("lblName"))?.Text ?? "";
            int qty = 1;
            int price = 0;
            var txtQty = (System.Web.UI.WebControls.TextBox)item.FindControl("txtQty");
            if (txtQty != null) int.TryParse(txtQty.Text, out qty);

            // Hardcoded product names/prices for cart
            switch (prodId)
            {
                case 1: name = "Smartphone Pro"; price = 700; break;
                case 2: name = "Wireless Earbuds"; price = 120; break;
                case 3: name = "Smart Watch"; price = 250; break;
                case 4: name = "Bluetooth Speaker"; price = 80; break;
                case 5: name = "Gaming Console"; price = 400; break;
            }

            var cart = Session["Cart"] as List<dynamic> ?? new List<dynamic>();
            var existing = cart.Find(x => x.ProductId == prodId);
            if (existing != null)
            {
                existing.Quantity += qty;
            }
            else
            {
                cart.Add(new { ProductId = prodId, ProductName = name, Price = price, Quantity = qty });
            }
            Session["Cart"] = cart;
        }
    }
}