<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OrderStatus.aspx.cs" Inherits="gadgethub.OrderStatus" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your Orders - Status</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #F7F7F7;
            color: #000000;
            line-height: 1.6;
        }

        .header {
            background-color: #000000;
            color: white;
            padding: 1.5rem;
            margin-bottom: 2rem;
        }

        .header h2 {
            max-width: 1200px;
            margin: 0 auto;
            font-size: 24px;
            font-weight: 600;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 1rem;
        }

        .orders-table {
            width: 100%;
            background: white;
            border-radius: 8px;
            border-collapse: collapse;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            margin-bottom: 2rem;
        }

        .orders-table th {
            background-color: #FFB22C;
            color: white;
            padding: 1rem;
            text-align: left;
            font-weight: 600;
        }

        .orders-table td {
            padding: 1rem;
            border-bottom: 1px solid #eee;
            vertical-align: top;
        }

        .orders-table tr:last-child td {
            border-bottom: none;
        }

        .orders-table tr:hover {
            background-color: #f8f9fa;
        }

        .order-id {
            color: #FFB22C;
            font-weight: 600;
        }

        .order-date {
            color: #666;
        }

        .order-status {
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.9em;
            font-weight: 500;
            display: inline-block;
            background-color: #e9ecef;
        }

        .status-new { background-color: #cff4fc; color: #055160; }
        .status-confirmed { background-color: #d1e7dd; color: #0f5132; }
        .status-processing { background-color: #fff3cd; color: #664d03; }
        .status-completed { background-color: #e8e8e8; color: #333; }

        .product-list {
            list-style: none;
            margin: 0;
            padding: 0;
        }

        .product-list li {
            padding: 0.75rem;
            border-bottom: 1px solid #eee;
            margin-bottom: 0.5rem;
            border-radius: 4px;
            background-color: #f8f9fa;
        }

        .product-list li:last-child {
            border-bottom: none;
            margin-bottom: 0;
        }

        .supplier {
            color: #F16767;
            font-weight: 500;
        }

        .eta {
            color: #6c757d;
            font-size: 0.9em;
        }

                .logout-btn {
    float: right;
    margin-top: -2rem;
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


        @media (max-width: 768px) {
            .orders-table {
                display: block;
                overflow-x: auto;
            }

            .header {
                padding: 1rem;
            }

            .orders-table th,
            .orders-table td {
                padding: 0.75rem;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h2>Order Status</h2>
            <asp:Button runat="server" ID="btnLogout" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />

        </div>
        <div class="container">
            <asp:Repeater runat="server" ID="rptOrders">
                <HeaderTemplate>
                    <table class="orders-table">
                        <tr>
                            <th>Order #</th>
                            <th>Date</th>
                            <th>Order Status</th>
                            <th>Products (with supplier, status, ETA)</th>
                        </tr>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="order-id"><%# Eval("OrderId") %></td>
                        <td class="order-date"><%# Eval("OrderDate") %></td>
                        <td>
                            <span class="order-status status-<%# Eval("Status").ToString().ToLower() %>">
                                <%# Eval("Status") %>
                            </span>
                        </td>
                        <td>
                            <ul class="product-list">
                                <%# Eval("ProductList") %>
                            </ul>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </form>
</body>
</html>