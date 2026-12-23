<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Wishlist | ShopEase</title>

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
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 30px;
        }

        .page-header h1 {
            color: #172554;
            font-size: 30px;
            margin-bottom: 8px;
        }

        .page-header p {
            color: #64748b;
            font-size: 14px;
        }

        .wishlist-count {
            background: #ede9fe;
            color: #6d28d9;
            padding: 10px 17px;
            border-radius: 25px;
            font-size: 13px;
            font-weight: 600;
        }

        .wishlist-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }

        .product-card {
            background: white;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 5px 25px rgba(15, 23, 42, 0.05);
            transition: 0.25s;
        }

        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(15, 23, 42, 0.09);
        }

        .product-image {
            height: 220px;
            background: #f1f5f9;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 75px;
            position: relative;
        }

        .remove-wishlist {
            position: absolute;
            top: 14px;
            right: 14px;
            border: none;
            background: white;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            cursor: pointer;
            color: #dc2626;
            font-size: 19px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        }

        .product-details {
            padding: 20px;
        }

        .product-category {
            font-size: 12px;
            color: #818cf8;
            font-weight: 600;
            margin-bottom: 8px;
            text-transform: uppercase;
        }

        .product-details h3 {
            font-size: 17px;
            color: #172554;
            margin-bottom: 12px;
        }

        .product-price {
            font-size: 21px;
            color: #172554;
            font-weight: 700;
            margin-bottom: 12px;
        }

        .availability {
            font-size: 12px;
            color: #15803d;
            margin-bottom: 18px;
            font-weight: 600;
        }

        .product-actions {
            display: flex;
            gap: 10px;
        }

        .add-cart {
            flex: 1;
            background: #4f46e5;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 12px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
        }

        .add-cart:hover {
            background: #3730a3;
        }

        .view-product {
            text-decoration: none;
            color: #4f46e5;
            border: 1px solid #c7d2fe;
            padding: 12px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            text-align: center;
        }

        .empty-wishlist {
            display: none;
            background: white;
            padding: 70px 20px;
            text-align: center;
            border-radius: 16px;
        }

        .empty-wishlist .icon {
            font-size: 65px;
            margin-bottom: 20px;
        }

        .empty-wishlist h2 {
            color: #172554;
            margin-bottom: 10px;
        }

        .empty-wishlist p {
            color: #64748b;
            margin-bottom: 25px;
        }

        .shop-btn {
            display: inline-block;
            background: #4f46e5;
            color: white;
            padding: 13px 22px;
            border-radius: 9px;
            text-decoration: none;
            font-weight: 600;
        }

        .back-home {
            display: inline-block;
            margin-top: 30px;
            text-decoration: none;
            color: #4f46e5;
            font-size: 14px;
            font-weight: 600;
        }

        @media(max-width: 900px) {
            .wishlist-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 580px) {
            .container {
                margin: 20px auto;
                padding: 12px;
            }

            .wishlist-grid {
                grid-template-columns: 1fr;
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
        <div>
            <h1>My Wishlist ♡</h1>
            <p>Your favorite products, all in one place.</p>
        </div>

        <div class="wishlist-count">
            <span id="wishlist-count">3</span> Saved Items
        </div>
    </div>

    <!-- Wishlist Products -->
    <div class="wishlist-grid" id="wishlist-grid">

        <!-- Product 1 -->
        <div class="product-card">

            <div class="product-image">
                🎧

                <button type="button" class="remove-wishlist"
                        aria-label="Remove headphones from wishlist">♥</button>
            </div>

            <div class="product-details">
                <p class="product-category">Electronics</p>
                <h3>Wireless Bluetooth Headphones</h3>
                <div class="product-price">₹2,499</div>
                <p class="availability">● In Stock</p>

                <div class="product-actions">
                    <button type="button" class="add-cart">Add to Cart</button>
                    <a href="${pageContext.request.contextPath}/home"
                       class="view-product">View</a>
                </div>
            </div>

        </div>

        <!-- Product 2 -->
        <div class="product-card">

            <div class="product-image">
                ⌚

                <button type="button" class="remove-wishlist"
                        aria-label="Remove smartwatch from wishlist">♥</button>
            </div>

            <div class="product-details">
                <p class="product-category">Accessories</p>
                <h3>Smart Watch Series</h3>
                <div class="product-price">₹3,999</div>
                <p class="availability">● In Stock</p>

                <div class="product-actions">
                    <button type="button" class="add-cart">Add to Cart</button>
                    <a href="${pageContext.request.contextPath}/home"
                       class="view-product">View</a>
                </div>
            </div>

        </div>

        <!-- Product 3 -->
        <div class="product-card">

            <div class="product-image">
                👟

                <button type="button" class="remove-wishlist"
                        aria-label="Remove sneakers from wishlist">♥</button>
            </div>

            <div class="product-details">
                <p class="product-category">Fashion</p>
                <h3>Men's Casual Sneakers</h3>
                <div class="product-price">₹1,899</div>
                <p class="availability">● In Stock</p>

                <div class="product-actions">
                    <button type="button" class="add-cart">Add to Cart</button>
                    <a href="${pageContext.request.contextPath}/home"
                       class="view-product">View</a>
                </div>
            </div>

        </div>

    </div>

    <!-- Empty Wishlist -->
    <div class="empty-wishlist" id="empty-wishlist">
        <div class="icon">♡</div>
        <h2>Your Wishlist is Empty</h2>
        <p>You haven't saved any products yet. Explore our collection!</p>

        <a href="${pageContext.request.contextPath}/home" class="shop-btn">
            Explore Products
        </a>
    </div>

    <a href="${pageContext.request.contextPath}/home" class="back-home">
        ← Back to Home
    </a>

</div>

<script>
    const wishlistGrid = document.getElementById("wishlist-grid");

    function updateWishlist() {
        const products = document.querySelectorAll(".product-card");
        const count = products.length;

        document.getElementById("wishlist-count").textContent = count;

        document.getElementById("wishlist-grid").style.display =
            count === 0 ? "none" : "grid";

        document.getElementById("empty-wishlist").style.display =
            count === 0 ? "block" : "none";
    }

    wishlistGrid.addEventListener("click", function(event) {

        const removeButton = event.target.closest(".remove-wishlist");

        if (removeButton) {
            const productCard = removeButton.closest(".product-card");
            productCard.remove();
            updateWishlist();
            return;
        }

        const cartButton = event.target.closest(".add-cart");

        if (cartButton) {
            alert("Add to Cart functionality will be connected next.");
        }
    });

    updateWishlist();
</script>

</body>
</html>