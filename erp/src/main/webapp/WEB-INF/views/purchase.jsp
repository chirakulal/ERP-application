<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Purchase Entry</title>
    <style>
        :root {
            --teal-main: #008080;
            --teal-hover: #006666;
            --cream-bg: #fdfaf6;
            --cream-light: #fff9f0;
            --text-dark: #2c3e50;
            --text-light: #5d6d7e;
            --radius: 10px;
            --space-16: 16px;
        }

        body {
            font-family: "Segoe UI", sans-serif;
            background: var(--cream-bg);
            margin: 0;
            padding: 0;
            color: var(--text-dark);
        }

        header {
            background: var(--teal-main);
            color: white;
            padding: 15px 25px;
            font-size: 22px;
            font-weight: 600;
        }

        footer {
            background: var(--teal-main);
            color: white;
            text-align: center;
            padding: 10px;
            font-size: 14px;
            margin-top: 40px;
        }

        .tab-content {
            padding: 30px;
        }

        .card {
            background: white;
            border-radius: var(--radius);
            padding: 20px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }

        .card-header {
            border-bottom: 2px solid var(--teal-main);
            margin-bottom: 15px;
        }

        .card-title {
            font-size: 20px;
            color: var(--teal-main);
            margin: 0;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
            color: var(--text-dark);
        }

        .form-group input, .form-group select {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: var(--radius);
            background: var(--cream-light);
        }

        .btn-primary {
            background: var(--teal-main);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: var(--radius);
            cursor: pointer;
            font-size: 16px;
        }

        .btn-primary:hover {
            background: var(--teal-hover);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        table th {
            background: var(--teal-main);
            color: white;
            text-align: left;
            padding: 10px;
        }

        table td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        tr:nth-child(even) {
            background: var(--cream-light);
        }

        .empty-state {
            text-align: center;
            color: var(--text-light);
        }
    </style>
</head>

<body>
<header>
    🛒 ERP System — Purchase Management
</header>

<div id="purchase" class="tab-content">
    <!-- Record Purchase -->
    <div class="card">
        <div class="card-header">
            <h2 class="card-title">Record Purchase</h2>
        </div>
        <div id="purchaseAlert"></div>
        <form id="purchaseForm" action="purchaseSave" method="post">
            <div class="form-grid">

                <div class="form-group">
                    <label>Vendor Name *</label>
                    <input type="text" id="vendorName" name="vendorName" required>
                </div>
                <div class="form-group">
                    <label>Purchase Date *</label>
                    <input type="date" id="purchaseDate" name="purchaseDate" required>
                </div>
                <div class="form-group">
                    <label>Product *</label>
                    <select id="purchaseProduct" onchange="getProduct()" name="product" required>
                        <option value="">Select Product..</option>
                        <c:forEach var="product" items="${products}">
                            <option value="${product.productCode}">${product.productName}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label>Quantity *</label>
                    <input type="number" id="purchaseQty" name="quantity" required>
                </div>
                <div class="form-group">
                    <label>Unit Price (₹) *</label>
                    <input type="number" id="purchaseUnitPrice" step="0.01" name="unitPrice" required>
                </div>
            </div>

            <div style="margin-top: var(--space-16); font-size: 18px; font-weight: 600;" >
                Total Amount: ₹<span id="purchaseTotal" >0.00</span>
            </div>

            <button type="submit" class="btn-primary" style="margin-top: var(--space-16);">Record Purchase</button>
            <c:choose>
                <c:when test="${not empty error}">
                    <div class="alert alert-danger shadow-sm">${error}</div>
                </c:when>
                <c:when test="${not empty success}">
                    <div class="alert alert-success shadow-sm">${success}</div>
                </c:when>
            </c:choose>
        </form>
    </div>

    <!-- Purchase History -->
    <div class="card">
        <div class="card-header">
            <h2 class="card-title">Purchase History</h2>
        </div>
        <table>
            <thead>
            <tr>
                <th>PO Number</th>
                <th>Date</th>
                <th>Vendor</th>
                <th>Product</th>
                <th>Quantity</th>
                <th>Total Amount</th>
            </tr>
            </thead>
            <tbody id="purchaseList">
            <tr><td colspan="6" class="empty-state">No purchases recorded yet</td></tr>
            </tbody>
        </table>
    </div>
</div>

<footer>
    © 2025 ERP System | Designed with 💚 in Teal & Cream
</footer>

<script>
    const qtyInput = document.getElementById("purchaseQty");
    const priceInput = document.getElementById("purchaseUnitPrice");
    const totalSpan = document.getElementById("purchaseTotal");

    function calculateTotal() {
        const qty = parseFloat(qtyInput.value) || 0;
        const price = parseFloat(priceInput.value) || 0;
        const total = qty * price;
        totalSpan.textContent = total.toFixed(2);
    }

    qtyInput.addEventListener("input", calculateTotal);
    priceInput.addEventListener("input", calculateTotal);
</script>



</body>
</html>
