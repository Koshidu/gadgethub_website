<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DistributorLogin.aspx.cs" Inherits="gadgethub.DistributorLogin" %>
<!DOCTYPE html>
<html>
<head>
    <title>GadgetHub - Distributor Portal</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #000000 0%, #FFB22C 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .login-container {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
            width: 100%;
            max-width: 450px;
            position: relative;
            overflow: hidden;
        }

        .login-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: linear-gradient(90deg, #000000, #FFB22C, #F16767);
        }

        .header {
            text-align: center;
            margin-bottom: 35px;
        }

        .logo {
            margin-bottom: 15px;
        }

        .logo h1 {
            color: #000000;
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 5px;
            letter-spacing: -1px;
        }

        .logo p {
            color: #666;
            font-size: 14px;
            font-weight: 300;
        }

        .portal-badge {
            background: linear-gradient(135deg, #000000, #333333);
            color: white;
            padding: 8px 20px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: 600;
            display: inline-block;
            margin-top: 10px;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }

        .portal-badge::before {
            content: '🏢';
            margin-right: 8px;
        }

        .welcome-text {
            color: #666;
            font-size: 16px;
            margin-bottom: 25px;
            text-align: center;
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-group label {
            display: block;
            color: #000000;
            font-weight: 600;
            margin-bottom: 8px;
            font-size: 14px;
        }

        .input-wrapper {
            position: relative;
        }

        .form-group input[type="text"],
        .form-group input[type="password"] {
            width: 100%;
            padding: 16px 50px 16px 20px;
            border: 2px solid #F7F7F7;
            border-radius: 12px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #FAFAFA;
            color: #000000;
        }

        .form-group input[type="text"]:focus,
        .form-group input[type="password"]:focus {
            outline: none;
            border-color: #000000;
            background: white;
            box-shadow: 0 0 0 3px rgba(0, 0, 0, 0.1);
            transform: translateY(-2px);
        }

        .login-btn {
            width: 100%;
            padding: 18px;
            background: linear-gradient(135deg, #000000 0%, #333333 100%);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 15px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            position: relative;
            overflow: hidden;
        }

        .login-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.1), transparent);
            transition: left 0.5s;
        }

        .login-btn:hover::before {
            left: 100%;
        }

        .login-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            background: linear-gradient(135deg, #FFB22C 0%, #F16767 100%);
        }

        .login-btn:active {
            transform: translateY(0);
        }

        .error-message {
            color: #F16767;
            font-size: 14px;
            margin-top: 15px;
            text-align: center;
            font-weight: 500;
            padding: 10px;
            background: rgba(241, 103, 103, 0.1);
            border-radius: 8px;
            border-left: 4px solid #F16767;
        }

        .icon {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #999;
            font-size: 20px;
        }

        .features {
            background: linear-gradient(135deg, rgba(0, 0, 0, 0.05), rgba(255, 178, 44, 0.05));
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            border-left: 4px solid #000000;
        }

        .features h3 {
            color: #000000;
            font-size: 16px;
            margin-bottom: 12px;
            font-weight: 600;
            display: flex;
            align-items: center;
        }

        .features h3::before {
            content: '⚡';
            margin-right: 8px;
        }

        .features ul {
            list-style: none;
            padding: 0;
        }

        .features li {
            color: #666;
            font-size: 13px;
            margin-bottom: 6px;
            padding-left: 20px;
            position: relative;
        }

        .features li::before {
            content: '✓';
            position: absolute;
            left: 0;
            color: #000000;
            font-weight: bold;
            font-size: 14px;
        }

        .support-link {
            text-align: center;
            margin-top: 25px;
            padding-top: 25px;
            border-top: 1px solid #F7F7F7;
        }

        .support-link a {
            color: #000000;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            transition: color 0.3s ease;
        }

        .support-link a:hover {
            color: #FFB22C;
            text-decoration: underline;
        }

        /* Responsive Design */
        @media (max-width: 480px) {
            .login-container {
                padding: 30px 25px;
                margin: 10px;
            }
            
            .logo h1 {
                font-size: 28px;
            }
            
            .portal-badge {
                font-size: 12px;
                padding: 6px 16px;
            }
        }

        /* Animation for form appearance */
        .login-container {
            animation: slideUp 0.6s ease-out;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Security indicator */
        .security-badge {
            display: flex;
            align-items: center;
            justify-content: center;
            color: #666;
            font-size: 12px;
            margin-top: 15px;
        }

        .security-badge::before {
            content: '🔒';
            margin-right: 5px;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <div class="header">
            <div class="logo">
                             <a href="MainPage.aspx" style="text-decoration: none;">

                <h1>GadgetHub</h1>
                <p>Your Tech Destination</p>
                </a>
            </div>
            <div class="portal-badge">Distributor Portal</div>
        </div>
        
        <div class="welcome-text">
            Access your business dashboard
        </div>

        <div class="features">
            <h3>Portal Features</h3>
            <ul>
                <li>Real-time inventory management</li>
                <li>Order tracking and analytics</li>
                <li>Bulk pricing and discounts</li>
                <li>Priority customer support</li>
                <li>Advanced reporting tools</li>
            </ul>
        </div>
        
        <form id="form1" runat="server">
            <div class="form-group">
                <asp:Label runat="server" Text="Distributor Username" />
                <div class="input-wrapper">
                    <asp:TextBox runat="server" ID="txtUsername" placeholder="Enter your distributor ID" />
                    <span class="icon">🏢</span>
                </div>
            </div>
            
            <div class="form-group">
                <asp:Label runat="server" Text="Password" />
                <div class="input-wrapper">
                    <asp:TextBox runat="server" ID="txtPassword" TextMode="Password" placeholder="Enter your secure password" />
                    <span class="icon">🔐</span>
                </div>
            </div>
            
            <asp:Button runat="server" ID="btnLogin" Text="Access Portal" OnClick="btnLogin_Click" CssClass="login-btn" />
            
            <div class="security-badge">Secured with enterprise-grade encryption</div>
            
            <asp:Label runat="server" ID="lblMessage" ForeColor="#F16767" CssClass="error-message" />
        </form>
        
        <div class="support-link">
            <a href="mailto:support@gadgethub.com">Need help? Contact distributor support</a>
        </div>
    </div>
</body>
</html>