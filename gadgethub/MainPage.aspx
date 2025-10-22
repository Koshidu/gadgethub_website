<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MainPage.aspx.cs" Inherits="GadgetHub.MainPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>GadgetHub - Your Technology Partner</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            width: 100%;
        }

        .header {
            text-align: center;
            margin-bottom: 60px;
            color: white;
        }

        .logo {
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 10px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            background: linear-gradient(45deg, #fff, #f0f0f0);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .tagline {
            font-size: 1.2rem;
            opacity: 0.9;
            font-weight: 300;
        }

        .cards-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            padding: 0 20px;
        }

        .login-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px 30px;
            text-align: center;
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
            transition: all 0.3s ease;
            cursor: pointer;
            position: relative;
            overflow: hidden;
        }

        .login-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            transition: left 0.5s;
        }

        .login-card:hover::before {
            left: 100%;
        }

        .login-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 30px 60px rgba(0,0,0,0.2);
        }

        .card-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 25px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: white;
            font-weight: bold;
            position: relative;
            z-index: 2;
        }

        .customer-card .card-icon {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        }

        .distributor-card .card-icon {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
        }

        .admin-card .card-icon {
            background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
        }

        .card-title {
            font-size: 1.8rem;
            font-weight: 600;
            margin-bottom: 15px;
            color: #333;
            position: relative;
            z-index: 2;
        }

        .card-description {
            color: #666;
            line-height: 1.6;
            margin-bottom: 25px;
            position: relative;
            z-index: 2;
        }

        .login-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 25px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 1px;
            position: relative;
            z-index: 2;
            width: 100%;
        }

        .login-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.4);
        }

        .customer-card .login-btn {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        }

        .distributor-card .login-btn {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
        }

        .admin-card .login-btn {
            background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
        }

        @media (max-width: 768px) {
            .logo {
                font-size: 2.5rem;
            }
            
            .cards-container {
                grid-template-columns: 1fr;
                gap: 20px;
                padding: 0 10px;
            }
            
            .login-card {
                padding: 30px 20px;
            }
        }

        .footer {
            text-align: center;
            margin-top: 50px;
            color: rgba(255,255,255,0.8);
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h1 class="logo">GadgetHub</h1>
                <p class="tagline">Your Ultimate Technology Partner</p>
            </div>
            
            <div class="cards-container">
                <div class="login-card customer-card" onclick="window.location.href='Login.aspx'">
                    <div class="card-icon">👤</div>
                    <h2 class="card-title">Customer Portal</h2>
                    <p class="card-description">
                        Browse our extensive collection of gadgets, manage your orders, 
                        and enjoy exclusive deals tailored just for you.
                    </p>
                    <asp:Button ID="btnCustomerLogin" runat="server" 
                               Text="Login as Customer" 
                               CssClass="login-btn"
                               OnClick="btnCustomerLogin_Click" />
                </div>
                
                <div class="login-card distributor-card" onclick="window.location.href='DistributorLogin.aspx'">
                    <div class="card-icon">🏢</div>
                    <h2 class="card-title">Distributor Portal</h2>
                    <p class="card-description">
                        Manage your inventory, track sales performance, 
                        and access wholesale pricing for bulk orders.
                    </p>
                    <asp:Button ID="btnDistributorLogin" runat="server" 
                               Text="Login as Distributor" 
                               CssClass="login-btn"
                               OnClick="btnDistributorLogin_Click" />
                </div>
                
                <div class="login-card admin-card" onclick="window.location.href='AdminLogin.aspx'">
                    <div class="card-icon">⚙️</div>
                    <h2 class="card-title">Admin Portal</h2>
                    <p class="card-description">
                        Full system control, user management, analytics dashboard, 
                        and complete oversight of all platform operations.
                    </p>
                    <asp:Button ID="btnAdminLogin" runat="server" 
                               Text="Login as Admin" 
                               CssClass="login-btn"
                               OnClick="btnAdminLogin_Click" />
                </div>
            </div>
            
            <div class="footer">
                <p>&copy; 2025 GadgetHub. All rights reserved. | Connecting Technology with You</p>
            </div>
        </div>
    </form>
</body>
</html>