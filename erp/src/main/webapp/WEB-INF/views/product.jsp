<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html xmlns:c="http://www.w3.org/1999/XSL/Transform">
<head>
    <title>Products</title>
    <style>
        :root {
            --teal-main: #008080;
            --teal-hover: #006666;
            --cream-bg: #fdfaf6;
            --cream-light: #fff9f0;
            --text-dark: #2c3e50;
            --text-light: #5f6b73;
            --border-light: #ddd;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: var(--cream-bg);
            color: var(--text-dark);
            margin: 0;
            padding: 20px;
        }

        .navbar {
            background-color: var(--teal-main);
            padding: 15px 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            display: flex; /* Added for alignment */
            justify-content: space-between; /* Added for alignment */
            align-items: center;
        }

        .navbar-brand {
            color: var(--cream-light);
            font-size: 1.5rem;
            font-weight: bold;
            text-decoration: none;
        }

        /* Style for the link in the navbar */
        .navbar a {
            color: #fff;
            text-decoration: none;
            font-weight: 500;
            padding: 8px 15px;
            border: 1px solid transparent;
            border-radius: 6px;
            transition: background-color 0.3s ease;
        }

        .navbar a:hover {
            background-color: var(--teal-hover);
        }

        .card {
            background: var(--cream-light);
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
            border: 1px solid var(--border-light);
        }

        .card-header {
            border-bottom: 2px solid var(--teal-main);
            margin-bottom: 15px;
            padding-bottom: 5px;
        }

        .card-title {
            font-size: 1.4rem;
            color: var(--teal-main);
            margin: 0;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: var(--text-dark);
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid var(--border-light);
            font-size: 1rem;
            box-sizing: border-box;
        }

        .btn {
            padding: 10px 20px;
            background-color: var(--teal-main);
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 20px; /* Increased margin for button */
            display: block;
        }

        .btn:hover {
            background-color: var(--teal-hover);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 12px;
            border: 1px solid var(--border-light);
            text-align: left;
            font-size: 0.95rem;
        }

        th {
            background-color: var(--teal-main);
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .empty-state {
            text-align: center;
            color: var(--text-light);
            font-style: italic;
            padding: 15px;
        }

        footer {
            background-color: var(--teal-main);
            color: #fff8dc;
            text-align: center;
            padding: 20px 0;
            border-radius: 10px;
            font-size: 0.95rem;
            margin-top: 40px;
        }

        footer a {
            color: #fff8dc;
            font-weight: bold;
            text-decoration: none;
        }

        footer a:hover {
            text-decoration: underline;
        }

        .error {
            color: red;
            font-size: 0.9rem;
            margin-top: 5px;
        }

        .alert {
            padding: 15px;
            margin-bottom: 20px;
            border: 1px solid transparent;
            border-radius: 4px;
            text-align: center;
        }

        .alert-success {
            color: #155724;
            background-color: #d4edda;
            border-color: #c3e6cb;
        }

        .alert-danger {
            color: #721c24;
            background-color: #f8d7da;
            border-color: #f5c6cb;
        }
    </style>
</head>
<body>
<header>
    <nav class="navbar shadow-sm">
        <a class="navbar-brand" href="#">📦 ERP System</a>
    </nav>
</header>

<div id="content-container">

    <div class="card">
        <div class="card-header">
            <h2 class="card-title">Add New Product</h2>
        </div>

        <form id="saveProduct" action="saveProduct" method="post" onsubmit="return validateProductForm()">
            <div class="form-grid">
                <div class="form-group">
                    <label>Product Name *</label>
                    <input type="text" id="productName" name="productName" required>
                    <div class="error" id="nameError"></div>
                </div>
                <div class="form-group">
                    <label>Category *</label>
                    <select id="productCategory" name="category" required>
                        <option value="">Select Category</option>
                        <option value="Electronics">Electronics</option>
                        <option value="Clothing">Clothing</option>
                        <option value="Food">Food</option>
                        <option value="Furniture">Furniture</option>
                        <option value="Other">Other</option>
                    </select>
                    <div class="error" id="categoryError"></div>
                </div>
                <div class="form-group">
                    <label>Unit of Measurement *</label>
                    <select id="productUOM" name="unitOfMeasure" required>
                        <option value="">Select Unit</option>
                        <option value="PCS">PCS</option>
                        <option value="KG">KG</option>
                        <option value="LTR">LTR</option>
                        <option value="BOX">BOX</option>
                    </select>
                    <div class="error" id="uomError"></div>
                </div>
                <div class="form-group">
                    <label>Purchase Price (₹) *</label>
                    <input type="number" id="purchasePrice" step="0.01" name="purchasePrice" required>
                    <div class="error" id="purchaseError"></div>
                </div>
                <div class="form-group">
                    <label>Selling Price (₹) *</label>
                    <input type="number" id="sellingPrice" step="0.01" name="sellingPrice" required>
                    <div class="error" id="sellingError"></div>
                </div>
                <div class="form-group">
                    <label>Reorder Level *</label>
                    <input type="number" id="reorderLevel" value="10" name="reorderLevel" required>
                    <div class="error" id="reorderError"></div>
                </div>
                <div class="form-group">
                    <label>Opening Stock *</label>
                    <input type="number" id="openingStock" value="0" name="currentStock" required>
                    <div class="error" id="stockError"></div>
                </div>
            </div>
            <button type="submit" class="btn">Add Product</button>
        </form>
    </div>

    <c:choose>
        <c:when test="${not empty error}">
            <div class="alert alert-danger shadow-sm">${error}</div>
        </c:when>
        <c:when test="${not empty success}">
            <div class="alert alert-success shadow-sm">${success}</div>
        </c:when>
    </c:choose>

    <div class="card">
        <div class="card-header">
            <h2 class="card-title">View Products</h2>
        </div>

        <c:choose>
            <%-- CORRECTED: Using 'products' attribute from the controller --%>
            <c:when test="${not empty products}">
                <table>
                    <thead>
                    <tr>
                        <th>Code/ID</th>
                        <th>Product Name</th>
                        <th>Category</th>
                        <th>Unit</th>
                        <th>Purchase Price (₹)</th>
                        <th>Selling Price (₹)</th>
                        <th>Reorder Level</th>
                        <th>Current Stock</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="product" items="${products}">
                        <tr>
                            <%-- Assuming 'productCode' or 'id' for the first column --%>
                            <td>${product.productCode}</td>
                            <td>${product.productName}</td>
                            <td>${product.category}</td>
                            <td>${product.unitOfMeasure}</td>
                            <td>${product.purchasePrice}</td>
                            <td>${product.sellingPrice}</td>
                            <td>${product.reorderLevel}</td>
                            <td>${product.currentStock}</td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </c:when>
            <c:otherwise>
                <p class="empty-state">No products found. Please add a new product using the form above.</p>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<footer>
    &copy; 2025 Healing Hands Hospital. All rights reserved. | Designed using ERP System Styles
</footer>

<script>
    function validateProductForm() {
        let isValid = true;

        // Clear previous errors
        document.querySelectorAll(".error").forEach(e => e.textContent = "");

        const name = document.getElementById("productName").value.trim();
        const category = document.getElementById("productCategory").value;
        const uom = document.getElementById("productUOM").value;
        const purchase = parseFloat(document.getElementById("purchasePrice").value);
        const selling = parseFloat(document.getElementById("sellingPrice").value);
        const reorder = parseInt(document.getElementById("reorderLevel").value);
        const stock = parseInt(document.getElementById("openingStock").value);

        if (name === "" || name.length < 2) {
            document.getElementById("nameError").textContent = "Product name must be at least 2 characters.";
            isValid = false;
        }

        if (category === "") {
            document.getElementById("categoryError").textContent = "Please select a category.";
            isValid = false;
        }

        if (uom === "") {
            document.getElementById("uomError").textContent = "Please select a unit of measurement.";
            isValid = false;
        }

        if (isNaN(purchase) || purchase <= 0) {
            document.getElementById("purchaseError").textContent = "Enter a valid purchase price greater than 0.";
            isValid = false;
        }

        if (isNaN(selling) || selling <= 0) {
            document.getElementById("sellingError").textContent = "Enter a valid selling price greater than 0.";
            isValid = false;
        }

        if (!isNaN(purchase) && !isNaN(selling) && selling < purchase) {
            document.getElementById("sellingError").textContent = "Selling price cannot be less than purchase price.";
            isValid = false;
        }

        if (isNaN(reorder) || reorder < 0) {
            document.getElementById("reorderError").textContent = "Reorder level cannot be negative.";
            isValid = false;
        }

        if (isNaN(stock) || stock < 0) {
            document.getElementById("stockError").textContent = "Opening stock cannot be negative.";
            isValid = false;
        }

        return isValid;
    }
</script>

</body>
</html>