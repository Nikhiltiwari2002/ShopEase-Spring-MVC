<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile | ShopEase</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: #f4f6fb;
            color: #1e293b;
        }

        .profile-container {
            max-width: 1100px;
            margin: 50px auto;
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
            font-size: 15px;
        }

        .profile-card {
            background: #fff;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 8px 30px rgba(15, 23, 42, 0.07);
        }

        .profile-banner {
            height: 180px;
            background: linear-gradient(120deg, #1e3a8a, #4f46e5, #7c3aed);
            position: relative;
        }

        .profile-content {
            padding: 0 40px 35px;
        }

        .profile-avatar {
            width: 115px;
            height: 115px;
            border-radius: 50%;
            background: #fff;
            border: 6px solid #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #4f46e5;
            font-size: 42px;
            font-weight: 700;
            margin-top: -58px;
            position: relative;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .profile-heading {
            margin-top: 18px;
            margin-bottom: 30px;
        }

        .profile-heading h2 {
            font-size: 25px;
            color: #172554;
        }

        .profile-heading p {
            color: #64748b;
            margin-top: 6px;
        }

        .status {
            display: inline-block;
            margin-top: 12px;
            padding: 7px 14px;
            border-radius: 20px;
            background: #dcfce7;
            color: #15803d;
            font-size: 12px;
            font-weight: 600;
        }

        .section-title {
            font-size: 19px;
            margin-bottom: 20px;
            color: #172554;
        }

        .details-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .detail-box {
            padding: 20px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            background: #fafbff;
            transition: 0.25s;
        }

        .detail-box:hover {
            border-color: #818cf8;
            transform: translateY(-3px);
        }

        .detail-label {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 9px;
        }

        .detail-value {
            font-size: 16px;
            font-weight: 600;
            color: #1e293b;
            overflow-wrap: anywhere;
        }

        .profile-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 22px;
            border-radius: 9px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: 0.25s;
        }

        .btn-primary {
            background: #4f46e5;
            color: white;
        }

        .btn-primary:hover {
            background: #3730a3;
        }

        .btn-outline {
            border: 1px solid #cbd5e1;
            color: #334155;
            background: white;
        }

        .btn-outline:hover {
            background: #f1f5f9;
        }

        @media(max-width: 650px) {
            .profile-container {
                margin: 20px auto;
                padding: 12px;
            }

            .profile-content {
                padding: 0 20px 25px;
            }

            .details-grid {
                grid-template-columns: 1fr;
            }

            .page-header h1 {
                font-size: 25px;
            }
        }
    </style>
</head>

<body>

<div class="profile-container">

    <div class="page-header">
        <h1>My Profile</h1>
        <p>Manage your personal information and account details.</p>
    </div>

    <div class="profile-card">

        <div class="profile-banner"></div>

        <div class="profile-content">

            <div class="profile-avatar">
                <c:out value="${sessionScope.loggedInCustomerName.substring(0,1).toUpperCase()}"/>
            </div>

            <div class="profile-heading">
                <h2>
                    <c:out value="${sessionScope.loggedInCustomerName}"/>
                </h2>

                <p>
                    <c:out value="${sessionScope.loggedInCustomerEmail}"/>
                </p>

                <span class="status">● Active Customer</span>
            </div>

            <h3 class="section-title">Personal Information</h3>

            <div class="details-grid">

                <div class="detail-box">
                    <div class="detail-label">Full Name</div>
                    <div class="detail-value">
                        <c:out value="${sessionScope.loggedInCustomerName}"/>
                    </div>
                </div>

                <div class="detail-box">
                    <div class="detail-label">Email Address</div>
                    <div class="detail-value">
                        <c:out value="${sessionScope.loggedInCustomerEmail}"/>
                    </div>
                </div>

                <div class="detail-box">
                    <div class="detail-label">Phone Number</div>
                    <div class="detail-value">
                        <c:choose>
                            <c:when test="${not empty sessionScope.loggedInCustomerPhone}">
                                <c:out value="${sessionScope.loggedInCustomerPhone}"/>
                            </c:when>
                            <c:otherwise>
                                Not available
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <div class="detail-box">
                    <div class="detail-label">Account Status</div>
                    <div class="detail-value">Active</div>
                </div>

            </div>

            <div class="profile-actions">
                <a href="${pageContext.request.contextPath}/home"
                   class="btn btn-primary">
                    Back to Home
                </a>

                <a href="${pageContext.request.contextPath}/logout"
                   class="btn btn-outline">
                    Logout
                </a>
            </div>

        </div>
    </div>

</div>

</body>
</html>