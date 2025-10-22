<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PlaceOrder.aspx.cs" Inherits="gadgethub.PlaceOrder" %>
<!DOCTYPE html>
<html>
<head>
    <title>Place Order</title>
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

        #btnConfirm {
            background-color: #F16767;
            color: #ffffff;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            margin-top: 20px;
            cursor: pointer;
            border-radius: 4px;
        }

        #btnConfirm:hover {
            background-color: #d95151;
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
        <h2>Order Summary</h2>
        <asp:Repeater runat="server" ID="rptOrder">
            <HeaderTemplate>
                <table>
                    <tr>
                        <th>Item</th>
                        <th>Qty</th>
                        <th>Price</th>
                        <th>Total</th>
                    </tr>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><%# Eval("ProductName") %></td>
                    <td><%# Eval("Quantity") %></td>
                    <td>Rs.<%# Eval("Price") %></td>
                    <td>Rs.<%# (Convert.ToInt32(Eval("Price")) * Convert.ToInt32(Eval("Quantity"))) %></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate></table></FooterTemplate>
        </asp:Repeater>
        <br />
        <asp:Button runat="server" ID="btnConfirm" Text="Confirm Order" OnClick="btnConfirm_Click" />
        <br /><br />
        <asp:Label runat="server" ID="lblMessage" ForeColor="Green" />
    </form>
</body>
</html>
