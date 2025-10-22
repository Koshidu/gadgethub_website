<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DistributorDashboard.aspx.cs" Inherits="gadgethub.DistributorDashboard" %>
<!DOCTYPE html>
<html>
<head>
    <title>Distributor Dashboard</title>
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
            padding: 0 1.5rem;
        }

        .section {
            background: white;
            border-radius: 8px;
            padding: 1.5rem;
            margin-bottom: 2rem;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .section h3 {
            color: #000000;
            margin-bottom: 1rem;
            font-size: 1.2em;
            font-weight: 600;
            border-bottom: 2px solid #FFB22C;
            padding-bottom: 0.5rem;
        }

        .dashboard-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 1rem;
        }

        .dashboard-table th {
            background-color: #FFB22C;
            color: white;
            padding: 1rem;
            text-align: left;
            font-weight: 600;
        }

        .dashboard-table td {
            padding: 1rem;
            border-bottom: 1px solid #eee;
            vertical-align: middle;
        }

        .dashboard-table tr:last-child td {
            border-bottom: none;
        }

        .dashboard-table tr:hover {
            background-color: #f8f9fa;
        }

        .btn {
            padding: 0.5rem 1rem;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .btn-confirm {
            background-color: #FFB22C;
            color: white;
        }

        .btn-confirm:hover {
            background-color: #e69b20;
        }

        .btn-respond {
            background-color: #F16767;
            color: white;
            text-decoration: none;
            display: inline-block;
            padding: 0.5rem 1rem;
            border-radius: 4px;
            transition: all 0.3s ease;
        }

        .btn-respond:hover {
            background-color: #e45555;
        }

        .status-badge {
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: 500;
        }

        .status-selected { background-color: #fff3cd; color: #664d03; }
        .status-confirmed { background-color: #d1e7dd; color: #0f5132; }

        .product-list {
            margin: 0;
            padding: 0;
            list-style: none;
        }

        .product-list li {
            padding: 0.25rem 0;
            color: #666;
        }

        .message {
            padding: 1rem;
            margin: 1rem 0;
            border-radius: 4px;
            background-color: #d1e7dd;
            color: #0f5132;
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

        @media (max-width: 1200px) {
            .container {
                padding: 0 1rem;
            }
            
            .dashboard-table {
                display: block;
                overflow-x: auto;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h2>Welcome <asp:Label runat="server" ID="lblDistributorName" /></h2>
                    <asp:Button runat="server" ID="btnLogout" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />

        </div>

        <div class="container">
            <div class="section">
                <h3>Quotation Requests</h3>
                <asp:Repeater runat="server" ID="rptRequests">
                    <HeaderTemplate>
                        <table class="dashboard-table">
                            <tr>
                                <th>Order#</th>
                                <th>Products</th>
                                <th>Action</th>
                            </tr>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td>#<%# Eval("OrderId") %></td>
                            <td>
                                <div class="product-list">
                                    <%# Eval("ProductList") %>
                                </div>
                            </td>
                            <td>
                                <a href='RespondQuotation.aspx?qrid=<%# Eval("QuotationRequestId") %>' 
                                   class="btn-respond">Respond</a>
                            </td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>
            </div>

            <div class="section">
                <h3>Assigned Products to Confirm</h3>
                <asp:Repeater runat="server" ID="rptAssignedOrders" OnItemCommand="rptAssignedOrders_ItemCommand">
                    <HeaderTemplate>
                        <table class="dashboard-table">
                            <tr>
                                <th>Order#</th>
                                <th>Product</th>
                                <th>Quantity</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td>#<%# Eval("OrderId") %></td>
                            <td><%# Eval("ProductName") %></td>
                            <td><%# Eval("Quantity") %></td>
                            <td>
                                <span class='status-badge status-<%# Eval("Status").ToString().ToLower() %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </td>
                            <td>
                                <asp:Button runat="server" ID="btnConfirm" Text="Confirm"
                                    CssClass="btn btn-confirm"
                                    CommandName="ConfirmOrder"
                                    CommandArgument='<%# Eval("OrderId") + "|" + Eval("ProductName") %>'
                                    Visible='<%# Eval("Status").ToString() == "Selected" %>' />
                                <%# Eval("Status").ToString() == "Confirmed" ? 
                                    "<span class='status-badge status-confirmed'>Confirmed</span>" : "" %>
                            </td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>
            </div>

            <asp:Label runat="server" ID="lblMessage" CssClass="message" />
        </div>
    </form>
</body>
</html>