<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="gadgethub.Register" %>
<!DOCTYPE html>
<html>
<head>
    <title>GadgetHub - Customer Registration</title>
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

        .register-container {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 420px;
            position: relative;
            overflow: hidden;
        }

        .register-container::before {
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

        .welcome-text {
            text-align: center;
            margin-bottom: 25px;
            color: #666;
            font-size: 16px;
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

        .register-btn {
            width: 100%;
            padding: 16px;
            background: linear-gradient(135deg, #F16767 0%, #FFB22C 100%);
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

        .register-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(241, 103, 103, 0.3);
        }

        .register-btn:active {
            transform: translateY(0);
        }

        .error-message {
            color: #F16767;
            font-size: 14px;
            margin-top: 15px;
            text-align: center;
            font-weight: 500;
        }

        .success-message {
            color: #28a745;
            font-size: 14px;
            margin-top: 15px;
            text-align: center;
            font-weight: 500;
        }

        .login-link {
            text-align: center;
            margin-top: 25px;
            padding-top: 25px;
            border-top: 1px solid #F7F7F7;
        }

        .login-link a {
            color: #FFB22C;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            transition: color 0.3s ease;
        }

        .login-link a:hover {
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

        .features {
            background: linear-gradient(135deg, rgba(255, 178, 44, 0.1), rgba(241, 103, 103, 0.1));
            padding: 15px;
            border-radius: 12px;
            margin-bottom: 25px;
            border-left: 4px solid #FFB22C;
        }

        .features h3 {
            color: #000000;
            font-size: 16px;
            margin-bottom: 8px;
            font-weight: 600;
        }

        .features ul {
            list-style: none;
            padding: 0;
        }

        .features li {
            color: #666;
            font-size: 13px;
            margin-bottom: 4px;
            padding-left: 15px;
            position: relative;
        }

        .features li::before {
            content: '✓';
            position: absolute;
            left: 0;
            color: #FFB22C;
            font-weight: bold;
        }

        /* Responsive Design */
        @media (max-width: 480px) {
            .register-container {
                padding: 30px 25px;
                margin: 10px;
            }
            
            .logo h1 {
                font-size: 28px;
            }
        }

        /* Animation for form appearance */
        .register-container {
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

        /* Form validation styling */
        .form-group.error input {
            border-color: #F16767;
            background: rgba(241, 103, 103, 0.05);
        }

        .form-group.success input {
            border-color: #28a745;
            background: rgba(40, 167, 69, 0.05);
        }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="logo">
            <h1>GadgetHub</h1>
            <p>Your Tech Destination</p>
        </div>
        
        <div class="welcome-text">
            Join the GadgetHub community today!
        </div>

        <div class="features">
            <h3>Why Join GadgetHub?</h3>
            <ul>
                <li>Access to exclusive tech deals</li>
                <li>Early access to new gadgets</li>
                <li>Personalized recommendations</li>
                <li>Fast and secure checkout</li>
            </ul>
        </div>
        
        <form id="form1" runat="server">
            <div class="form-group">
                <asp:Label runat="server" Text="Username" />
                <div class="input-wrapper">
                    <asp:TextBox runat="server" ID="txtUsername" placeholder="Choose a unique username" />
                    <span class="icon">👤</span>
                </div>
            </div>
            
            <div class="form-group">
                <asp:Label runat="server" Text="Password" />
                <div class="input-wrapper">
                    <asp:TextBox runat="server" ID="txtPassword" TextMode="Password" placeholder="Create a strong password" />
                    <span class="icon">🔒</span>
                </div>
            </div>
            
            <asp:Button runat="server" ID="btnRegister" Text="Create Account" OnClick="btnRegister_Click" CssClass="register-btn" />
            
            <asp:Label runat="server" ID="lblMessage" ForeColor="#F16767" CssClass="error-message" />
        </form>
        
        <div class="login-link">
            <a href="Login.aspx">Already have an account? Sign in here</a>
        </div>
    </div>
</body>
</html>