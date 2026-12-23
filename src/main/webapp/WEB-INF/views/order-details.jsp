<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Order Details | ShopEase</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f5f6fa;
            color: #252b42;
        }

        .page-container {
            max-width: 1150px;
            margin: 35px auto;
            padding: 0 20px;
        }

        /* Page Header */

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 25px;
        }

        .page-header h1 {
            font-size: 26px;
        }

        .back-button {
            text-decoration: none;
            background: #5146c8;
            color: #fff;
            padding: 11px 18px;
            border-radius: 7px;
            font-size: 14px;
            transition: background 0.2s;
        }

        .back-button:hover {
            background: #4035a8;
        }

        /* Common Card */

        .card {
            background: #fff;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 22px;
            box-shadow: 0 3px 15px rgba(0, 0, 0, 0.05);
        }

        .card h2 {
            font-size: 19px;
            margin-bottom: 22px;
        }

        /* Order Information */

        .order-info {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
            gap: 22px;
        }

        .info-label {
            display: block;
            color: #777d90;
            font-size: 13px;
            margin-bottom: 8px;
        }

        .info-value {
            font-size: 15px;
            font-weight: 600;
            overflow-wrap: anywhere;
        }

        /* Status Badges */

        .status {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .PENDING {
            background: #fff3cd;
            color: #856404;
        }

        .CONFIRMED {
            background: #dbeafe;
            color: #1d4ed8;
        }

        .SHIPPED {
            background: #e0e7ff;
            color: #4338ca;
        }

        .DELIVERED {
            background: #dcfce7;
            color: #166534;
        }

        .CANCELLED {
            background: #fee2e2;
            color: #b91c1c;
        }

        /* Order Tracking */

        .tracking-container {
            display: flex;
            justify-content: space-between;
            position: relative;
            gap: 10px;
            margin: 35px 10px 15px;
        }

        .tracking-container::before {
            content: "";
            position: absolute;
            height: 3px;
            background: #e5e7eb;
            top: 16px;
            left: 12%;
            right: 12%;
        }

        .tracking-step {
            flex: 1;
            text-align: center;
            position: relative;
            z-index: 1;
        }

        .tracking-circle {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            background: #e5e7eb;
            color: #777;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 10px;
            font-weight: bold;
        }

        .tracking-step.completed .tracking-circle {
            background: #16a34a;
            color: #fff;
        }

        .tracking-step.active .tracking-circle {
            background: #5146c8;
            color: #fff;
        }

        .tracking-label {
            font-size: 13px;
            font-weight: 600;
            color: #777;
        }

        .tracking-step.completed .tracking-label,
        .tracking-step.active .tracking-label {
            color: #252b42;
        }

        .tracking-note {
            text-align: center;
            color: #777d90;
            font-size: 13px;
            margin-top: 22px;
        }

        .cancelled-message {
            padding: 18px;
            background: #fee2e2;
            color: #b91c1c;
            border-radius: 8px;
            font-weight: 600;
        }

        /* Product Table */

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        .product-table {
            width: 100%;
            border-collapse: collapse;
        }

        .product-table th,
        .product-table td {
            padding: 15px 12px;
            text-align: left;
            border-bottom: 1px solid #eee;
            font-size: 14px;
            white-space: nowrap;
        }

        .product-table th {
            background: #f8f8fc;
            color: #666b7c;
            font-weight: 600;
        }

        .product-name {
            font-weight: 600;
            white-space: normal !important;
        }

        .product-image {
            width: 55px;
            height: 55px;
            object-fit: cover;
            border-radius: 8px;
            background: #f2f2f2;
        }

        .empty-message {
            text-align: center;
            padding: 30px;
            color: #777d90;
        }

        /* Order Total */

        .total-section {
            display: flex;
            justify-content: flex-end;
            margin-top: 20px;
        }

        .total-box {
            width: 280px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            padding: 16px;
            background: #f7f6ff;
            border-radius: 8px;
            font-weight: 700;
        }

        .total-amount {
            color: #5146c8;
            font-size: 18px;
        }

        /* Responsive Design */

        @media (max-width: 650px) {
            .page-container {
                margin: 22px auto;
                padding: 0 12px;
            }

            .page-header h1 {
                font-size: 22px;
            }

            .card {
                padding: 17px;
            }

            .tracking-container {
                margin-left: 0;
                margin-right: 0;
                gap: 3px;
            }

            .tracking-label {
                font-size: 10px;
            }

            .tracking-circle {
                width: 30px;
                height: 30px;
                font-size: 12px;
            }

            .tracking-container::before {
                top: 14px;
            }

            .total-box {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<c:set var="status" value="${order.ORDER_STATUS}"/>

<div class="page-container">

    <!-- Page Header -->

    <div class="page-header">

        <h1>Order Details</h1>

        <a href="${pageContext.request.contextPath}/customer/orders"
           class="back-button">
            Back to Orders
        </a>

    </div>

    <!-- Order Information -->

    <div class="card">

        <h2>Order Information</h2>

        <div class="order-info">

            <div>
                <span class="info-label">Order ID</span>
                <span class="info-value">
                    #<c:out value="${order.ORDER_ID}"/>
                </span>
            </div>

            <div>
                <span class="info-label">Order Date</span>
                <span class="info-value">
                    <c:out value="${order.ORDER_DATE}"/>
                </span>
            </div>

            <div>
                <span class="info-label">Order Status</span>
                <span class="status ${status}">
                    <c:out value="${status}"/>
                </span>
            </div>

            <div>
                <span class="info-label">Payment Status</span>
                <span class="info-value">
                    <c:out value="${order.PAYMENT_STATUS}"/>
                </span>
            </div>

            <div>
                <span class="info-label">Total Amount</span>
                <span class="info-value">
                    ₹<c:out value="${order.TOTAL_AMOUNT}"/>
                </span>
            </div>

        </div>

    </div>

    <!-- Order Tracking -->

    <div class="card">

        <h2>Order Tracking</h2>

        <c:choose>

            <c:when test="${status == 'CANCELLED'}">

                <div class="cancelled-message">
                    This order has been cancelled.
                </div>

            </c:when>

            <c:when test="${status == 'PENDING'
                         || status == 'CONFIRMED'
                         || status == 'SHIPPED'
                         || status == 'DELIVERED'}">

                <div class="tracking-container">

                    <!-- Pending -->

                    <div class="tracking-step ${status == 'PENDING' ? 'active' : 'completed'}">

                        <div class="tracking-circle">
                            <c:choose>
                                <c:when test="${status == 'PENDING'}">1</c:when>
                                <c:otherwise>✓</c:otherwise>
                            </c:choose>
                        </div>

                        <div class="tracking-label">Pending</div>

                    </div>

                    <!-- Confirmed -->

                    <div class="tracking-step ${status == 'CONFIRMED' ? 'active' : ''} ${status == 'SHIPPED' || status == 'DELIVERED' ? 'completed' : ''}">

                        <div class="tracking-circle">
                            <c:choose>
                                <c:when test="${status == 'CONFIRMED'}">2</c:when>
                                <c:when test="${status == 'SHIPPED' || status == 'DELIVERED'}">✓</c:when>
                                <c:otherwise>2</c:otherwise>
                            </c:choose>
                        </div>

                        <div class="tracking-label">Confirmed</div>

                    </div>

                    <!-- Shipped -->

                    <div class="tracking-step ${status == 'SHIPPED' ? 'active' : ''} ${status == 'DELIVERED' ? 'completed' : ''}">

                        <div class="tracking-circle">
                            <c:choose>
                                <c:when test="${status == 'SHIPPED'}">3</c:when>
                                <c:when test="${status == 'DELIVERED'}">✓</c:when>
                                <c:otherwise>3</c:otherwise>
                            </c:choose>
                        </div>

                        <div class="tracking-label">Shipped</div>

                    </div>

                    <!-- Delivered -->

                    <div class="tracking-step ${status == 'DELIVERED' ? 'completed' : ''}">

                        <div class="tracking-circle">
                            <c:choose>
                                <c:when test="${status == 'DELIVERED'}">✓</c:when>
                                <c:otherwise>4</c:otherwise>
                            </c:choose>
                        </div>

                        <div class="tracking-label">Delivered</div>

                    </div>

                </div>

                <p class="tracking-note">
                    Your order progress is displayed according to its current status.
                </p>

            </c:when>

            <c:otherwise>

                <div class="empty-message">
                    Tracking information is not available for this order status.
                </div>

            </c:otherwise>

        </c:choose>

    </div>

    <!-- Ordered Products -->

    <div class="card">

        <h2>Ordered Products</h2>

        <c:choose>

            <c:when test="${not empty orderItems}">

                <div class="table-wrapper">

                    <table class="product-table">

                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Product Name</th>
                                <th>Unit Price</th>
                                <th>Quantity</th>
                                <th>Subtotal</th>
                            </tr>
                        </thead>

                        <tbody>

                            <c:forEach var="item" items="${orderItems}">

                                <tr>

                                    <td>

                                        <c:choose>

                                            <c:when test="${not empty item.IMAGE_URL}">

                                                <img
                                                    src="<c:out value='${item.IMAGE_URL}'/>"
                                                    alt="Product image"
                                                    class="product-image">

                                            </c:when>

                                            <c:otherwise>

                                                <div class="product-image"></div>

                                            </c:otherwise>

                                        </c:choose>

                                    </td>

                                    <td class="product-name">
                                        <c:out value="${item.PRODUCT_NAME}"/>
                                    </td>

                                    <td>
                                        ₹<c:out value="${item.UNIT_PRICE}"/>
                                    </td>

                                    <td>
                                        <c:out value="${item.QUANTITY}"/>
                                    </td>

                                    <td>
                                        ₹<c:out value="${item.LINE_TOTAL}"/>
                                    </td>

                                </tr>

                            </c:forEach>

                        </tbody>

                    </table>

                </div>

                <!-- Order Total -->

                <div class="total-section">

                    <div class="total-box">

                        <span>Order Total</span>

                        <span class="total-amount">
                            ₹<c:out value="${order.TOTAL_AMOUNT}"/>
                        </span>

                    </div>

                </div>

            </c:when>

            <c:otherwise>

                <div class="empty-message">
                    No products found for this order.
                </div>

            </c:otherwise>

        </c:choose>

    </div>

</div>

</body>
</html>
