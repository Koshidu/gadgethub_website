<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="gadgethub.Default" %>
<!DOCTYPE html>
<html>
<head>
    <title>Gadget Hub - Products</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #F7F7F7;
        }

        .header {
            background-color: #000000;
            color: white;
            padding: 1rem;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .nav-container {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
            color: #FFB22C;
            text-decoration: none;
        }

        .nav-menu {
            display: flex;
            gap: 20px;
            align-items: center;
        }

        .nav-link {
            color: white;
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 4px;
            transition: background-color 0.3s;
        }

        .nav-link:hover {
            background-color: #FFB22C;
        }

        .container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 1rem;
        }

        .welcome-text {
            font-size: 18px;
            color: #000000;
            margin-bottom: 2rem;
        }

        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 2rem;
            margin-top: 2rem;
        }

        .product-card {
            background: white;
            border-radius: 8px;
            padding: 1.5rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }

        .product-card:hover {
            transform: translateY(-5px);
        }

        .product-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 0.5rem;
            color: #000000;
        }

        .product-price {
            color: #F16767;
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 1rem;
        }

        .quantity-input {
            width: 60px;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            margin-bottom: 1rem;
        }

        .add-to-cart-btn {
            background-color: #FFB22C;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            width: 100%;
            font-weight: 600;
            transition: background-color 0.3s;
        }

        .add-to-cart-btn:hover {
            background-color: #f0a420;
        }

        .cart-icon {
            position: relative;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .cart-count {
            background: #F16767;
            color: white;
            border-radius: 50%;
            padding: 2px 6px;
            font-size: 12px;
        }

        .logout-btn {
    float: right;
    margin-top: 0.5rem;
    background-color: #F16767;
    color: white;
    border: none;
    padding: 0.5rem 1rem;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
}

.logout-btn:hover {
    background-color: #d95151;
}

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <div class="nav-container">
                <a href="Default.aspx" class="logo">GADGET HUB</a>
              <div class="nav-menu">
    <a href="Default.aspx" class="nav-link">Products</a>
    <a href="OrderStatus.aspx" class="nav-link">Order Status</a>
    <a href="Cart.aspx" class="nav-link cart-icon">
        🛒 Cart
        <asp:Label runat="server" ID="lblCartCount" CssClass="cart-count" Text="" />
    </a>
    <asp:Label runat="server" ID="lblWelcome" CssClass="nav-link" />
    <asp:Button runat="server" ID="btnLogout" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />
</div>


            </div>
        </div>

        <div class="container">
            <h2>Featured Products</h2>
            <asp:Repeater runat="server" ID="rptProducts">
                <HeaderTemplate>
                    <div class="products-grid">
                </HeaderTemplate>
                <ItemTemplate>
                    <div class="product-card">
                        <div class="product-name"><%# Eval("ProductName") %></div>
                        <div class="product-price">Rs.<%# Eval("Price") %></div>
                        <asp:TextBox runat="server" ID="txtQty" Text="1" CssClass="quantity-input" />
                        <asp:Button runat="server" ID="btnAdd" Text="Add to Cart" 
                            CssClass="add-to-cart-btn"
                            CommandArgument='<%# Eval("ProductId") %>' 
                            OnClick="btnAdd_Click" />
                    </div>
                </ItemTemplate>
                <FooterTemplate>
                    </div>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </form>
</body>
</html>