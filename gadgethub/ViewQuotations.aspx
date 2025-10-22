<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewQuotations.aspx.cs" Inherits="gadgethub.ViewQuotations" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Quotations</title>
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

        .quotations-table {
            width: 100%;
            background: white;
            border-radius: 8px;
            border-collapse: collapse;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            margin: 1.5rem 0;
        }

        .quotations-table th {
            background-color: #FFB22C;
            color: white;
            padding: 1rem;
            text-align: left;
            font-weight: 600;
        }

        .quotations-table td {
            padding: 1rem;
            border-bottom: 1px solid #eee;
            vertical-align: middle;
        }

        .quotations-table tr:last-child td {
            border-bottom: none;
        }

        .quotations-table tr:hover {
            background-color: #f8f9fa;
        }

        .stock-count {
            font-weight: 500;
            color: #28a745;
        }

        .price {
            font-weight: 600;
            color: #F16767;
        }

        .details-text {
            color: #6c757d;
            font-size: 0.9em;
        }

        .btn {
            padding: 0.5rem 1rem;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s ease;
            margin-right: 0.5rem;
        }

        .btn-select {
            background-color: #FFB22C;
            color: white;
        }

        .btn-select:hover {
            background-color: #e69b20;
        }

        .btn-reject {
            background-color: #F16767;
            color: white;
        }

        .btn-reject:hover {
            background-color: #e45555;
        }

        .status-badge {
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: 500;
            display: inline-block;
        }

        .status-pending {
            background-color: #fff3cd;
            color: #664d03;
        }

        .status-selected {
            background-color: #d1e7dd;
            color: #0f5132;
        }

        .status-rejected {
            background-color: #f8d7da;
            color: #842029;
        }

        .message {
            padding: 1rem;
            margin: 1rem 0;
            border-radius: 4px;
            background-color: #d1e7dd;
            color: #0f5132;
        }

        .distributor-name {
            font-weight: 600;
            color: #000000;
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


        @media (max-width: 1200px) {
            .container {
                padding: 0 1rem;
            }
            
            .quotations-table {
                display: block;
                overflow-x: auto;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h2>Quotations for Order #<asp:Label runat="server" ID="lblOrderId" /></h2>
                <asp:Button runat="server" ID="btnLogout" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />

        </div>

        <div class="container">
            <asp:Repeater runat="server" ID="rptQuotations" OnItemCommand="rptQuotations_ItemCommand">
                <HeaderTemplate>
                    <table class="quotations-table">
                        <tr>
                            <th>Distributor</th>
                            <th>Product</th>
                            <th>Available Stock</th>
                            <th>Price/Unit</th>
                            <th>Details</th>
                            <th>Action</th>
                            <th>Status</th>
                        </tr>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td class="distributor-name"><%# Eval("Distributor") %></td>
                        <td>
                            <%# Eval("ProductName") %>
                            <asp:HiddenField runat="server" ID="hfProductName" Value='<%# Eval("ProductName") %>' />
                        </td>
                        <td class="stock-count"><%# Eval("AvailableStock") %> units</td>
                        <td class="price">Rs.<%# Eval("PricePerUnit") %></td>
                        <td class="details-text"><%# Eval("AdditionalDetails") %></td>
                        <td>
                            <asp:Button runat="server" ID="btnSelect" Text="Select" 
                                CssClass="btn btn-select"
                                CommandName="SelectSupplier"
                                CommandArgument='<%# Eval("Distributor") + "|" + Eval("ProductName") %>'
                                Visible='<%# Eval("CurrentStatus").ToString() == "Pending" %>' />
                            <asp:Button runat="server" ID="btnReject" Text="Reject"
                                CssClass="btn btn-reject"
                                CommandName="RejectSupplier"
                                CommandArgument='<%# Eval("Distributor") + "|" + Eval("ProductName") %>'
                                Visible='<%# Eval("CurrentStatus").ToString() == "Pending" %>' />
                        </td>
                        <td>
                            <span class='status-badge status-<%# Eval("CurrentStatus").ToString().ToLower() %>'>
                                <%# Eval("CurrentStatus") %>
                            </span>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
            <asp:Label runat="server" ID="lblMsg" CssClass="message" />
        </div>
    </form>
</body>
</html>