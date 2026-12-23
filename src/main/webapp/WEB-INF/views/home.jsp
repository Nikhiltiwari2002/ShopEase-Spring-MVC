<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ShopEase | Online Shopping</title>

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <style>
        :root {
            --primary: #635bff;
            --primary-dark: #5145cd;
            --sidebar-width: 270px;
            --sidebar-collapsed-width: 85px;
            --sidebar-bg: #17132f;
            --sidebar-text: #e2e8f0;
            --sidebar-muted: #a5a0bd;
            --transition: 0.3s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f8f9fc;
            color: #222;
        }

        body.sidebar-open {
            overflow: hidden;
        }

        /* PAGE LAYOUT */

        .se-page-shell {
            min-height: 100vh;
            margin-left: var(--sidebar-width);
            transition: margin-left var(--transition);
        }

        body.sidebar-collapsed .se-page-shell {
            margin-left: var(--sidebar-collapsed-width);
        }

        /* SIDEBAR */

        .se-sidebar {
            position: fixed;
            top: 0;
            left: 0;
            z-index: 2000;

            display: flex;
            flex-direction: column;

            width: var(--sidebar-width);
            height: 100vh;
            height: 100dvh;

            color: var(--sidebar-text);

            background: linear-gradient(
                180deg,
                #17132f 0%,
                #21194b 55%,
                #172c58 100%
            );

            box-shadow: 5px 0 25px rgba(15, 10, 40, 0.18);

            transition: width var(--transition),
                        transform var(--transition);
        }

        .se-sidebar-brand {
            min-height: 85px;
            display: flex;
            align-items: center;
            gap: 13px;
            padding: 0 22px;
            border-bottom: 1px solid rgba(255,255,255,0.08);
        }

        .se-brand-icon {
            width: 42px;
            height: 42px;
            min-width: 42px;

            display: grid;
            place-items: center;

            border-radius: 13px;
            background: linear-gradient(135deg, #8b5cf6, #3b82f6);
            font-size: 19px;
        }

        .se-brand-name {
            color: white;
            font-size: 21px;
            font-weight: 750;
            white-space: nowrap;
        }

        .se-collapse-btn {
            margin-left: auto;
            padding: 10px;
            color: var(--sidebar-muted);
            background: transparent;
            border: none;
            font-size: 17px;
            cursor: pointer;
        }

        .se-collapse-btn:hover {
            color: white;
        }

        .se-mobile-close {
            display: none;
        }

        .se-sidebar-content {
            flex: 1;
            overflow-y: auto;
            overflow-x: hidden;
            padding: 22px 13px;
        }

        .se-menu-heading {
            margin: 8px 0 13px;
            padding: 0 12px;
            color: #8d87ae;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.5px;
            white-space: nowrap;
        }

        .se-account-heading {
            margin-top: 32px;
        }

        .se-navigation {
            display: flex;
            flex-direction: column;
            gap: 7px;
        }

        .se-nav-link,
        .se-logout-link,
        .se-auth-link {
            position: relative;

            display: flex;
            align-items: center;
            gap: 15px;

            min-height: 48px;
            padding: 0 15px;

            border-radius: 11px;

            color: var(--sidebar-muted);
            text-decoration: none;

            font-size: 14px;
            font-weight: 500;
            white-space: nowrap;

            transition: background var(--transition),
                        color var(--transition),
                        transform var(--transition);
        }

        .se-nav-link i,
        .se-logout-link i,
        .se-auth-link i {
            width: 22px;
            min-width: 22px;
            text-align: center;
            font-size: 17px;
        }

        .se-nav-link:hover {
            color: white;
            background: rgba(255,255,255,0.09);
            transform: translateX(3px);
        }

        .se-nav-link.active {
            color: white;
            background: linear-gradient(100deg, #7957e8, #4b67dc);
            box-shadow: 0 5px 15px rgba(99,102,241,0.25);
        }

        .se-nav-link.active::before {
            content: "";
            position: absolute;
            left: -13px;
            top: 9px;
            width: 3px;
            height: 30px;
            border-radius: 5px;
            background: #a5b4fc;
        }

        /* SIDEBAR BOTTOM */

        .se-sidebar-bottom {
            flex-shrink: 0;
            padding: 17px 13px 20px;
            border-top: 1px solid rgba(255,255,255,0.08);
        }

        .se-customer-profile {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 5px 17px;
            overflow: hidden;
        }

        .se-customer-avatar {
            width: 43px;
            height: 43px;
            min-width: 43px;

            display: grid;
            place-items: center;

            border: 2px solid #8b5cf6;
            border-radius: 50%;

            background: linear-gradient(135deg, #8b5cf6, #3b82f6);
            color: white;
            font-size: 17px;
        }

        .se-customer-details {
            display: flex;
            flex-direction: column;
            gap: 5px;
            min-width: 0;
        }

        .se-customer-details strong,
        .se-customer-details small {
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        .se-customer-details strong {
            color: white;
            font-size: 13px;
        }

        .se-customer-details small {
            color: var(--sidebar-muted);
            font-size: 11px;
        }

        .se-logout-link {
            color: #fca5a5;
            border: 1px solid rgba(248,113,113,0.16);
        }

        .se-logout-link:hover {
            color: #fecaca;
            background: rgba(239,68,68,0.15);
        }

        .se-auth-link {
            border: 1px solid rgba(255,255,255,0.12);
            margin-bottom: 8px;
        }

        .se-auth-link:hover {
            color: white;
            background: rgba(255,255,255,0.09);
        }

        .se-auth-link.register {
            color: white;
            background: linear-gradient(100deg, #7957e8, #4b67dc);
        }

        /* COLLAPSED SIDEBAR */

        body.sidebar-collapsed .se-sidebar {
            width: var(--sidebar-collapsed-width);
        }

        body.sidebar-collapsed .se-brand-name,
        body.sidebar-collapsed .se-nav-link span,
        body.sidebar-collapsed .se-logout-link span,
        body.sidebar-collapsed .se-auth-link span,
        body.sidebar-collapsed .se-customer-details,
        body.sidebar-collapsed .se-menu-heading {
            display: none;
        }

        body.sidebar-collapsed .se-sidebar-brand {
            padding: 0 20px;
        }

        body.sidebar-collapsed .se-collapse-btn {
            display: none;
        }

        body.sidebar-collapsed .se-nav-link,
        body.sidebar-collapsed .se-logout-link,
        body.sidebar-collapsed .se-auth-link {
            justify-content: center;
            padding: 0;
        }

        body.sidebar-collapsed .se-customer-profile {
            justify-content: center;
            padding-left: 0;
            padding-right: 0;
        }

        body.sidebar-collapsed .se-nav-link:hover::after,
        body.sidebar-collapsed .se-logout-link:hover::after,
        body.sidebar-collapsed .se-auth-link:hover::after {
            content: attr(data-tooltip);
            position: absolute;
            left: calc(100% + 12px);
            top: 50%;
            transform: translateY(-50%);
            padding: 9px 12px;
            color: white;
            background: #111827;
            border-radius: 7px;
            font-size: 12px;
            z-index: 3000;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        /* MOBILE CONTROLS */

        .se-sidebar-overlay {
            display: none;
        }

        .se-mobile-toggle {
            display: none;
            align-items: center;
            justify-content: center;
            width: 42px;
            height: 42px;
            border: none;
            border-radius: 9px;
            color: white;
            background: linear-gradient(135deg, #7957e8, #3b82f6);
            font-size: 18px;
            cursor: pointer;
        }

        /* NAVBAR */

        .se-navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 7%;
            background: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .se-navbar-left {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .se-logo {
            color: #635bff;
            font-size: 27px;
            font-weight: bold;
            text-decoration: none;
        }

        .se-nav-links {
            display: flex;
            align-items: center;
            gap: 30px;
        }

        .se-nav-links a {
            color: #444;
            font-weight: 600;
            text-decoration: none;
        }

        .se-nav-links a:hover {
            color: #635bff;
        }

        .se-nav-buttons a {
            display: inline-block;
            margin-left: 10px;
            padding: 11px 22px;
            border-radius: 6px;
            font-weight: bold;
            text-decoration: none;
        }

        .se-login {
            color: #635bff;
            border: 1px solid #635bff;
        }

        .se-register {
            color: white;
            background: #635bff;
        }

        /* HERO */

        .hero {
            min-height: 480px;
            padding: 80px 7%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: linear-gradient(120deg, #eeecff, #f8f7ff);
        }

        .hero-content {
            max-width: 520px;
        }

        .hero-content > span {
            color: #635bff;
            font-weight: bold;
            letter-spacing: 2px;
        }

        .hero-content h1 {
            margin: 20px 0;
            font-size: 52px;
            line-height: 1.2;
        }

        .hero-content p {
            margin-bottom: 30px;
            color: #666;
            font-size: 17px;
            line-height: 1.7;
        }

        .shop-btn {
            display: inline-block;
            padding: 15px 30px;
            color: white;
            background: #635bff;
            border-radius: 7px;
            font-weight: bold;
            text-decoration: none;
        }

        .hero-image img {
            width: 400px;
            max-width: 100%;
            border-radius: 20px;
        }

        /* COMMON SECTIONS */

        .section {
            padding: 65px 7%;
        }

        .section-title {
            margin-bottom: 40px;
            text-align: center;
        }

        .section-title h2 {
            margin-bottom: 10px;
            font-size: 32px;
        }

        .section-title p {
            color: #777;
        }

        /* CATEGORIES */

        .categories {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
        }

        .category {
            padding: 35px 15px;
            border-radius: 12px;
            background: white;
            text-align: center;
            box-shadow: 0 3px 15px rgba(0,0,0,0.04);
            transition: 0.3s;
        }

        .category:hover {
            transform: translateY(-7px);
        }

        .emoji {
            margin-bottom: 15px;
            font-size: 45px;
        }

        .category h3 {
            font-size: 18px;
        }

        /* PRODUCTS */

        .products {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
        }

        .product {
            overflow: hidden;
            border-radius: 12px;
            background: white;
            box-shadow: 0 3px 15px rgba(0,0,0,0.05);
            transition: 0.3s;
        }

        .product:hover {
            transform: translateY(-5px);
        }

        .product img {
            width: 100%;
            height: 220px;
            object-fit: cover;
        }

        .product-info {
            padding: 20px;
        }

        .product-info h3 {
            margin-bottom: 10px;
        }

        .price {
            margin-bottom: 15px;
            color: #635bff;
            font-size: 19px;
            font-weight: bold;
        }

        .product-info a {
            display: block;
            padding: 11px;
            color: white;
            background: #635bff;
            border-radius: 6px;
            text-align: center;
            text-decoration: none;
        }

        /* BENEFITS */

        .benefits {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            padding: 40px 7%;
            background: white;
            text-align: center;
        }

        .benefit h3 {
            margin: 12px 0;
        }

        .benefit p {
            color: #777;
        }

        /* FOOTER */

        .se-footer {
            padding: 40px 7%;
            color: white;
            background: #17172b;
            text-align: center;
        }

        .se-footer p {
            margin-top: 12px;
            color: #aaa;
        }

        /* WELCOME POPUP */

        .welcome-overlay {
            position: fixed;
            inset: 0;
            z-index: 5000;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            background: rgba(0,0,0,0.65);
        }

        .welcome-modal {
            position: relative;
            width: 100%;
            max-width: 420px;
            padding: 40px 30px;
            border-radius: 20px;
            background: white;
            text-align: center;
            box-shadow: 0 15px 50px rgba(0,0,0,0.3);
            animation: popupAnimation 0.4s ease;
        }

        .welcome-icon {
            margin-bottom: 15px;
            font-size: 55px;
        }

        .welcome-modal h2 {
            margin-bottom: 12px;
            color: #635bff;
        }

        .welcome-modal h3 {
            margin-bottom: 12px;
            color: #333;
            font-size: 22px;
        }

        .welcome-modal p {
            margin-bottom: 25px;
            color: #777;
            line-height: 1.6;
        }

        .close-btn {
            position: absolute;
            top: 12px;
            right: 18px;
            border: none;
            background: none;
            color: #777;
            font-size: 28px;
            cursor: pointer;
        }

        .continue-btn {
            padding: 13px 25px;
            border: none;
            border-radius: 8px;
            color: white;
            background: linear-gradient(135deg, #667eea, #764ba2);
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        .continue-btn:hover {
            opacity: 0.9;
        }

        @keyframes popupAnimation {
            from {
                opacity: 0;
                transform: scale(0.8);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        /* TABLET AND MOBILE */

        @media (max-width: 900px) {

            .se-page-shell,
            body.sidebar-collapsed .se-page-shell {
                margin-left: 0;
            }

            .se-sidebar {
                width: var(--sidebar-width);
                transform: translateX(-100%);
            }

            .se-sidebar.mobile-open {
                transform: translateX(0);
            }

            body.sidebar-collapsed .se-sidebar {
                width: var(--sidebar-width);
            }

            body.sidebar-collapsed .se-brand-name,
            body.sidebar-collapsed .se-nav-link span,
            body.sidebar-collapsed .se-logout-link span,
            body.sidebar-collapsed .se-auth-link span,
            body.sidebar-collapsed .se-customer-details {
                display: initial;
            }

            body.sidebar-collapsed .se-menu-heading {
                display: block;
            }

            body.sidebar-collapsed .se-sidebar-brand {
                padding: 0 22px;
            }

            body.sidebar-collapsed .se-nav-link,
            body.sidebar-collapsed .se-logout-link,
            body.sidebar-collapsed .se-auth-link {
                justify-content: flex-start;
                padding: 0 15px;
            }

            body.sidebar-collapsed .se-customer-profile {
                justify-content: flex-start;
                padding: 10px 5px 17px;
            }

            .se-collapse-btn {
                display: none;
            }

            .se-mobile-close {
                position: absolute;
                top: 26px;
                right: 18px;
                display: block;
                border: none;
                background: transparent;
                color: white;
                font-size: 23px;
                cursor: pointer;
            }

            .se-sidebar-overlay.active {
                position: fixed;
                inset: 0;
                z-index: 1900;
                display: block;
                background: rgba(8,8,25,0.6);
            }

            .se-mobile-toggle {
                display: inline-flex;
            }

            body.sidebar-collapsed .se-nav-link:hover::after,
            body.sidebar-collapsed .se-logout-link:hover::after,
            body.sidebar-collapsed .se-auth-link:hover::after {
                display: none;
            }

            .hero {
                flex-direction: column;
                gap: 35px;
                text-align: center;
            }

            .hero-content h1 {
                font-size: 38px;
            }

            .categories,
            .products {
                grid-template-columns: repeat(2, 1fr);
            }

            .se-nav-links {
                display: none;
            }

            .hero-image img {
                width: 320px;
            }
        }

        @media (max-width: 480px) {

            .categories,
            .products,
            .benefits {
                grid-template-columns: 1fr;
            }

            .se-navbar {
                padding: 18px 4%;
            }

            .se-nav-buttons a {
                margin-left: 3px;
                padding: 9px 12px;
            }

            .hero {
                padding: 55px 5%;
            }

            .hero-content h1 {
                font-size: 32px;
            }
        }
    </style>
</head>

<body>

<!-- CUSTOMER SIDEBAR: VISIBLE TO GUESTS AND CUSTOMERS -->

<div class="se-sidebar-overlay" id="seSidebarOverlay"></div>

<aside class="se-sidebar"
       id="seSidebar"
       aria-label="ShopEase navigation">

    <div class="se-sidebar-brand">

        <div class="se-brand-icon">
            <i class="fa-solid fa-bag-shopping"></i>
        </div>

        <span class="se-brand-name">ShopEase</span>

        <button type="button"
                class="se-collapse-btn"
                id="seCollapseBtn"
                aria-label="Collapse sidebar"
                aria-expanded="true">

            <i class="fa-solid fa-angles-left"></i>
        </button>

    </div>

    <button type="button"
            class="se-mobile-close"
            id="seMobileClose"
            aria-label="Close navigation">

        <i class="fa-solid fa-xmark"></i>
    </button>

    <div class="se-sidebar-content">

        <p class="se-menu-heading">MAIN MENU</p>

        <nav class="se-navigation" aria-label="Main menu">

            <a href="${pageContext.request.contextPath}/customer/dashboard"
               class="se-nav-link"
               data-tooltip="Dashboard">

                <i class="fa-solid fa-house"></i>
                <span>Dashboard</span>
            </a>

            <a href="${pageContext.request.contextPath}/customer/profile"
               class="se-nav-link"
               data-tooltip="My Profile">

                <i class="fa-solid fa-user"></i>
                <span>My Profile</span>
            </a>

            <a href="${pageContext.request.contextPath}/customer/orders"
               class="se-nav-link"
               data-tooltip="My Orders">

                <i class="fa-solid fa-box"></i>
                <span>My Orders</span>
            </a>

            <a href="${pageContext.request.contextPath}/cart"
               class="se-nav-link"
               data-tooltip="Shopping Cart">

                <i class="fa-solid fa-cart-shopping"></i>
                <span>Shopping Cart</span>
            </a>

            <a href="${pageContext.request.contextPath}/customer/wishlist"
               class="se-nav-link"
               data-tooltip="Wishlist">

                <i class="fa-solid fa-heart"></i>
                <span>Wishlist</span>
            </a>

        </nav>

        <p class="se-menu-heading se-account-heading">ACCOUNT</p>

        <nav class="se-navigation" aria-label="Account menu">

            <a href="${pageContext.request.contextPath}/customer/addresses"
               class="se-nav-link"
               data-tooltip="My Addresses">

                <i class="fa-solid fa-location-dot"></i>
                <span>My Addresses</span>
            </a>

            <a href="${pageContext.request.contextPath}/customer/settings"
               class="se-nav-link"
               data-tooltip="Settings">

                <i class="fa-solid fa-gear"></i>
                <span>Settings</span>
            </a>

            <a href="${pageContext.request.contextPath}/customer/support"
               class="se-nav-link"
               data-tooltip="Help & Support">

                <i class="fa-solid fa-headset"></i>
                <span>Help &amp; Support</span>
            </a>

        </nav>

    </div>

    <!-- SIDEBAR BOTTOM -->

    <div class="se-sidebar-bottom">

        <c:choose>

            <%-- LOGGED-IN CUSTOMER --%>

            <c:when test="${not empty sessionScope.loggedInCustomerName}">

                <div class="se-customer-profile">

                    <div class="se-customer-avatar">
                        <i class="fa-solid fa-user"></i>
                    </div>

                    <div class="se-customer-details">

                        <strong>
                            <c:out value="${sessionScope.loggedInCustomerName}"/>
                        </strong>

                        <small>
                            <c:out value="${sessionScope.loggedInCustomerEmail}"/>
                        </small>

                    </div>

                </div>

                <a href="${pageContext.request.contextPath}/logout"
                   class="se-logout-link"
                   data-tooltip="Logout">

                    <i class="fa-solid fa-right-from-bracket"></i>
                    <span>Logout</span>
                </a>

            </c:when>

            <%-- GUEST VISITOR --%>

            <c:otherwise>

                <a href="${pageContext.request.contextPath}/login"
                   class="se-auth-link"
                   data-tooltip="Login">

                    <i class="fa-solid fa-right-to-bracket"></i>
                    <span>Login</span>
                </a>

                <a href="${pageContext.request.contextPath}/register"
                   class="se-auth-link register"
                   data-tooltip="Register">

                    <i class="fa-solid fa-user-plus"></i>
                    <span>Register</span>
                </a>

            </c:otherwise>

        </c:choose>

    </div>

</aside>

<!-- MAIN PAGE CONTENT -->

<div class="se-page-shell">

    <!-- NAVBAR -->

    <nav class="se-navbar">

        <div class="se-navbar-left">

            <button type="button"
                    class="se-mobile-toggle"
                    id="seMobileToggle"
                    aria-label="Open navigation"
                    aria-expanded="false">

                <i class="fa-solid fa-bars"></i>
            </button>

            <a href="${pageContext.request.contextPath}/"
               class="se-logo">
                ShopEase.
            </a>

        </div>

        <div class="se-nav-links">

            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="#categories">Categories</a>
            <a href="#products">Products</a>
            <a href="#footer">Contact</a>

        </div>

        <div class="se-nav-buttons">

            <c:choose>

                <c:when test="${empty sessionScope.loggedInCustomerName}">

                    <a class="se-login"
                       href="${pageContext.request.contextPath}/login">
                        Login
                    </a>

                    <a class="se-register"
                       href="${pageContext.request.contextPath}/register">
                        Sign Up
                    </a>

                </c:when>

                <c:otherwise>

                    <span>
                        <c:out value="${sessionScope.loggedInCustomerName}"/>
                    </span>

                </c:otherwise>

            </c:choose>

        </div>

    </nav>

    <!-- HERO SECTION -->

    <section class="hero">

        <div class="hero-content">

            <span>WELCOME TO SHOPEASE</span>

            <h1>Discover Your Style. Shop Smarter.</h1>

            <p>
                Explore amazing products, discover the latest trends
                and enjoy an effortless online shopping experience.
            </p>

            <a href="#products" class="shop-btn">
                Explore Products →
            </a>

        </div>

        <div class="hero-image">

            <img
                src="https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=800"
                alt="Shopping store">

        </div>

    </section>

    <!-- CATEGORIES -->

    <section class="section" id="categories">

        <div class="section-title">
            <h2>Shop By Category</h2>
            <p>Find everything you need in one place.</p>
        </div>

        <div class="categories">

            <div class="category">
                <div class="emoji">👕</div>
                <h3>Fashion</h3>
            </div>

            <div class="category">
                <div class="emoji">📱</div>
                <h3>Electronics</h3>
            </div>

            <div class="category">
                <div class="emoji">⌚</div>
                <h3>Accessories</h3>
            </div>

            <div class="category">
                <div class="emoji">🏠</div>
                <h3>Home &amp; Living</h3>
            </div>

        </div>

    </section>

    <!-- FEATURED PRODUCTS -->

    <section class="section" id="products">

        <div class="section-title">
            <h2>Featured Products</h2>
            <p>Check out some of our popular picks.</p>
        </div>

        <div class="products">

            <div class="product">

                <img
                    src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600"
                    alt="Classic watch">

                <div class="product-info">
                    <h3>Classic Watch</h3>
                    <div class="price">₹1,499</div>

                    <a href="${pageContext.request.contextPath}/register">
                        Shop Now
                    </a>
                </div>

            </div>

            <div class="product">

                <img
                    src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600"
                    alt="Premium headphones">

                <div class="product-info">
                    <h3>Premium Headphones</h3>
                    <div class="price">₹2,499</div>

                    <a href="${pageContext.request.contextPath}/register">
                        Shop Now
                    </a>
                </div>

            </div>

            <div class="product">

                <img
                    src="https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=600"
                    alt="Digital camera">

                <div class="product-info">
                    <h3>Digital Camera</h3>
                    <div class="price">₹8,999</div>

                    <a href="${pageContext.request.contextPath}/register">
                        Shop Now
                    </a>
                </div>

            </div>

            <div class="product">

                <img
                    src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600"
                    alt="Sport sneakers">

                <div class="product-info">
                    <h3>Sport Sneakers</h3>
                    <div class="price">₹1,999</div>

                    <a href="${pageContext.request.contextPath}/register">
                        Shop Now
                    </a>
                </div>

            </div>

        </div>

    </section>

    <!-- BENEFITS -->

    <section class="benefits">

        <div class="benefit">
            <div class="emoji">🚚</div>
            <h3>Free Delivery</h3>
            <p>Convenient delivery on your orders.</p>
        </div>

        <div class="benefit">
            <div class="emoji">🔒</div>
            <h3>Secure Payments</h3>
            <p>Shop confidently with secure checkout.</p>
        </div>

        <div class="benefit">
            <div class="emoji">💬</div>
            <h3>Customer Support</h3>
            <p>We're here to help you.</p>
        </div>

    </section>

    <!-- FOOTER -->

    <footer class="se-footer" id="footer">

        <h2>ShopEase.</h2>
        <p>Your everyday shopping destination.</p>
        <p>© 2026 ShopEase. All rights reserved.</p>

    </footer>

</div>

<!-- LOGIN WELCOME POPUP -->

<c:if test="${sessionScope.showWelcomePopup == true}">

    <div id="welcomePopup" class="welcome-overlay">

        <div class="welcome-modal">

            <button type="button"
                    class="close-btn"
                    id="closeWelcomeBtn"
                    aria-label="Close popup">
                &times;
            </button>

            <div class="welcome-icon">🎉</div>

            <h2>Welcome Back!</h2>

            <h3>
                Hello,
                <c:out value="${sessionScope.loggedInCustomerName}"/>!
            </h3>

            <p>
                We're delighted to have you at ShopEase.
                Happy Shopping!
            </p>

            <button type="button"
                    class="continue-btn"
                    id="continueShoppingBtn">
                Continue Shopping
            </button>

        </div>

    </div>

</c:if>

<!-- JAVASCRIPT -->

<script>
document.addEventListener("DOMContentLoaded", function () {

    const sidebar = document.getElementById("seSidebar");
    const overlay = document.getElementById("seSidebarOverlay");

    const mobileToggle = document.getElementById("seMobileToggle");
    const mobileClose = document.getElementById("seMobileClose");

    const collapseButton = document.getElementById("seCollapseBtn");

    const mobileQuery = window.matchMedia("(max-width: 900px)");

    /* MOBILE SIDEBAR */

    function openMobileSidebar() {

        if (!sidebar || !mobileQuery.matches) {
            return;
        }

        sidebar.classList.add("mobile-open");
        overlay.classList.add("active");

        document.body.classList.add("sidebar-open");

        mobileToggle.setAttribute("aria-expanded", "true");
        mobileToggle.setAttribute("aria-label", "Close navigation");
    }

    function closeMobileSidebar() {

        if (!sidebar || !overlay) {
            return;
        }

        sidebar.classList.remove("mobile-open");
        overlay.classList.remove("active");

        document.body.classList.remove("sidebar-open");

        mobileToggle?.setAttribute("aria-expanded", "false");
        mobileToggle?.setAttribute("aria-label", "Open navigation");
    }

    mobileToggle?.addEventListener("click", function () {

        if (sidebar.classList.contains("mobile-open")) {
            closeMobileSidebar();
        } else {
            openMobileSidebar();
        }

    });

    mobileClose?.addEventListener("click", closeMobileSidebar);
    overlay?.addEventListener("click", closeMobileSidebar);

    /* ESCAPE KEY */

    document.addEventListener("keydown", function (event) {

        if (event.key === "Escape") {
            closeMobileSidebar();
        }

    });

    /* DESKTOP COLLAPSE */

    collapseButton?.addEventListener("click", function () {

        if (mobileQuery.matches) {
            return;
        }

        const isCollapsed = document.body.classList.toggle(
            "sidebar-collapsed"
        );

        collapseButton.setAttribute(
            "aria-expanded",
            String(!isCollapsed)
        );

        collapseButton.setAttribute(
            "aria-label",
            isCollapsed ? "Expand sidebar" : "Collapse sidebar"
        );

        collapseButton.innerHTML = isCollapsed
            ? '<i class="fa-solid fa-angles-right"></i>'
            : '<i class="fa-solid fa-angles-left"></i>';

    });

    /* ACTIVE NAVIGATION */

    const currentPath = window.location.pathname.replace(/\/$/, "");

    sidebar.querySelectorAll(".se-nav-link").forEach(function (link) {

        const linkPath = new URL(link.href).pathname.replace(/\/$/, "");

        if (linkPath === currentPath) {
            link.classList.add("active");
            link.setAttribute("aria-current", "page");
        }

        link.addEventListener("click", function () {

            if (mobileQuery.matches) {
                closeMobileSidebar();
            }

        });

    });

    /* RESPONSIVE STATE */

    mobileQuery.addEventListener("change", function (event) {

        if (!event.matches) {
            closeMobileSidebar();
        }

    });

    /* WELCOME POPUP */

    const welcomePopup = document.getElementById("welcomePopup");

    const closeWelcomeButton = document.getElementById("closeWelcomeBtn");
    const continueShoppingButton = document.getElementById("continueShoppingBtn");

    function closeWelcomePopup() {

        if (!welcomePopup) {
            return;
        }

        welcomePopup.style.display = "none";

        fetch("${pageContext.request.contextPath}/dismiss-welcome", {
            method: "POST"
        }).catch(function (error) {
            console.error("Unable to dismiss welcome popup:", error);
        });

    }

    closeWelcomeButton?.addEventListener("click", closeWelcomePopup);

    continueShoppingButton?.addEventListener(
        "click",
        closeWelcomePopup
    );

});
</script>

</body>
</html>