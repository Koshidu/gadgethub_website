<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="gadgethub.AdminLogin" %>
<!DOCTYPE html>
<html>
<head>
    <title>GadgetHub - Admin Portal</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #F16767 0%, #000000 100%);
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
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.4);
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
            background: linear-gradient(90deg, #F16767, #FFB22C, #000000);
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

        .admin-badge {
            background: linear-gradient(135deg, #F16767, #FFB22C);
            color: white;
            padding: 10px 25px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: 700;
            display: inline-block;
            margin-top: 10px;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            box-shadow: 0 6px 20px rgba(241, 103, 103, 0.3);
            border: 2px solid rgba(255, 255, 255, 0.2);
        }

        .admin-badge::before {
            content: '👑';
            margin-right: 8px;
            font-size: 16px;
        }

        .warning-text {
            background: rgba(241, 103, 103, 0.1);
            color: #F16767;
            padding: 12px;
            border-radius: 8px;
            font-size: 14px;
            text-align: center;
            margin-bottom: 25px;
            border: 1px solid rgba(241, 103, 103, 0.2);
            font-weight: 500;
        }

        .warning-text::before {
            content: '⚠️';
            margin-right: 8px;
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
            border-color: #F16767;
            background: white;
            box-shadow: 0 0 0 3px rgba(241, 103, 103, 0.1);
            transform: translateY(-2px);
        }

        .login-btn {
            width: 100%;
            padding: 18px;
            background: linear-gradient(135deg, #F16767 0%, #FFB22C 100%);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 15px;
            text-transform: uppercase;
            letter-spacing: 1px;
            position: relative;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(241, 103, 103, 0.3);
        }

        .login-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.5s;
        }

        .login-btn:hover::before {
            left: 100%;
        }

        .login-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(241, 103, 103, 0.4);
            background: linear-gradient(135deg, #000000 0%, #F16767 100%);
        }

        .login-btn:active {
            transform: translateY(-1px);
        }

        .error-message {
            color: #F16767;
            font-size: 14px;
            margin-top: 15px;
            text-align: center;
            font-weight: 600;
            padding: 12px;
            background: rgba(241, 103, 103, 0.1);
            border-radius: 8px;
            border-left: 4px solid #F16767;
        }

        .success-message {
            color: #28a745;
            font-size: 14px;
            margin-top: 15px;
            text-align: center;
            font-weight: 600;
            padding: 12px;
            background: rgba(40, 167, 69, 0.1);
            border-radius: 8px;
            border-left: 4px solid #28a745;
        }

        .icon {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #999;
            font-size: 20px;
        }

        .admin-features {
            background: linear-gradient(135deg, rgba(241, 103, 103, 0.05), rgba(0, 0, 0, 0.05));
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            border-left: 4px solid #F16767;
        }

        .admin-features h3 {
            color: #F16767;
            font-size: 16px;
            margin-bottom: 12px;
            font-weight: 700;
            display: flex;
            align-items: center;
        }

        .admin-features h3::before {
            content: '🛡️';
            margin-right: 8px;
        }

        .admin-features ul {
            list-style: none;
            padding: 0;
        }

        .admin-features li {
            color: #666;
            font-size: 13px;
            margin-bottom: 6px;
            padding-left: 20px;
            position: relative;
        }

        .admin-features li::before {
            content: '⚡';
            position: absolute;
            left: 0;
            color: #F16767;
            font-weight: bold;
            font-size: 14px;
        }

        .security-notice {
            text-align: center;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #F7F7F7;
            color: #666;
            font-size: 12px;
        }

        .security-notice::before {
            content: '🔐';
            margin-right: 5px;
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
            
            .admin-badge {
                font-size: 12px;
                padding: 8px 20px;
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

        /* Pulse animation for admin badge */
        .admin-badge {
            animation: pulse 2s ease-in-out infinite alternate;
        }

        @keyframes pulse {
            from {
                box-shadow: 0 6px 20px rgba(241, 103, 103, 0.3);
            }
            to {
                box-shadow: 0 6px 20px rgba(241, 103, 103, 0.6);
            }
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
            <div class="admin-badge">Admin Portal</div>
        </div>
        
        <div class="warning-text">
            Restricted Access - Authorized Personnel Only
        </div>

        <div class="admin-features">
            <h3>Admin Capabilities</h3>
            <ul>
                <li>Complete order management system</li>
                <li>User account administration</li>
                <li>Inventory control & analytics</li>
                <li>System configuration access</li>
                <li>Advanced reporting dashboard</li>
                <li>Security & audit logs</li>
            </ul>
        </div>
        
        <form id="form1" runat="server">
            <div class="form-group">
                <asp:Label runat="server" Text="Administrator Username" />
                <div class="input-wrapper">
                    <asp:TextBox runat="server" ID="txtUsername" placeholder="Enter admin username" />
                    <span class="icon">👑</span>
                </div>
            </div>
            
            <div class="form-group">
                <asp:Label runat="server" Text="Administrator Password" />
                <div class="input-wrapper">
                    <asp:TextBox runat="server" ID="txtPassword" TextMode="Password" placeholder="Enter admin password" />
                    <span class="icon">🛡️</span>
                </div>
            </div>
            
            <asp:Button runat="server" ID="btnLogin" Text="Access Admin Panel" OnClick="btnLogin_Click" CssClass="login-btn" />
            
            <asp:Label runat="server" ID="lblMessage" CssClass="error-message" />
        </form>
        
        <div class="security-notice">
            All admin activities are logged and monitored
        </div>
    </div>
</body>
</html>