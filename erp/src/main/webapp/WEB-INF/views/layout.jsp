<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>ERP System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet"
          integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
          crossorigin="anonymous">
    <style>
        :root {
            --cream-bg: #fdfaf6;
            --cream-light: #fff9f0;
            --teal-main: #008b8b;
            --teal-hover: #007a7a;
            --teal-light: #e0f2f2;
            --text-dark: #2c3e50;
            --text-light: #5f6b73;
        }

        body {
            background: linear-gradient(135deg, var(--cream-bg), var(--cream-light));
            color: var(--text-dark);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Navbar */
        .navbar {
            background: var(--teal-main) !important;
            box-shadow: 0 4px 12px rgba(0, 139, 139, 0.2);
        }

        .navbar-brand {
            color: var(--cream-bg) !important;
            font-weight: bold;
            font-size: 1.4rem;
            transition: transform 0.3s ease;
        }

        .navbar-brand:hover {
            transform: scale(1.05);
        }

        /* Container */
        .container {
            background-color: var(--cream-light);
            border-radius: 16px;
            padding: 30px;
            box-shadow: 0 8px 24px rgba(0, 139, 139, 0.15);
            margin-top: 30px;
            margin-bottom: 30px;
            flex: 1;
        }

        /* Header */
        .header {
            text-align: center;
            margin-bottom: 30px;
            padding: 20px;
            background: linear-gradient(135deg, var(--teal-light), var(--cream-light));
            border-radius: 12px;
            border: 2px solid var(--teal-main);
        }

        .header h1 {
            color: var(--teal-main);
            margin-bottom: 10px;
        }

        .header p {
            color: var(--text-light);
            margin: 0;
        }

        /* Navigation Tabs */
        .nav-tabs {
            border-bottom: 3px solid var(--teal-main);
            justify-content: center;
            background-color: var(--cream-bg);
            border-radius: 12px 12px 0 0;
        }

        .nav-link {
            color: var(--teal-main);
            font-weight: 600;
            border-radius: 10px 10px 0 0;
            transition: all 0.3s ease;
            padding: 12px 24px;
        }

        .nav-link:hover {
            background-color: var(--teal-hover);
            color: white;
            transform: translateY(-2px);
        }

        .nav-link.active {
            background-color: var(--teal-main) !important;
            color: white !important;
        }

        /* Tab Content */
        .tab-content {
            background: var(--cream-light);
            border-radius: 0 0 12px 12px;
            box-shadow: 0 6px 16px rgba(0, 139, 139, 0.12);
            padding: 30px;
            border: 2px solid var(--teal-light);
            border-top: none;
            min-height: 300px;
        }

        .tab-content > div {
            display: none;
        }

        .tab-content > .active {
            display: block;
        }

        /* Footer */
        footer {
            background-color: var(--teal-main);
            color: var(--cream-light);
            text-align: center;
            padding: 15px 0;
        }

        footer a {
            color: var(--cream-light);
            text-decoration: none;
            font-weight: bold;
        }

        footer a:hover {
            text-decoration: underline;
        }

        /* Placeholder Content */
        .content-placeholder {
            text-align: center;
            padding: 40px;
            color: var(--text-light);
        }

        .content-placeholder h3 {
            color: var(--teal-main);
            margin-bottom: 15px;
        }

    </style>
</head>
<body>
<header>
    <nav class="navbar shadow-sm">
        <div class="container-fluid">
            <a class="navbar-brand" href="#" onclick="switchTab('dashboard'); return false;">
                📦 ERP System
            </a>
        </div>
    </nav>
</header>

<div class="container">
    <!-- Navigation Tabs -->
    <ul class="nav nav-tabs" id="erpTabs">
        <li class="nav-item"><a class="nav-link active" href="#" onclick="switchTab('dashboard'); return false;">Dashboard</a></li>
        <li class="nav-item"><a class="nav-link" href="products">Products</a></li>
        <li class="nav-item"><a class="nav-link" href="stock">Stock</a></li>
        <li class="nav-item"><a class="nav-link" href="sales">Sales</a></li>
        <li class="nav-item"><a class="nav-link" href="purchase">Purchase</a></li>
        <li class="nav-item"><a class="nav-link" href="reports">Reports</a></li>
    </ul>

    <!-- Tab Content -->
    <div class="tab-content">
        <div id="dashboard" class="active">
            <div class="content-placeholder">
                <h3>Dashboard</h3>
                <p>Welcome to the ERP System Dashboard</p>
            </div>
        </div>
    </div>
</div>

<footer>
    &copy; 2025 Healing Hands Hospital. All rights reserved. | Designed using Bootstrap
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function switchTab(tabId) {
        // Hide all tab content
        document.querySelectorAll('.tab-content > div').forEach(div => div.classList.remove('active'));

        // Show selected tab
        const selectedTab = document.getElementById(tabId);
        if (selectedTab) selectedTab.classList.add('active');

        // Update active state on nav links
        document.querySelectorAll('.nav-link').forEach(link => link.classList.remove('active'));
        event.target.classList.add('active');
    }
</script>
</body>
</html>
