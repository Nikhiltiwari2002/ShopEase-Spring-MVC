<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Account Settings | ShopEase</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #f4f6fb;
            color: #1e293b;
        }

        .container {
            max-width: 1100px;
            margin: 45px auto;
            padding: 20px;
        }

        .page-header {
            margin-bottom: 30px;
        }

        .page-header h1 {
            font-size: 30px;
            color: #172554;
            margin-bottom: 8px;
        }

        .page-header p {
            color: #64748b;
            font-size: 14px;
        }

        .settings-layout {
            display: grid;
            grid-template-columns: 250px 1fr;
            gap: 24px;
            align-items: start;
        }

        .settings-nav, .settings-content {
            background: white;
            border-radius: 15px;
            padding: 22px;
            box-shadow: 0 5px 25px rgba(15, 23, 42, 0.05);
        }

        .settings-nav h3 {
            color: #172554;
            font-size: 16px;
            margin-bottom: 18px;
        }

        .nav-link {
            display: block;
            padding: 12px 14px;
            margin-bottom: 7px;
            text-decoration: none;
            color: #64748b;
            border-radius: 8px;
            font-size: 14px;
            transition: 0.2s;
        }

        .nav-link:hover, .nav-link.active {
            background: #eef2ff;
            color: #4f46e5;
            font-weight: 600;
        }

        .settings-section {
            margin-bottom: 30px;
            padding-bottom: 28px;
            border-bottom: 1px solid #e2e8f0;
        }

        .settings-section:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }

        .section-heading {
            margin-bottom: 20px;
        }

        .section-heading h2 {
            color: #172554;
            font-size: 19px;
            margin-bottom: 7px;
        }

        .section-heading p {
            color: #64748b;
            font-size: 13px;
            line-height: 1.5;
        }

        .form-group {
            margin-bottom: 17px;
        }

        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 8px;
        }

        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            outline: none;
            font-size: 14px;
        }

        .form-group input:focus {
            border-color: #6366f1;
        }

        .form-group input:disabled {
            background: #f1f5f9;
            color: #64748b;
            cursor: not-allowed;
        }

        .save-btn {
            border: none;
            padding: 12px 22px;
            border-radius: 8px;
            background: #4f46e5;
            color: white;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
        }

        .save-btn:hover {
            background: #3730a3;
        }

        .notification-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            padding: 15px 0;
            border-bottom: 1px solid #f1f5f9;
        }

        .notification-item:last-child {
            border-bottom: none;
        }

        .notification-info h4 {
            color: #334155;
            font-size: 14px;
            margin-bottom: 5px;
        }

        .notification-info p {
            color: #94a3b8;
            font-size: 12px;
        }

        .switch {
            position: relative;
            width: 45px;
            height: 24px;
            flex-shrink: 0;
        }

        .switch input {
            opacity: 0;
            width: 0;
            height: 0;
        }

        .slider {
            position: absolute;
            cursor: pointer;
            inset: 0;
            background: #cbd5e1;
            border-radius: 25px;
            transition: 0.3s;
        }

        .slider:before {
            content: "";
            position: absolute;
            height: 18px;
            width: 18px;
            left: 3px;
            bottom: 3px;
            background: white;
            border-radius: 50%;
            transition: 0.3s;
        }

        .switch input:checked + .slider {
            background: #4f46e5;
        }

        .switch input:checked + .slider:before {
            transform: translateX(21px);
        }

        .danger-zone {
            background: #fff7f7;
            border: 1px solid #fecaca;
            padding: 20px;
            border-radius: 10px;
        }

        .danger-zone h3 {
            color: #b91c1c;
            font-size: 16px;
            margin-bottom: 8px;
        }

        .danger-zone p {
            color: #7f1d1d;
            font-size: 13px;
            line-height: 1.6;
            margin-bottom: 15px;
        }

        .logout-btn {
            display: inline-block;
            text-decoration: none;
            background: #dc2626;
            color: white;
            padding: 10px 17px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
        }

        .back-home {
            display: inline-block;
            margin-top: 25px;
            text-decoration: none;
            color: #4f46e5;
            font-size: 14px;
            font-weight: 600;
        }

        @media(max-width: 800px) {
            .settings-layout {
                grid-template-columns: 1fr;
            }

            .settings-nav {
                display: flex;
                flex-wrap: wrap;
                gap: 5px;
            }

            .settings-nav h3 {
                width: 100%;
            }

            .nav-link {
                margin: 0;
            }
        }

        @media(max-width: 500px) {
            .container {
                margin: 20px auto;
                padding: 12px;
            }

            .settings-content, .settings-nav {
                padding: 17px;
            }

            .page-header h1 {
                font-size: 25px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <div class="page-header">
        <h1>Account Settings</h1>
        <p>Manage your account preferences and security.</p>
    </div>

    <div class="settings-layout">

        <!-- Settings Navigation -->

        <div class="settings-nav">

            <h3>Settings Menu</h3>

            <a href="#account" class="nav-link active">👤 Account Information</a>
            <a href="#password" class="nav-link">🔒 Change Password</a>
            <a href="#notifications" class="nav-link">🔔 Notifications</a>
            <a href="#privacy" class="nav-link">🛡️ Privacy</a>
            <a href="#security" class="nav-link">⚙️ Account Management</a>

        </div>

        <!-- Settings Content -->

        <div class="settings-content">

            <!-- Account Information -->

            <section class="settings-section" id="account">

                <div class="section-heading">
                    <h2>Account Information</h2>
                    <p>Your registered account details.</p>
                </div>

                <div class="form-group">
                    <label>First Name</label>
                    <input type="text"
                           value="<c:out value='${sessionScope.loggedInCustomerName}'/>"
                           disabled>
                </div>

                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email"
                           value="<c:out value='${sessionScope.loggedInCustomerEmail}'/>"
                           disabled>
                </div>

                <p style="color:#94a3b8;font-size:12px;">
                    To change your personal information, use the profile management feature.
                </p>

            </section>

            <!-- Change Password -->

            <section class="settings-section" id="password">

                <div class="section-heading">
                    <h2>Change Password</h2>
                    <p>Keep your account secure by updating your password.</p>
                </div>

                <form id="password-form">

                    <div class="form-group">
                        <label for="current-password">Current Password</label>
                        <input type="password" id="current-password"
                               placeholder="Enter current password" required>
                    </div>

                    <div class="form-group">
                        <label for="new-password">New Password</label>
                        <input type="password" id="new-password"
                               placeholder="Enter new password" required>
                    </div>

                    <div class="form-group">
                        <label for="confirm-password">Confirm New Password</label>
                        <input type="password" id="confirm-password"
                               placeholder="Confirm new password" required>
                    </div>

                    <button type="submit" class="save-btn">
                        Update Password
                    </button>

                </form>

            </section>

            <!-- Notifications -->

            <section class="settings-section" id="notifications">

                <div class="section-heading">
                    <h2>Notification Preferences</h2>
                    <p>Choose which updates you would like to receive.</p>
                </div>

                <div class="notification-item">
                    <div class="notification-info">
                        <h4>Email Notifications</h4>
                        <p>Receive important updates through email.</p>
                    </div>

                    <label class="switch">
                        <input type="checkbox" checked>
                        <span class="slider"></span>
                    </label>
                </div>

                <div class="notification-item">
                    <div class="notification-info">
                        <h4>Order Updates</h4>
                        <p>Get notifications about your order status.</p>
                    </div>

                    <label class="switch">
                        <input type="checkbox" checked>
                        <span class="slider"></span>
                    </label>
                </div>

                <div class="notification-item">
                    <div class="notification-info">
                        <h4>Promotional Offers</h4>
                        <p>Receive discounts and special offers.</p>
                    </div>

                    <label class="switch">
                        <input type="checkbox">
                        <span class="slider"></span>
                    </label>
                </div>

                <div class="notification-item">
                    <div class="notification-info">
                        <h4>Product Recommendations</h4>
                        <p>Discover products based on your interests.</p>
                    </div>

                    <label class="switch">
                        <input type="checkbox">
                        <span class="slider"></span>
                    </label>
                </div>

            </section>

            <!-- Privacy -->

            <section class="settings-section" id="privacy">

                <div class="section-heading">
                    <h2>Privacy Settings</h2>
                    <p>Manage how your information and preferences are used.</p>
                </div>

                <div class="notification-item">
                    <div class="notification-info">
                        <h4>Personalized Recommendations</h4>
                        <p>Allow product suggestions based on your activity.</p>
                    </div>

                    <label class="switch">
                        <input type="checkbox" checked>
                        <span class="slider"></span>
                    </label>
                </div>

            </section>

            <!-- Account Management -->

            <section class="settings-section" id="security">

                <div class="section-heading">
                    <h2>Account Management</h2>
                    <p>Manage your ShopEase account access.</p>
                </div>

                <div class="danger-zone">
                    <h3>Logout from ShopEase</h3>
                    <p>
                        You will be signed out of your current session.
                        You can log in again whenever you want.
                    </p>

                    <a href="${pageContext.request.contextPath}/logout"
                       class="logout-btn">
                        Logout
                    </a>
                </div>

            </section>

        </div>

    </div>

    <a href="${pageContext.request.contextPath}/home" class="back-home">
        ← Back to Home
    </a>

</div>

<script>
    // Settings navigation
    const navLinks = document.querySelectorAll(".nav-link");

    navLinks.forEach(link => {
        link.addEventListener("click", function() {
            navLinks.forEach(item => item.classList.remove("active"));
            this.classList.add("active");
        });
    });

    // Password form demonstration
    document.getElementById("password-form").addEventListener("submit", function(event) {
        event.preventDefault();

        const currentPassword = document.getElementById("current-password").value;
        const newPassword = document.getElementById("new-password").value;
        const confirmPassword = document.getElementById("confirm-password").value;

        if (newPassword.length < 8) {
            alert("New password must contain at least 8 characters.");
            return;
        }

        if (currentPassword === newPassword) {
            alert("New password must be different from your current password.");
            return;
        }

        if (newPassword !== confirmPassword) {
            alert("New password and confirm password do not match.");
            return;
        }

        alert("Password update functionality will be connected to the backend next.");
    });
</script>

</body>
</html>
