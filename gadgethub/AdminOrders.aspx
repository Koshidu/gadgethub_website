<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminOrders.aspx.cs" Inherits="gadgethub.AdminOrders" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin - Orders</title>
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
        }

        .orders-table td {
            padding: 1rem;
            border-bottom: 1px solid #eee;
        }

        .details-table {
            width: 100%;
            margin: 0.5rem 0;
            background: #f8f9fa;
            border-radius: 4px;
        }

        .details-table th {
            background: #e9ecef;
            color: #000000;
            font-size: 0.9em;
            padding: 0.5rem;
        }

        .details-table td {
            padding: 0.5rem;
            border-bottom: 1px solid #dee2e6;
            font-size: 0.9em;
        }

        .btn {
            padding: 0.5rem 1rem;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .btn-quotation {
            background-color: #FFB22C;
            color: white;
        }

        .btn-quotation:hover {
            background-color: #e69b20;
        }

        .btn-eta {
            background-color: #F16767;
            color: white;
        }

        .btn-eta:hover {
            background-color: #e45555;
        }

        .status-badge {
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.85em;
            font-weight: 500;
        }

        .status-new { background-color: #cff4fc; color: #055160; }
        .status-quotation { background-color: #fff3cd; color: #664d03; }
        .status-confirmed { background-color: #d1e7dd; color: #0f5132; }

        .date-input {
            padding: 0.5rem;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 130px;
        }

        .view-quotations {
            color: #FFB22C;
            text-decoration: none;
            font-weight: 500;
        }

        .view-quotations:hover {
            color: #e69b20;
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

        @media (max-width: 1200px) {
            .container {
                padding: 0 1rem;
            }
            
            .orders-table {
                display: block;
                overflow-x: auto;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h2>All Orders</h2>
                <asp:Button runat="server" ID="btnLogout" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />

        </div>
        
        <div class="container">
            <asp:ScriptManager runat="server" />
            
            <asp:Repeater runat="server" ID="rptOrders">
                <HeaderTemplate>
                    <table class="orders-table">
                        <tr>
                            <th>Order No</th>
                            <th>Customer</th>
                            <th>Date</th>
                            <th>Status</th>
                            <th>Details</th>
                            <th>Action</th>
                        </tr>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td>#<%# Eval("OrderId") %></td>
                        <td><%# Eval("Username") %></td>
                        <td><%# Eval("OrderDate") %></td>
                        <td>
                            <span class="status-badge status-<%# Eval("Status").ToString().ToLower().Replace(" ", "-") %>">
                                <%# Eval("Status") %>
                            </span>
                        </td>
                        <td>
                            <asp:Repeater runat="server" ID="rptDetails" OnItemCommand="rptDetails_ItemCommand" DataSource='<%# Eval("Details") %>'>
                                <HeaderTemplate>
                                    <table class="details-table">
                                        <tr>
                                            <th>Product</th>
                                            <th>Qty</th>
                                            <th>Price</th>
                                            <th>Supplier</th>
                                            <th>Status</th>
                                            <th>ETA</th>
                                            <th>Set ETA</th>
                                        </tr>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td><%# Eval("ProductName") %></td>
                                        <td><%# Eval("Quantity") %></td>
                                        <td>Rs.<%# Eval("Price") %></td>
                                        <td><%# Eval("Supplier") %></td>
                                        <td>
                                            <span class="status-badge status-<%# Eval("Status").ToString().ToLower().Replace(" ", "-") %>">
                                                <%# Eval("Status") %>
                                            </span>
                                        </td>
                                        <td>
                                            <%# string.IsNullOrEmpty(Eval("EstimatedDeliveryDate").ToString()) ? "N/A" : Eval("EstimatedDeliveryDate") %>
                                        </td>
                                        <td>
                                            <asp:UpdatePanel runat="server">
                                                <ContentTemplate>
                                                    <asp:TextBox runat="server" ID="txtEta" CssClass="date-input"
                                                        Text='<%# Eval("EstimatedDeliveryDate") %>'
                                                        Visible='<%# Eval("Status").ToString() == "Confirmed" %>' />
                                                    <asp:Button runat="server" ID="btnSetEta" CssClass="btn btn-eta"
                                                        Text="Set ETA"
                                                        CommandName="SetEta"
                                                        CommandArgument='<%# Eval("OrderId") + "|" + Eval("ProductName") %>'
                                                        Visible='<%# Eval("Status").ToString() == "Confirmed" %>' />
                                                    <asp:Calendar runat="server" ID="calEta"
                                                        OnSelectionChanged="calEta_SelectionChanged"
                                                        Visible="false"
                                                        BackColor="White"
                                                        BorderColor="#999999"
                                                        CellPadding="4"
                                                        DayNameFormat="Shortest"
                                                        Font-Names="Verdana"
                                                        Font-Size="8pt"
                                                        ForeColor="Black"
                                                        Height="180px"
                                                        Width="200px">
                                                        <DayHeaderStyle BackColor="#CCCCCC" Font-Bold="True" Font-Size="7pt" />
                                                        <NextPrevStyle VerticalAlign="Bottom" />
                                                        <OtherMonthDayStyle ForeColor="#808080" />
                                                        <SelectedDayStyle BackColor="#FFB22C" ForeColor="White" />
                                                        <TitleStyle BackColor="#000000" Font-Bold="True" Font-Size="9pt" ForeColor="White" />
                                                        <TodayDayStyle BackColor="#F16767" ForeColor="White" />
                                                    </asp:Calendar>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                                <FooterTemplate>
                                    </table>
                                </FooterTemplate>
                            </asp:Repeater>
                        </td>
                        <td>
                            <asp:Button runat="server" ID="btnRequestQuotation" 
                                Text="Request Quotation"
                                CssClass="btn btn-quotation"
                                CommandArgument='<%# Eval("OrderId") %>'
                                OnClick="btnRequestQuotation_Click"
                                Visible='<%# Eval("Status").ToString() == "New" %>' />
                            
                            <%# Eval("Status").ToString() == "QuotationRequested" ? 
                                "<a href=\"ViewQuotations.aspx?orderid=" + Eval("OrderId") + 
                                "\" class=\"view-quotations\">View Quotations</a>" : "" %>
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

    <script type="text/javascript">
        function showCalendar(textBoxId, calendarId) {
            var calendar = document.getElementById(calendarId);
            if (calendar.style.display === "none" || calendar.style.display === "") {
                calendar.style.display = "block";
            } else {
                calendar.style.display = "none";
            }
        }
    </script>
</body>
</html>