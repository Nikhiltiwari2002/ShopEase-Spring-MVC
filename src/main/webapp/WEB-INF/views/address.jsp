
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Addresses | ShopEase</title>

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
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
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

        .add-address-btn {
            border: none;
            background: #4f46e5;
            color: white;
            padding: 13px 20px;
            border-radius: 9px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
        }

        .add-address-btn:hover {
            background: #3730a3;
        }

        .address-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 22px;
        }

        .address-card {
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(15, 23, 42, 0.04);
            transition: 0.25s;
        }

        .address-card:hover {
            border-color: #818cf8;
            transform: translateY(-3px);
        }

        .address-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .address-label {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .address-icon {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background: #ede9fe;
            color: #6d28d9;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .address-label h3 {
            color: #172554;
            font-size: 16px;
        }

        .default-badge {
            background: #dcfce7;
            color: #15803d;
            padding: 6px 11px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
        }

        .address-details h4 {
            color: #1e293b;
            font-size: 15px;
            margin-bottom: 9px;
        }

        .address-details p {
            color: #64748b;
            font-size: 14px;
            line-height: 1.8;
        }

        .address-phone {
            margin-top: 12px;
            color: #334155;
            font-size: 13px;
            font-weight: 600;
        }

        .address-actions {
            display: flex;
            gap: 12px;
            margin-top: 22px;
            padding-top: 18px;
            border-top: 1px solid #e2e8f0;
        }

        .action-btn {
            background: none;
            border: none;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
        }

        .edit-btn {
            color: #4f46e5;
        }

        .delete-btn {
            color: #dc2626;
        }

        .empty-address {
            display: none;
            background: white;
            text-align: center;
            padding: 65px 20px;
            border-radius: 15px;
        }

        .empty-address .icon {
            font-size: 60px;
            margin-bottom: 15px;
        }

        .empty-address h2 {
            color: #172554;
            margin-bottom: 10px;
        }

        .empty-address p {
            color: #64748b;
        }

        .back-home {
            display: inline-block;
            margin-top: 30px;
            color: #4f46e5;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
        }

        /* Address Modal */

        .modal {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(15, 23, 42, 0.55);
            justify-content: center;
            align-items: center;
            padding: 15px;
            z-index: 1000;
        }

        .modal-content {
            width: 100%;
            max-width: 520px;
            background: white;
            padding: 28px;
            border-radius: 16px;
            max-height: 90vh;
            overflow-y: auto;
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 22px;
        }

        .modal-header h2 {
            color: #172554;
            font-size: 21px;
        }

        .close-btn {
            border: none;
            background: none;
            font-size: 25px;
            cursor: pointer;
            color: #64748b;
        }

        .form-group {
            margin-bottom: 16px;
        }

        .form-group label {
            display: block;
            margin-bottom: 7px;
            color: #334155;
            font-size: 13px;
            font-weight: 600;
        }

        .form-group input,
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            outline: none;
            font-size: 14px;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            border-color: #6366f1;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 75px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
        }

        .default-option {
            display: flex;
            align-items: center;
            gap: 9px;
            font-size: 13px;
            color: #475569;
            margin: 15px 0;
        }

        .default-option input {
            accent-color: #4f46e5;
        }

        .save-btn {
            width: 100%;
            border: none;
            padding: 13px;
            background: #4f46e5;
            color: white;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }

        .save-btn:hover {
            background: #3730a3;
        }

        @media(max-width: 750px) {
            .address-grid {
                grid-template-columns: 1fr;
            }

            .container {
                margin: 20px auto;
                padding: 12px;
            }
        }

        @media(max-width: 480px) {
            .form-row {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .page-header h1 {
                font-size: 25px;
            }

            .modal-content {
                padding: 20px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <div class="page-header">
        <div>
            <h1>My Addresses</h1>
            <p>Manage your delivery addresses for a faster checkout.</p>
        </div>

        <button type="button" class="add-address-btn" id="open-modal">
            + Add New Address
        </button>
    </div>

    <!-- Saved Addresses -->

    <div class="address-grid" id="address-grid">

        <!-- Home Address -->

        <div class="address-card">

            <div class="address-top">

                <div class="address-label">
                    <div class="address-icon">⌂</div>
                    <h3>Home</h3>
                </div>

                <span class="default-badge">Default</span>

            </div>

            <div class="address-details">
                <h4>Rahul Sharma</h4>
                <p>
                    Flat 204, Sunshine Apartments,<br>
                    Kukatpally, Hyderabad,<br>
                    Telangana - 500072
                </p>

                <div class="address-phone">
                    Phone: 9876543210
                </div>
            </div>

            <div class="address-actions">
                <button type="button" class="action-btn edit-btn">Edit</button>
                <button type="button" class="action-btn delete-btn">Delete</button>
            </div>

        </div>

        <!-- Office Address -->

        <div class="address-card">

            <div class="address-top">

                <div class="address-label">
                    <div class="address-icon">▣</div>
                    <h3>Office</h3>
                </div>

            </div>

            <div class="address-details">
                <h4>Rahul Sharma</h4>
                <p>
                    5th Floor, Business Tower,<br>
                    Hitech City, Hyderabad,<br>
                    Telangana - 500081
                </p>

                <div class="address-phone">
                    Phone: 9876543210
                </div>
            </div>

            <div class="address-actions">
                <button type="button" class="action-btn edit-btn">Edit</button>
                <button type="button" class="action-btn delete-btn">Delete</button>
            </div>

        </div>

    </div>

    <!-- Empty State -->

    <div class="empty-address" id="empty-address">
        <div class="icon">📍</div>
        <h2>No Saved Addresses</h2>
        <p>Add an address to make your future orders easier.</p>
    </div>

    <a href="${pageContext.request.contextPath}/home" class="back-home">
        ← Back to Home
    </a>

</div>

<!-- Add / Edit Address Modal -->

<div class="modal" id="address-modal">

    <div class="modal-content">

        <div class="modal-header">
            <h2 id="modal-title">Add New Address</h2>
            <button type="button" class="close-btn" id="close-modal">&times;</button>
        </div>

        <form id="address-form">

            <div class="form-group">
                <label for="full-name">Full Name</label>
                <input type="text" id="full-name" required>
            </div>

            <div class="form-group">
                <label for="phone">Phone Number</label>
                <input type="tel" id="phone" maxlength="10"
                       pattern="[0-9]{10}" required>
            </div>

            <div class="form-group">
                <label for="address-type">Address Type</label>
                <select id="address-type" required>
                    <option value="Home">Home</option>
                    <option value="Office">Office</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="form-group">
                <label for="street">Street / House Address</label>
                <textarea id="street" required></textarea>
            </div>

            <div class="form-row">

                <div class="form-group">
                    <label for="city">City</label>
                    <input type="text" id="city" required>
                </div>

                <div class="form-group">
                    <label for="state">State</label>
                    <input type="text" id="state" required>
                </div>

            </div>

            <div class="form-group">
                <label for="pincode">PIN Code</label>
                <input type="text" id="pincode" maxlength="6"
                       pattern="[0-9]{6}" required>
            </div>

            <label class="default-option">
                <input type="checkbox" id="is-default">
                Set as default delivery address
            </label>

            <button type="submit" class="save-btn">Save Address</button>

        </form>

    </div>

</div>

<script>
    const modal = document.getElementById("address-modal");
    const addressGrid = document.getElementById("address-grid");
    const addressForm = document.getElementById("address-form");

    let editingCard = null;

    function openModal() {
        modal.style.display = "flex";
    }

    function closeModal() {
        modal.style.display = "none";
        addressForm.reset();
        editingCard = null;
        document.getElementById("modal-title").textContent = "Add New Address";
    }

    document.getElementById("open-modal").addEventListener("click", function() {
        editingCard = null;
        addressForm.reset();
        document.getElementById("modal-title").textContent = "Add New Address";
        openModal();
    });

    document.getElementById("close-modal").addEventListener("click", closeModal);

    modal.addEventListener("click", function(event) {
        if (event.target === modal) {
            closeModal();
        }
    });

    function updateAddresses() {
        const cards = addressGrid.querySelectorAll(".address-card");
        const isEmpty = cards.length === 0;

        addressGrid.style.display = isEmpty ? "none" : "grid";
        document.getElementById("empty-address").style.display =
            isEmpty ? "block" : "none";
    }

    function createAddressCard(data) {
        const card = document.createElement("div");
        card.className = "address-card";

        const top = document.createElement("div");
        top.className = "address-top";

        const label = document.createElement("div");
        label.className = "address-label";

        const icon = document.createElement("div");
        icon.className = "address-icon";
        icon.textContent = data.type === "Home" ? "⌂" :
            data.type === "Office" ? "▣" : "📍";

        const heading = document.createElement("h3");
        heading.textContent = data.type;

        label.append(icon, heading);
        top.appendChild(label);

        if (data.isDefault) {
            const badge = document.createElement("span");
            badge.className = "default-badge";
            badge.textContent = "Default";
            top.appendChild(badge);
        }

        const details = document.createElement("div");
        details.className = "address-details";

        const name = document.createElement("h4");
        name.textContent = data.name;

        const address = document.createElement("p");
        address.textContent = data.street + ", " + data.city + ", " +
            data.state + " - " + data.pincode;

        const phone = document.createElement("div");
        phone.className = "address-phone";
        phone.textContent = "Phone: " + data.phone;

        details.append(name, address, phone);

        const actions = document.createElement("div");
        actions.className = "address-actions";

        const edit = document.createElement("button");
        edit.type = "button";
        edit.className = "action-btn edit-btn";
        edit.textContent = "Edit";

        const remove = document.createElement("button");
        remove.type = "button";
        remove.className = "action-btn delete-btn";
        remove.textContent = "Delete";

        actions.append(edit, remove);
        card.append(top, details, actions);

        edit.addEventListener("click", function() {
            editingCard = card;

            document.getElementById("full-name").value = data.name;
            document.getElementById("phone").value = data.phone;
            document.getElementById("address-type").value = data.type;
            document.getElementById("street").value = data.street;
            document.getElementById("city").value = data.city;
            document.getElementById("state").value = data.state;
            document.getElementById("pincode").value = data.pincode;
            document.getElementById("is-default").checked = data.isDefault;

            document.getElementById("modal-title").textContent = "Edit Address";
            openModal();
        });

        remove.addEventListener("click", function() {
            if (confirm("Are you sure you want to delete this address?")) {
                card.remove();
                updateAddresses();
            }
        });

        return card;
    }

    function clearDefaultBadges() {
        addressGrid.querySelectorAll(".default-badge").forEach(badge => {
            badge.remove();
        });
    }

    addressForm.addEventListener("submit", function(event) {
        event.preventDefault();

        const data = {
            name: document.getElementById("full-name").value.trim(),
            phone: document.getElementById("phone").value.trim(),
            type: document.getElementById("address-type").value,
            street: document.getElementById("street").value.trim(),
            city: document.getElementById("city").value.trim(),
            state: document.getElementById("state").value.trim(),
            pincode: document.getElementById("pincode").value.trim(),
            isDefault: document.getElementById("is-default").checked
        };

        if (data.isDefault) {
            clearDefaultBadges();
        }

        const newCard = createAddressCard(data);

        if (editingCard) {
            editingCard.replaceWith(newCard);
        } else {
            addressGrid.appendChild(newCard);
        }

        closeModal();
        updateAddresses();
    });

    addressGrid.addEventListener("click", function(event) {
        const removeButton = event.target.closest(".delete-btn");

        if (removeButton) {
            const card = removeButton.closest(".address-card");

            if (confirm("Are you sure you want to delete this address?")) {
                card.remove();
                updateAddresses();
            }
        }

        const editButton = event.target.closest(".edit-btn");

        if (editButton) {
            const card = editButton.closest(".address-card");
            const details = card.querySelector(".address-details");

            const currentName = details.querySelector("h4").textContent;
            const currentPhone = details.querySelector(".address-phone").textContent
                .replace("Phone: ", "");

            const addressText = details.querySelector("p").textContent;

            const parts = addressText.split(",").map(part => part.trim());
            const pinMatch = parts[parts.length - 1].match(/(\d{6})$/);

            editingCard = card;

            document.getElementById("full-name").value = currentName;
            document.getElementById("phone").value = currentPhone;
            document.getElementById("address-type").value =
                card.querySelector(".address-label h3").textContent;

            document.getElementById("street").value = parts.slice(0, -3).join(", ");
            document.getElementById("city").value = parts[parts.length - 3] || "";
            document.getElementById("state").value =
                (parts[parts.length - 2] || "").replace(/\s*-\s*\d{6}$/, "");
            document.getElementById("pincode").value = pinMatch ? pinMatch[1] : "";

            document.getElementById("is-default").checked =
                card.querySelector(".default-badge") !== null;

            document.getElementById("modal-title").textContent = "Edit Address";
            openModal();
        }
    });

    updateAddresses();
</script>

</body>
</html>
