<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RespondQuotation.aspx.cs" Inherits="gadgethub.RespondQuotation" %>
<!DOCTYPE html>
<html>
<head>
    <title>Respond to Quotation</title>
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
            width: 100%;
            padding: 6px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .aspNetDisabled {
            background-color: #e0e0e0;
        }

        #btnSubmit {
            background-color: #F16767;
            color: #ffffff;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            margin-top: 20px;
            cursor: pointer;
            border-radius: 4px;
        }

        #btnSubmit:hover {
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
        <h2>Respond to Quotation Request</h2>
        <asp:Repeater runat="server" ID="rptProducts">
            <HeaderTemplate>
                <table>
                    <tr>
                        <th>Product</th><th>Requested Qty</th><th>Available Stock</th><th>Price/Unit</th><th>Additional Details</th>
                    </tr>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td>
                        <%# Eval("ProductName") %>
                        <asp:HiddenField runat="server" ID="hfProductName" Value='<%# Eval("ProductName") %>' />
                    </td>
                    <td><%# Eval("Quantity") %></td>
                    <td><asp:TextBox runat="server" ID="txtStock" /></td>
                    <td><asp:TextBox runat="server" ID="txtPrice" /></td>
                    <td><asp:TextBox runat="server" ID="txtDetails" /></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate></table></FooterTemplate>
        </asp:Repeater>
        <asp:Button runat="server" ID="btnSubmit" Text="Send Quotation" OnClick="btnSubmit_Click" />
        <asp:Label runat="server" ID="lblMessage" ForeColor="Green" />
    </form>
</body>
</html>
