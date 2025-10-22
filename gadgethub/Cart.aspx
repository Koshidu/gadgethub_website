<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="gadgethub.Cart" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cart</title>
    <style>
        body {
            background-color: #F7F7F7;
            font-family: Arial, sans-serif;
            color: #000000;
            margin: 20px;
        }

        h2 {
            color: #FFB22C;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        th {
            background-color: #FFB22C;
            color: #000000;
            padding: 10px;
            text-align: left;
        }

        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        input[type="text"] {
            width: 40px;
            padding: 6px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .aspNetDisabled {
            background-color: #e0e0e0;
        }

        input[type="submit"], .aspNetButton {
            background-color: #F16767;
            color: #ffffff;
            border: none;
            padding: 8px 16px;
            font-size: 14px;
            margin: 2px;
            cursor: pointer;
            border-radius: 4px;
        }

        input[type="submit"]:hover, .aspNetButton:hover {
            background-color: #d95151;
        }

        #btnPlaceOrder {
            background-color: #FFB22C;
            color: #000000;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            margin-top: 20px;
            cursor: pointer;
            border-radius: 4px;
        }

        #btnPlaceOrder:hover {
            background-color: #e6a821;
        }

        #lblMessage {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Your Cart</h2>
        <asp:Repeater runat="server" ID="rptCart">
            <HeaderTemplate>
                <table>
                    <tr>
                        <th>Item</th>
                        <th>Qty</th>
                        <th>Price</th>
                        <th>Total</th>
                        <th>Edit</th>
                        <th>Remove</th>
                    </tr>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><%# Eval("ProductName") %></td>
                    <td><asp:TextBox runat="server" ID="txtQty" Text='<%# Eval("Quantity") %>' Width="30" /></td>
                    <td>Rs.<%# Eval("Price") %></td>
                    <td>Rs.<%# (Convert.ToInt32(Eval("Price")) * Convert.ToInt32(Eval("Quantity"))) %></td>
                    <td>
                        <asp:Button runat="server" ID="btnUpdate" CssClass="aspNetButton" Text="Update" CommandArgument='<%# Eval("ProductId") %>' OnClick="btnUpdate_Click" />
                    </td>
                    <td>
                        <asp:Button runat="server" ID="btnRemove" CssClass="aspNetButton" Text="Remove" CommandArgument='<%# Eval("ProductId") %>' OnClick="btnRemove_Click" />
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate></table></FooterTemplate>
        </asp:Repeater>
        <br />
        <asp:Button runat="server" ID="btnPlaceOrder" Text="Place Order" OnClick="btnPlaceOrder_Click" />
        <br /><br />
        <asp:Label runat="server" ID="lblMessage" ForeColor="Green" />
    </form>
</body>
</html>
