<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="gadgethub.Login" %>
<!DOCTYPE html>
<html>
<head>
    <title>GadgetHub - Customer Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #F7F7F7 0%, #FFB22C 100%);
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
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
            position: relative;
            overflow: hidden;
        }

        .login-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, #FFB22C, #F16767);
        }

        .logo {
            text-align: center;
            margin-bottom: 30px;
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
            padding: 15px 20px;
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
            border-color: #FFB22C;
            background: white;
            box-shadow: 0 0 0 3px rgba(255, 178, 44, 0.1);
            transform: translateY(-2px);
        }

        .login-btn {
            width: 100%;
            padding: 16px;
            background: linear-gradient(135deg, #FFB22C 0%, #F16767 100%);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .login-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(255, 178, 44, 0.3);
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
        }

        .register-link {
            text-align: center;
            margin-top: 25px;
            padding-top: 25px;
            border-top: 1px solid #F7F7F7;
        }

        .register-link a {
            color: #FFB22C;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            transition: color 0.3s ease;
        }

        .register-link a:hover {
            color: #F16767;
            text-decoration: underline;
        }

        .icon {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #999;
            font-size: 18px;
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
    </style>
</head>
<body>
    <div class="login-container">
        <div class="logo">
             <a href="MainPage.aspx" style="text-decoration: none;">
            <h1>GadgetHub</h1>

            <p>Your Tech Destination</p>
            </a>
        </div>
        
        <form id="form1" runat="server">
            <div class="form-group">
                <asp:Label runat="server" Text="Username" />
                <div class="input-wrapper">
                    <asp:TextBox runat="server" ID="txtUsername" placeholder="Enter your username" />
                    <span class="icon">👤</span>
                </div>
            </div>
            
            <div class="form-group">
                <asp:Label runat="server" Text="Password" />
                <div class="input-wrapper">
                    <asp:TextBox runat="server" ID="txtPassword" TextMode="Password" placeholder="Enter your password" />
                    <span class="icon">🔒</span>
                </div>
            </div>
            
            <asp:Button runat="server" ID="btnLogin" Text="Sign In" OnClick="btnLogin_Click" CssClass="login-btn" />
            
            <asp:Label runat="server" ID="lblMessage" ForeColor="#F16767" CssClass="error-message" />
        </form>
        
        <div class="register-link">
            <a href="Register.aspx">New to GadgetHub? Create an account</a>
        </div>
    </div>
</body>
</html>