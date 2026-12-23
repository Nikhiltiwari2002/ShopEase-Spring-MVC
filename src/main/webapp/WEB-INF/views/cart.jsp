
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart | ShopEase</title>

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
            max-width: 1200px;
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
        }

        .cart-layout {
            display: grid;
            grid-template-columns: 1fr 350px;
            gap: 25px;
            align-items: start;
        }

        .cart-card, .summary-card {
            background: white;
            border-radius: 16px;
            padding: 25px;
            box-shadow: 0 5px 25px rgba(15, 23, 42, 0.05);
        }

        .section-title {
            font-size: 20px;
            color: #172554;
            margin-bottom: 22px;
        }

        .cart-item {
            display: grid;
            grid-template-columns: 110px 1fr;
            gap: 20px;
            padding: 20px 0;
            border-bottom: 1px solid #e2e8f0;
        }

        .cart-item:last-child {
            border-bottom: none;
        }

        .product-image {
            width: 110px;
            height: 110px;
            background: #f1f5f9;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 42px;
        }

        .product-info {
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            gap: 12px;
        }

        .product-info h3 {
            font-size: 16px;
            color: #1e293b;
            margin-bottom: 7px;
        }

        .product-info p {
            color: #64748b;
            font-size: 13px;
        }

        .product-bottom {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }

        .price {
            font-size: 18px;
            font-weight: 700;
            color: #172554;
        }

        .quantity-control {
            display: flex;
            align-items: center;
            gap: 12px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 5px 10px;
        }

        .quantity-control button {
            border: none;
            background: none;
            color: #4f46e5;
            font-size: 19px;
            font-weight: 600;
            cursor: pointer;
            width: 22px;
        }

        .quantity {
            font-weight: 600;
            min-width: 18px;
            text-align: center;
        }

        .remove-btn {
            color: #dc2626;
            background: none;
            border: none;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
        }

        .summary-card {
            position: sticky;
            top: 20px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 18px;
            font-size: 14px;
            color: #64748b;
        }

        .summary-row.total {
            border-top: 1px solid #e2e8f0;
            padding-top: 20px;
            margin-top: 20px;
            color: #172554;
            font-size: 18px;
            font-weight: 700;
        }

        .checkout-btn {
            display: block;
            text-align: center;
            background: #4f46e5;
            color: white;
            padding: 14px;
            text-decoration: none;
            border-radius: 9px;
            font-weight: 600;
            margin-top: 25px;
            transition: 0.2s;
        }

        .checkout-btn:hover {
            background: #3730a3;
        }

        .continue-shopping {
            display: block;
            text-align: center;
            color: #4f46e5;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            margin-top: 18px;
        }

        .empty-cart {
            text-align: center;
            padding: 45px 15px;
            display: none;
        }

        .empty-cart .icon {
            font-size: 55px;
            margin-bottom: 15px;
        }

        .empty-cart h3 {
            font-size: 21px;
            color: #172554;
            margin-bottom: 10px;
        }

        .empty-cart p {
            color: #64748b;
            margin-bottom: 20px;
        }

        @media(max-width: 850px) {
            .cart-layout {
                grid-template-columns: 1fr;
            }

            .summary-card {
                position: static;
            }
        }

        @media(max-width: 500px) {
            .container {
                margin: 20px auto;
                padding: 12px;
            }

            .cart-card, .summary-card {
                padding: 16px;
            }

            .cart-item {
                grid-template-columns: 75px 1fr;
                gap: 12px;
            }

            .product-image {
                width: 75px;
                height: 75px;
                font-size: 30px;
            }

            .product-bottom {
                align-items: flex-start;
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
        <h1>Shopping Cart</h1>
        <p>Review your items before proceeding to checkout.</p>
    </div>

    <div class="cart-layout">

        <!-- Cart Products -->
        <div class="cart-card">

            <h2 class="section-title">
                Your Items (<span id="item-count">2</span>)
            </h2>

            <div id="cart-items">

                <!-- Product 1 -->
                <div class="cart-item" data-price="2499">

                    <div class="product-image">🎧</div>

                    <div class="product-info">

                        <div>
                            <h3>Wireless Bluetooth Headphones</h3>
                            <p>Color: Black | Availability: In Stock</p>
                        </div>

                        <div class="product-bottom">

                            <span class="price">₹2,499</span>

                            <div class="quantity-control">
                                <button type="button" class="decrease">−</button>
                                <span class="quantity">1</span>
                                <button type="button" class="increase">+</button>
                            </div>

                            <button type="button" class="remove-btn">Remove</button>

                        </div>

                    </div>
                </div>

                <!-- Product 2 -->
                <div class="cart-item" data-price="3999">

                    <div class="product-image">⌚</div>

                    <div class="product-info">

                        <div>
                            <h3>Smart Watch Series</h3>
                            <p>Color: Midnight | Availability: In Stock</p>
                        </div>

                        <div class="product-bottom">

                            <span class="price">₹3,999</span>

                            <div class="quantity-control">
                                <button type="button" class="decrease">−</button>
                                <span class="quantity">1</span>
                                <button type="button" class="increase">+</button>
                            </div>

                            <button type="button" class="remove-btn">Remove</button>

                        </div>

                    </div>
                </div>

            </div>

            <div class="empty-cart" id="empty-cart">
                <div class="icon">🛒</div>
                <h3>Your cart is empty!</h3>
                <p>Looks like you haven't added anything to your cart yet.</p>

                <a href="${pageContext.request.contextPath}/home"
                   class="checkout-btn">
                    Start Shopping
                </a>
            </div>

        </div>

        <!-- Order Summary -->
        <div class="summary-card" id="summary-card">

            <h2 class="section-title">Order Summary</h2>

            <div class="summary-row">
                <span>Subtotal</span>
                <span id="subtotal">₹6,498</span>
            </div>

            <div class="summary-row">
                <span>Delivery Charges</span>
                <span id="delivery">₹50</span>
            </div>

            <div class="summary-row">
                <span>Discount</span>
                <span id="discount">₹0</span>
            </div>

            <div class="summary-row total">
                <span>Total Amount</span>
                <span id="total">₹6,548</span>
            </div>

            <a href="#" class="checkout-btn" id="checkout-btn">
                Proceed to Checkout →
            </a>

            <a href="${pageContext.request.contextPath}/home"
               class="continue-shopping">
                ← Continue Shopping
            </a>

        </div>

    </div>

</div>

<script>
    const cartItems = document.getElementById("cart-items");

    function updateCart() {
        const items = document.querySelectorAll(".cart-item");

        let subtotal = 0;
        let count = 0;

        items.forEach(item => {
            const price = Number(item.dataset.price);
            const quantity = Number(item.querySelector(".quantity").textContent);

            subtotal += price * quantity;
            count += quantity;
        });

        const delivery = count === 0 ? 0 : 50;
        const discount = 0;
        const total = subtotal + delivery - discount;

        document.getElementById("item-count").textContent = count;
        document.getElementById("subtotal").textContent = "₹" + subtotal.toLocaleString("en-IN");
        document.getElementById("delivery").textContent = "₹" + delivery;
        document.getElementById("discount").textContent = "₹" + discount;
        document.getElementById("total").textContent = "₹" + total.toLocaleString("en-IN");

        const isEmpty = count === 0;

        document.getElementById("empty-cart").style.display =
            isEmpty ? "block" : "none";

        document.getElementById("cart-items").style.display =
            isEmpty ? "none" : "block";

        document.getElementById("summary-card").style.display =
            isEmpty ? "none" : "block";
    }

    cartItems.addEventListener("click", function(event) {

        const item = event.target.closest(".cart-item");

        if (!item) return;

        const quantityElement = item.querySelector(".quantity");

        if (event.target.classList.contains("increase")) {
            quantityElement.textContent =
                Number(quantityElement.textContent) + 1;
        }

        if (event.target.classList.contains("decrease")) {
            const quantity = Number(quantityElement.textContent);

            if (quantity > 1) {
                quantityElement.textContent = quantity - 1;
            }
        }

        if (event.target.classList.contains("remove-btn")) {
            item.remove();
        }

        updateCart();
    });

    document.getElementById("checkout-btn").addEventListener("click", function(event) {
        event.preventDefault();
        alert("Checkout functionality will be implemented next.");
    });

    updateCart();
</script>

</body>
</html>
