<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Dashboard | ShopEase</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #f5f7fc;
            color: #1e293b;
        }

        .dashboard {
            width: min(100% - 32px, 1250px);
            margin: 35px auto;
        }

        .welcome {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            padding: 32px;
            margin-bottom: 28px;
            color: #fff;
            background: linear-gradient(120deg, #4338ca, #7c3aed);
            border-radius: 18px;
        }

        .welcome h1 {
            margin-bottom: 9px;
            font-size: 27px;
        }

        .welcome p {
            color: #e0e7ff;
            font-size: 14px;
            line-height: 1.5;
        }

        .welcome-icon {
            flex-shrink: 0;
            font-size: 55px;
        }

        .section-title {
            margin-bottom: 18px;
            color: #172554;
            font-size: 20px;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 18px;
            margin-bottom: 32px;
        }

        .stat-card {
            min-width: 0;
            padding: 23px;
            background: #fff;
            border: 1px solid #eef2f7;
            border-radius: 14px;
            box-shadow: 0 4px 18px rgba(15, 23, 42, 0.04);
            transition: transform 0.25s ease, box-shadow 0.25s ease;
        }

        .stat-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 25px rgba(15, 23, 42, 0.08);
        }

        .stat-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 45px;
            height: 45px;
            margin-bottom: 17px;
            border-radius: 12px;
            font-size: 22px;
        }

        .purple { background: #ede9fe; }
        .orange { background: #ffedd5; }
        .pink { background: #fce7f3; }
        .blue { background: #dbeafe; }

        .stat-card h2 {
            margin-bottom: 5px;
            color: #172554;
            font-size: 27px;
        }

        .stat-card p {
            color: #64748b;
            font-size: 13px;
        }

        .content-grid {
            display: grid;
            grid-template-columns: minmax(0, 1.5fr) minmax(280px, 1fr);
            align-items: start;
            gap: 22px;
        }

        .panel {
            min-width: 0;
            padding: 23px;
            background: #fff;
            border: 1px solid #eef2f7;
            border-radius: 15px;
            box-shadow: 0 4px 18px rgba(15, 23, 42, 0.04);
        }

        .panel-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
        }

        .panel-header h2 {
            color: #172554;
            font-size: 18px;
        }

        .view-all {
            flex-shrink: 0;
            color: #4f46e5;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
        }

        .view-all:hover {
            text-decoration: underline;
        }

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        .order-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
            white-space: nowrap;
        }

        .order-table th {
            padding: 13px 10px;
            color: #94a3b8;
            border-bottom: 1px solid #e2e8f0;
            font-size: 12px;
            font-weight: 600;
        }

        .order-table td {
            padding: 16px 10px;
            color: #475569;
            border-bottom: 1px solid #f1f5f9;
            font-size: 13px;
        }

        .order-table tbody tr:last-child td {
            border-bottom: none;
        }

        .empty-orders {
            padding: 22px 10px !important;
            color: #94a3b8 !important;
            text-align: center;
        }

        .quick-actions {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 13px;
        }

        .action-card {
            display: block;
            min-width: 0;
            padding: 18px 12px;
            color: #334155;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            text-decoration: none;
            transition: transform 0.2s ease, background 0.2s ease, border-color 0.2s ease;
        }

        .action-card:hover {
            transform: translateY(-2px);
            background: #f5f3ff;
            border-color: #818cf8;
        }

        .action-card span {
            display: block;
            margin-bottom: 10px;
            font-size: 24px;
        }

        .action-card h4 {
            margin-bottom: 5px;
            font-size: 13px;
        }

        .action-card p {
            color: #94a3b8;
            font-size: 11px;
            line-height: 1.4;
        }

        .account-panel {
            margin-top: 22px;
        }

        .account-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(min(100%, 220px), 1fr));
            align-items: stretch;
            gap: 18px;
        }

        .detail {
            min-width: 0;
            padding: 18px;
            background: #f8fafc;
            border: 1px solid #eef2f7;
            border-radius: 12px;
            transition: transform 0.2s ease, background 0.2s ease;
        }

        .detail:hover {
            transform: translateY(-2px);
            background: #f1f5f9;
        }

        .detail p {
            margin-bottom: 9px;
            color: #94a3b8;
            font-size: 12px;
        }

        .detail h4 {
            color: #334155;
            font-size: 14px;
            font-weight: 600;
            line-height: 1.5;
            overflow-wrap: anywhere;
        }

        @media (max-width: 950px) {
            .stats-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .content-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 600px) {
            .dashboard {
                width: min(100% - 24px, 1250px);
                margin: 15px auto;
            }

            .welcome {
                padding: 24px;
            }

            .welcome h1 {
                font-size: 21px;
            }

            .welcome-icon {
                font-size: 38px;
            }

            .stats-grid {
                gap: 12px;
            }

            .stat-card {
                padding: 16px;
            }

            .stat-card h2 {
                font-size: 23px;
            }

            .panel {
                padding: 15px;
            }

            .panel-header {
                align-items: flex-start;
            }

            .order-table th,
            .order-table td {
                padding: 12px 7px;
                font-size: 11px;
            }

            .account-details {
                grid-template-columns: 1fr;
                gap: 12px;
            }
        }

        @media (max-width: 380px) {
            .stats-grid {
                grid-template-columns: 1fr;
            }

            .welcome {
                padding: 20px;
            }

            .welcome-icon {
                font-size: 30px;
            }

            .quick-actions {
                grid-template-columns: 1fr;
            }
        }
        .status {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 7px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.3px;
            text-transform: uppercase;
        }

        .status::before {
            content: "";
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: currentColor;
        }

        .status.delivered {
            background-color: #dcfce7;
            color: #15803d;
        }

        .status.shipped {
            background-color: #dbeafe;
            color: #1d4ed8;
        }

        .status.pending {
            background-color: #fef3c7;
            color: #b45309;
        }

        .status.confirmed {
            background-color: #ede9fe;
            color: #6d28d9;
        }

        .status.cancelled {
            background-color: #fee2e2;
            color: #b91c1c;
        }
    </style>
</head>

<body>

<div class="dashboard">

    <!-- Welcome Section -->
    <section class="welcome">
        <div>
            <h1>
                Welcome back,
                <c:out value="${sessionScope.loggedInCustomerName}" />! 👋
            </h1>
            <p>Here's what's happening with your ShopEase account today.</p>
        </div>

        <div class="welcome-icon" aria-hidden="true">🛍️</div>
    </section>

    <!-- Statistics -->
    <h2 class="section-title">Your Overview</h2>

    <section class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon purple" aria-hidden="true">📦</div>
            <h2><c:out value="${totalOrders}" default="0" /></h2>
            <p>Total Orders</p>
        </div>

        <div class="stat-card">
            <div class="stat-icon orange" aria-hidden="true">🚚</div>
            <h2><c:out value="${pendingOrders}" default="0" /></h2>
            <p>Pending Orders</p>
        </div>

        <div class="stat-card">
            <div class="stat-icon pink" aria-hidden="true">❤️</div>
            <h2><c:out value="${wishlistItems}" default="0" /></h2>
            <p>Wishlist Items</p>
        </div>

        <div class="stat-card">
            <div class="stat-icon blue" aria-hidden="true">🛒</div>
            <h2><c:out value="${cartItems}" default="0" /></h2>
            <p>Cart Items</p>
        </div>
    </section>

    <!-- Main Content -->
    <section class="content-grid">

        <!-- Recent Orders -->
        <div class="panel">
            <div class="panel-header">
                <h2>Recent Orders</h2>
                <a href="${pageContext.request.contextPath}/customer/orders"
                   class="view-all">
                    View All →
                </a>
            </div>

            <div class="table-wrapper">
                <table class="order-table">
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Date</th>
                            <th>Amount</th>
                            <th>Status</th>
                        </tr>
                    </thead>

                    <tbody>
                        <c:forEach var="order" items="${recentOrders}">
                            <tr>
                                <td>#<c:out value="${order.ORDER_ID}" /></td>
                                <td><c:out value="${order.ORDER_DATE}" /></td>
                                <td>₹<c:out value="${order.TOTAL_AMOUNT}" /></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${order.ORDER_STATUS == 'DELIVERED'}">
                                            <span class="status delivered">DELIVERED</span>
                                        </c:when>
                                        <c:when test="${order.ORDER_STATUS == 'SHIPPED'}">
                                            <span class="status shipped">SHIPPED</span>
                                        </c:when>
                                        <c:when test="${order.ORDER_STATUS == 'PENDING'}">
                                            <span class="status pending">PENDING</span>
                                        </c:when>
                                        <c:when test="${order.ORDER_STATUS == 'CONFIRMED'}">
                                            <span class="status confirmed">CONFIRMED</span>
                                        </c:when>
                                        <c:when test="${order.ORDER_STATUS == 'CANCELLED'}">
                                            <span class="status cancelled">CANCELLED</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status">
                                                <c:out value="${order.ORDER_STATUS}"/>
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>

                        <c:if test="${empty recentOrders}">
                            <tr>
                                <td colspan="4" class="empty-orders">
                                    No recent orders found.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Quick Actions -->
        <div class="panel">
            <div class="panel-header">
                <h2>Quick Actions</h2>
            </div>

            <div class="quick-actions">
                <a href="${pageContext.request.contextPath}/customer/profile"
                   class="action-card">
                    <span aria-hidden="true">👤</span>
                    <h4>My Profile</h4>
                    <p>View your account</p>
                </a>

                <a href="${pageContext.request.contextPath}/customer/orders"
                   class="action-card">
                    <span aria-hidden="true">📦</span>
                    <h4>My Orders</h4>
                    <p>Track your orders</p>
                </a>

                <a href="${pageContext.request.contextPath}/cart"
                   class="action-card">
                    <span aria-hidden="true">🛒</span>
                    <h4>Shopping Cart</h4>
                    <p>View cart items</p>
                </a>

                <a href="${pageContext.request.contextPath}/customer/wishlist"
                   class="action-card">
                    <span aria-hidden="true">❤️</span>
                    <h4>My Wishlist</h4>
                    <p>Saved products</p>
                </a>

                <a href="${pageContext.request.contextPath}/customer/addresses"
                   class="action-card">
                    <span aria-hidden="true">📍</span>
                    <h4>My Addresses</h4>
                    <p>Manage addresses</p>
                </a>

                <a href="${pageContext.request.contextPath}/customer/settings"
                   class="action-card">
                    <span aria-hidden="true">⚙️</span>
                    <h4>Settings</h4>
                    <p>Manage preferences</p>
                </a>
            </div>
        </div>

    </section>

    <!-- Account Information -->
    <section class="panel account-panel">
        <div class="panel-header">
            <h2>Account Information</h2>
            <a href="${pageContext.request.contextPath}/customer/profile"
               class="view-all">
                View Profile →
            </a>
        </div>

        <div class="account-details">
            <div class="detail">
                <p>Customer Name</p>
                <h4>
                    <c:out value="${customer.firstName}" />
                    <c:out value="${customer.lastName}" />
                </h4>
            </div>

            <div class="detail">
                <p>Email Address</p>
                <h4><c:out value="${customer.email}" default="Not provided" /></h4>
            </div>

            <div class="detail">
                <p>Phone Number</p>
                <h4><c:out value="${customer.phone}" default="Not provided" /></h4>
            </div>
        </div>
    </section>

</div>

</body>
</html>
