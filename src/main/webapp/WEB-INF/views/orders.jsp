<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders | ShopEase</title>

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
            max-width: 1150px;
            margin: 45px auto;
            padding: 20px;
        }

        .page-header {
            margin-bottom: 30px;
        }

        .page-header h1 {
            color: #172554;
            font-size: 30px;
            margin-bottom: 8px;
        }

        .page-header p {
            color: #64748b;
        }

        .order-summary {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }

        .summary-card {
            background: white;
            padding: 24px;
            border-radius: 14px;
            box-shadow: 0 5px 20px rgba(15, 23, 42, 0.05);
        }

        .summary-card p {
            color: #64748b;
            font-size: 14px;
            margin-bottom: 12px;
        }

        .summary-card h2 {
            color: #172554;
            font-size: 28px;
        }

        .orders-card {
            background: white;
            border-radius: 16px;
            padding: 25px;
            box-shadow: 0 5px 25px rgba(15, 23, 42, 0.05);
        }

        .orders-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 22px;
            gap: 15px;
        }

        .orders-heading h2 {
            color: #172554;
            font-size: 21px;
        }

        .order {
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 18px;
            transition: 0.2s;
        }

        .order:hover {
            border-color: #818cf8;
            box-shadow: 0 4px 15px rgba(79, 70, 229, 0.06);
        }

        .order-top {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 15px;
            padding-bottom: 17px;
            border-bottom: 1px solid #e2e8f0;
        }

        .order-label {
            font-size: 12px;
            color: #94a3b8;
            margin-bottom: 7px;
        }

        .order-value {
            font-size: 14px;
            font-weight: 600;
            color: #334155;
        }

        .status {
            display: inline-block;
            padding: 7px 13px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .delivered {
            background: #dcfce7;
            color: #15803d;
        }

        .shipped {
            background: #dbeafe;
            color: #1d4ed8;
        }

        .pending {
            background: #fef3c7;
            color: #b45309;
        }

        .order-bottom {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            padding-top: 18px;
        }

        .product-info h3 {
            font-size: 15px;
            color: #1e293b;
            margin-bottom: 6px;
        }

        .product-info p {
            color: #64748b;
            font-size: 13px;
        }

        .order-actions {
            display: flex;
            align-items: center;
            gap: 18px;
        }

        .amount {
            font-size: 17px;
            font-weight: 700;
            color: #172554;
        }

        .view-btn {
            text-decoration: none;
            background: #4f46e5;
            color: white;
            padding: 10px 16px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            transition: 0.2s;
        }

        .view-btn:hover {
            background: #3730a3;
        }

        .back-btn {
            display: inline-block;
            margin-top: 25px;
            text-decoration: none;
            color: #4f46e5;
            font-weight: 600;
            font-size: 14px;
        }

        @media(max-width: 700px) {
            .order-summary {
                grid-template-columns: 1fr;
            }

            .container {
                margin: 20px auto;
                padding: 12px;
            }

            .orders-card {
                padding: 16px;
            }

            .orders-heading h2 {
                font-size: 18px;
            }

            .order-actions {
                width: 100%;
                justify-content: space-between;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <div class="page-header">
        <h1>My Orders</h1>
        <p>Track your purchases and view your order history.</p>
    </div>

    <!-- Order Summary -->
    <div class="order-summary">

        <div class="summary-card">
            <p>Total Orders</p>
            <h2>${totalOrders}</h2>
        </div>

        <div class="summary-card">
            <p>Delivered Orders</p>
            <h2>${deliveredOrders}</h2>
        </div>

        <div class="summary-card">
            <p>Active Orders</p>
            <h2>${activeOrders}</h2>
        </div>

    </div>

    <!-- Orders List -->
    <div class="orders-card">

        <div class="orders-heading">
            <h2>Recent Orders</h2>
        </div>

        <!-- Order 1 -->
        <c:forEach var="order" items="${orders}">

            <div class="order">

                <div class="order-top">

                    <div>
                        <p class="order-label">Order ID</p>
                        <p class="order-value">
                            #<c:out value="${order.ORDER_ID}"/>
                        </p>
                    </div>

                    <div>
                        <p class="order-label">Order Date</p>
                        <p class="order-value">
                            <c:out value="${order.ORDER_DATE}"/>
                        </p>
                    </div>

                    <div>
                        <p class="order-label">Payment</p>
                        <p class="order-value">
                            <c:out value="${order.PAYMENT_STATUS}" default="Not Available"/>
                        </p>
                    </div>

                    <div>
                        <p class="order-label">Order Status</p>

                        <c:choose>
                            <c:when test="${order.ORDER_STATUS == 'DELIVERED'}">
                                <span class="status delivered">Delivered</span>
                            </c:when>
                            <c:when test="${order.ORDER_STATUS == 'SHIPPED'}">
                                <span class="status shipped">Shipped</span>
                            </c:when>
                            <c:when test="${order.ORDER_STATUS == 'PENDING'}">
                                <span class="status pending">Pending</span>
                            </c:when>
                            <c:when test="${order.ORDER_STATUS == 'CONFIRMED'}">
                                <span class="status confirmed">Confirmed</span>
                            </c:when>
                            <c:when test="${order.ORDER_STATUS == 'CANCELLED'}">
                                <span class="status cancelled">Cancelled</span>
                            </c:when>
                            <c:otherwise>
                                <span class="status">
                                    <c:out value="${order.ORDER_STATUS}"/>
                                </span>
                            </c:otherwise>
                        </c:choose>

                    </div>

                </div>

                <div class="order-bottom">

                    <div class="product-info">
                        <h3>Order Summary</h3>
                        <p>Order ID: #<c:out value="${order.ORDER_ID}"/></p>
                    </div>

                    <div class="order-actions">
                        <span class="amount">
                            ₹<c:out value="${order.TOTAL_AMOUNT}"/>
                        </span>
                    </div>

                </div>

            </div>

        </c:forEach>

        <c:if test="${empty orders}">
            <div class="empty-orders">
                <p>No orders found. Start shopping to place your first order!</p>
            </div>
        </c:if>

        </div>

    </div>

    </div>

    <a href="${pageContext.request.contextPath}/home" class="back-btn">
        ← Back to Home
    </a>

</div>

</body>
</html>
