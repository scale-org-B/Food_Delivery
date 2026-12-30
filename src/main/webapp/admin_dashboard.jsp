<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.tap.model.Order" %>
            <%@ page import="com.tap.model.Restaurant" %>
                <%@ page import="com.tap.daoImpl.OrderDAOImpl" %>
                    <%@ page import="com.tap.daoImpl.RestaurantDAOImpl" %>
                        <!DOCTYPE html>
                        <html lang="en">

                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>Admin Dashboard | FoodZ</title>
                            <!-- Fonts -->
                            <link rel="preconnect" href="https://fonts.googleapis.com">
                            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
                            <link
                                href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Outfit:wght@500;700&display=swap"
                                rel="stylesheet">
                            <!-- Icons -->
                            <link rel="stylesheet"
                                href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

                            <style>
                                :root {
                                    --primary: #fc8019;
                                    /* Swiggy Orange */
                                    --primary-hover: #e37317;
                                    --sidebar-bg: #1e1e2d;
                                    /* Deep Dark Blue */
                                    --sidebar-hover: #2b2b40;
                                    --bg-color: #f3f4f6;
                                    --card-bg: #ffffff;
                                    --text-dark: #333333;
                                    --text-light: #6b7280;
                                    --border-color: #e5e7eb;
                                    --success: #10b981;
                                    --warning: #f59e0b;
                                    --radius: 12px;
                                    --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
                                }

                                * {
                                    margin: 0;
                                    padding: 0;
                                    box-sizing: border-box;
                                    font-family: 'Inter', sans-serif;
                                }

                                body {
                                    background-color: var(--bg-color);
                                    color: var(--text-dark);
                                    display: flex;
                                    min-height: 100vh;
                                }

                                /* Sidebar */
                                .sidebar {
                                    width: 260px;
                                    background-color: var(--sidebar-bg);
                                    color: white;
                                    display: flex;
                                    flex-direction: column;
                                    position: fixed;
                                    height: 100vh;
                                    left: 0;
                                    top: 0;
                                    z-index: 50;
                                }

                                .brand {
                                    padding: 24px;
                                    font-family: 'Outfit', sans-serif;
                                    font-size: 24px;
                                    font-weight: 700;
                                    color: white;
                                    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                                    display: flex;
                                    align-items: center;
                                    gap: 8px;
                                }

                                .brand span {
                                    color: var(--primary);
                                }

                                .nav-menu {
                                    padding: 24px 16px;
                                    flex: 1;
                                }

                                .nav-item {
                                    display: flex;
                                    align-items: center;
                                    gap: 12px;
                                    padding: 12px 16px;
                                    color: #9ca3af;
                                    text-decoration: none;
                                    border-radius: 8px;
                                    transition: all 0.3s ease;
                                    margin-bottom: 8px;
                                    cursor: pointer;
                                    font-weight: 500;
                                    border: none;
                                    background: none;
                                    width: 100%;
                                    text-align: left;
                                    font-size: 15px;
                                }

                                .nav-item:hover,
                                .nav-item.active {
                                    background-color: rgba(252, 128, 25, 0.1);
                                    color: var(--primary);
                                }

                                .nav-item i {
                                    width: 20px;
                                    text-align: center;
                                }

                                .logout-btn {
                                    margin: 24px;
                                    padding: 12px;
                                    background-color: rgba(255, 255, 255, 0.05);
                                    color: white;
                                    text-decoration: none;
                                    text-align: center;
                                    border-radius: 8px;
                                    transition: all 0.2s;
                                    display: block;
                                }

                                .logout-btn:hover {
                                    background-color: rgba(255, 255, 255, 0.1);
                                }

                                /* Main Content */
                                .main-content {
                                    margin-left: 260px;
                                    /* Width of sidebar */
                                    flex: 1;
                                    padding: 32px;
                                }

                                .header {
                                    display: flex;
                                    justify-content: space-between;
                                    align-items: center;
                                    margin-bottom: 32px;
                                }

                                .header h1 {
                                    font-size: 28px;
                                    font-weight: 700;
                                    color: var(--text-dark);
                                }

                                .admin-profile {
                                    display: flex;
                                    align-items: center;
                                    gap: 12px;
                                }

                                .avatar {
                                    width: 40px;
                                    height: 40px;
                                    background-color: var(--primary);
                                    border-radius: 50%;
                                    display: flex;
                                    align-items: center;
                                    justify-content: center;
                                    color: white;
                                    font-weight: 600;
                                }

                                /* Sections */
                                .section {
                                    display: none;
                                    animation: fadeIn 0.4s ease;
                                }

                                .section.active {
                                    display: block;
                                }

                                @keyframes fadeIn {
                                    from {
                                        opacity: 0;
                                        transform: translateY(10px);
                                    }

                                    to {
                                        opacity: 1;
                                        transform: translateY(0);
                                    }
                                }

                                /* Tables */
                                .card {
                                    background: var(--card-bg);
                                    border-radius: var(--radius);
                                    box-shadow: var(--shadow);
                                    overflow: hidden;
                                }

                                .table-container {
                                    overflow-x: auto;
                                }

                                table {
                                    width: 100%;
                                    border-collapse: collapse;
                                    white-space: nowrap;
                                }

                                th {
                                    background-color: #f9fafb;
                                    text-align: left;
                                    padding: 16px 24px;
                                    font-weight: 600;
                                    color: var(--text-light);
                                    font-size: 13px;
                                    text-transform: uppercase;
                                    letter-spacing: 0.05em;
                                }

                                td {
                                    padding: 16px 24px;
                                    border-top: 1px solid var(--border-color);
                                    font-size: 14px;
                                    color: var(--text-dark);
                                }

                                tr:hover {
                                    background-color: #f9fafb;
                                }

                                /* Status Badges */
                                .status {
                                    padding: 4px 12px;
                                    border-radius: 99px;
                                    font-size: 12px;
                                    font-weight: 600;
                                    display: inline-block;
                                }

                                .status.delivered {
                                    background-color: #d1fae5;
                                    color: #065f46;
                                }

                                .status.pending {
                                    background-color: #fef3c7;
                                    color: #92400e;
                                }

                                .status.cancelled {
                                    background-color: #fee2e2;
                                    color: #991b1b;
                                }

                                /* Forms */
                                .form-container {
                                    max-width: 800px;
                                    background: var(--card-bg);
                                    padding: 40px;
                                    border-radius: var(--radius);
                                    box-shadow: var(--shadow);
                                }

                                .form-header {
                                    margin-bottom: 32px;
                                    padding-bottom: 24px;
                                    border-bottom: 1px solid var(--border-color);
                                }

                                .form-header h2 {
                                    font-size: 20px;
                                    font-weight: 600;
                                }

                                .form-grid {
                                    display: grid;
                                    grid-template-columns: repeat(2, 1fr);
                                    gap: 24px;
                                }

                                .full-width {
                                    grid-column: 1 / -1;
                                }

                                .form-group {
                                    margin-bottom: 8px;
                                    /* handled by grid gap usually */
                                }

                                label {
                                    display: block;
                                    margin-bottom: 8px;
                                    font-size: 14px;
                                    font-weight: 500;
                                    color: var(--text-dark);
                                }

                                input,
                                select,
                                textarea {
                                    width: 100%;
                                    padding: 12px;
                                    border: 1px solid var(--border-color);
                                    border-radius: 8px;
                                    font-size: 14px;
                                    transition: border-color 0.2s;
                                    background-color: #f9fafb;
                                }

                                input:focus,
                                select:focus,
                                textarea:focus {
                                    outline: none;
                                    border-color: var(--primary);
                                    background-color: white;
                                    box-shadow: 0 0 0 3px rgba(252, 128, 25, 0.1);
                                }

                                textarea {
                                    min-height: 120px;
                                    resize: vertical;
                                }

                                .submit-btn {
                                    background-color: var(--primary);
                                    color: white;
                                    padding: 14px 28px;
                                    border: none;
                                    border-radius: 8px;
                                    font-weight: 600;
                                    cursor: pointer;
                                    transition: background-color 0.2s;
                                    width: 100%;
                                    margin-top: 24px;
                                    font-size: 15px;
                                }

                                .submit-btn:hover {
                                    background-color: var(--primary-hover);
                                }

                                /* Responsive */
                                @media (max-width: 1024px) {
                                    .form-grid {
                                        grid-template-columns: 1fr;
                                    }
                                }
                            </style>
                        </head>

                        <body>
                            <!-- Auth Check -->
                            <% if (session.getAttribute("loggedInUser")==null ||
                                !"Admin".equals(session.getAttribute("role"))) { response.sendRedirect("login.jsp");
                                return; } %>

                                <!-- Sidebar -->
                                <aside class="sidebar">
                                    <div class="brand">
                                        <i class="fas fa-utensils"></i> Food<span>Z</span>
                                    </div>
                                    <nav class="nav-menu">
                                        <button class="nav-item active" onclick="showSection('orders')">
                                            <i class="fas fa-shopping-bag"></i> Orders
                                        </button>
                                        <button class="nav-item" onclick="showSection('add-restaurant')">
                                            <i class="fas fa-store"></i> Add Restaurant
                                        </button>
                                        <button class="nav-item" onclick="showSection('add-menu')">
                                            <i class="fas fa-hamburger"></i> Add Menu Item
                                        </button>
                                        <button class="nav-item" onclick="showSection('manage-restaurant')">
                                            <i class="fas fa-trash"></i> Manage Restaurants
                                        </button>

                                    </nav>
                                    <a href="logoutServlet" class="logout-btn">
                                        <i class="fas fa-sign-out-alt"></i> Logout
                                    </a>
                                </aside>

                                <!-- Main Content -->
                                <main class="main-content">
                                    <div class="header">
                                        <h1 id="page-title">Dashboard</h1>
                                        <div class="admin-profile">
                                            <span>Welcome, Admin</span>
                                            <div class="avatar">A</div>
                                        </div>
                                    </div>

                                    <!-- Message Display -->
                                    <% String msg=request.getParameter("msg"); String
                                        error=request.getParameter("error"); if(msg !=null) { %>
                                        <div
                                            style="background: #ecfdf5; color: #065f46; padding: 16px; border-radius: 8px; margin-bottom: 24px; border: 1px solid #a7f3d0;">
                                            <i class="fas fa-check-circle"></i>
                                            <%= msg %>
                                        </div>
                                        <% } if(error !=null) { %>
                                            <div
                                                style="background: #fef2f2; color: #991b1b; padding: 16px; border-radius: 8px; margin-bottom: 24px; border: 1px solid #fecaca;">
                                                <i class="fas fa-exclamation-circle"></i>
                                                <%= error %>
                                            </div>
                                            <% } %>

                                                <!-- Orders Section -->
                                                <section id="orders" class="section active">
                                                    <div class="card">
                                                        <div class="table-container">
                                                            <table>
                                                                <thead>
                                                                    <tr>
                                                                        <th>Order ID</th>
                                                                        <th>User ID</th>
                                                                        <th>Amount</th>
                                                                        <th>Status</th>
                                                                        <th>Payment</th>
                                                                        <th>Date</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                                    <% OrderDAOImpl orderDAO=new OrderDAOImpl();
                                                                        List<Order> orders = orderDAO.getAllOrders();
                                                                        if (orders != null && !orders.isEmpty()) {
                                                                        for (Order o : orders) { %>
                                                                        <tr>
                                                                            <td>#<%= o.getOrderId() %>
                                                                            </td>
                                                                            <td>User #<%= o.getUserId() %>
                                                                            </td>
                                                                            <td style="font-weight: 600;">₹<%=
                                                                                    o.getTotalAmount() %>
                                                                            </td>
                                                                            <td>
                                                                                <span class="status <%= "Delivered".equalsIgnoreCase(o.getStatus())

                                                                                    ? "delivered" : "pending" %>">
                                                                                    <%= o.getStatus() %>
                                                                                </span>
                                                                            </td>
                                                                            <td>
                                                                                <%= o.getPaymentMode() %>
                                                                            </td>
                                                                            <td>
                                                                                <%= o.getOrderDate() %>
                                                                            </td>
                                                                        </tr>
                                                                        <% } } else { %>
                                                                            <tr>
                                                                                <td colspan="6"
                                                                                    style="text-align: center; color: var(--text-light);">
                                                                                    No orders found.</td>
                                                                            </tr>
                                                                            <% } %>
                                                                </tbody>
                                                            </table>
                                                        </div>
                                                    </div>
                                                </section>

                                                <!-- Add Restaurant Section -->
                                                <section id="add-restaurant" class="section">
                                                    <div class="form-container">
                                                        <div class="form-header">
                                                            <h2>Register New Restaurant</h2>
                                                            <p style="color: var(--text-light); margin-top: 4px;">Enter
                                                                the details of the new partner restaurant.</p>
                                                        </div>
                                                        <form action="AdminActionServlet" method="post">
                                                            <input type="hidden" name="action" value="addRestaurant">
                                                            <div class="form-grid">
                                                                <div class="form-group">
                                                                    <label>Restaurant Name</label>
                                                                    <input type="text" name="name"
                                                                        placeholder="e.g. Spice Garden" required>
                                                                </div>
                                                                <div class="form-group">
                                                                    <label>Cuisine Type</label>
                                                                    <input type="text" name="cuisine"
                                                                        placeholder="e.g. North Indian, Italian"
                                                                        required>
                                                                </div>
                                                                <div class="form-group">
                                                                    <label>Delivery Time (mins)</label>
                                                                    <input type="number" name="time" placeholder="30"
                                                                        required>
                                                                </div>
                                                                <div class="form-group">
                                                                    <label>Image Path</label>
                                                                    <input type="text" name="image"
                                                                        placeholder="images/restaurant.jpg" required>
                                                                </div>
                                                                <div class="form-group full-width">
                                                                    <label>Address</label>
                                                                    <input type="text" name="address"
                                                                        placeholder="Full physical address" required>
                                                                </div>
                                                            </div>
                                                            <button type="submit" class="submit-btn">Add
                                                                Restaurant</button>
                                                        </form>
                                                    </div>
                                                </section>

                                                <!-- Add Menu Section -->
                                                <section id="add-menu" class="section">
                                                    <div class="form-container">
                                                        <div class="form-header">
                                                            <h2>Add Menu Item</h2>
                                                            <p style="color: var(--text-light); margin-top: 4px;">Add
                                                                delicious items to an existing restaurant menu.</p>
                                                        </div>
                                                        <form action="AdminActionServlet" method="post">
                                                            <input type="hidden" name="action" value="addMenu">
                                                            <div class="form-grid">
                                                                <div class="form-group full-width">
                                                                    <label>Select Restaurant</label>
                                                                    <select name="restaurantId" required>
                                                                        <% RestaurantDAOImpl restDAO=new
                                                                            RestaurantDAOImpl(); List<Restaurant> rests
                                                                            = restDAO.getAllRestaurants();
                                                                            if(rests != null) {
                                                                            for(Restaurant r : rests) { %>
                                                                            <option value="<%= r.getRestaurantId() %>">
                                                                                <%= r.getName() %> (<%=
                                                                                        r.getCuisineType() %>)
                                                                            </option>
                                                                            <% } } %>
                                                                    </select>
                                                                </div>
                                                                <div class="form-group">
                                                                    <label>Item Name</label>
                                                                    <input type="text" name="itemName"
                                                                        placeholder="e.g. Paneer Butter Masala"
                                                                        required>
                                                                </div>
                                                                <div class="form-group">
                                                                    <label>Price (₹)</label>
                                                                    <input type="number" step="0.01" name="price"
                                                                        placeholder="0.00" required>
                                                                </div>
                                                                <div class="form-group full-width">
                                                                    <label>Image Path</label>
                                                                    <input type="text" name="image"
                                                                        placeholder="images/dish_name.jpg" required>
                                                                    <small
                                                                        style="color: var(--text-light); display: block; margin-top: 4px;"><i
                                                                            class="fas fa-info-circle"></i> Use
                                                                        'images/filename.jpg' for local files.</small>
                                                                </div>
                                                                <div class="form-group full-width">
                                                                    <label>Description</label>
                                                                    <textarea name="description"
                                                                        placeholder="Describe the dish..."
                                                                        required></textarea>
                                                                </div>
                                                            </div>
                                                            <button type="submit" class="submit-btn">Add Menu
                                                                Item</button>
                                                        </form>
                                                    </div>
                                                </section>

                                                <!-- Manage Restaurant Section -->
                                                <section id="manage-restaurant" class="section">
                                                    <div class="form-container">
                                                        <div class="form-header">
                                                            <h2>Manage Restaurants</h2>
                                                            <p style="color: var(--text-light); margin-top: 4px;">
                                                                View and remove restaurants from the platform.
                                                            </p>
                                                        </div>

                                                        <div class="card">
                                                            <div class="table-container">
                                                                <table>
                                                                    <thead>
                                                                        <tr>
                                                                            <th>ID</th>
                                                                            <th>Name</th>
                                                                            <th>Cuisine</th>
                                                                            <th>Delivery Time</th>
                                                                            <th>Rating</th>
                                                                            <th>Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody>
                                                                        <% RestaurantDAOImpl dao=new
                                                                            RestaurantDAOImpl(); List<Restaurant> list =
                                                                            dao.getAllRestaurants();

                                                                            if (list != null && !list.isEmpty()) {
                                                                            for (Restaurant r : list) {
                                                                            %>
                                                                            <tr>
                                                                                <td>#<%= r.getRestaurantId() %>
                                                                                </td>
                                                                                <td>
                                                                                    <%= r.getName() %>
                                                                                </td>
                                                                                <td>
                                                                                    <%= r.getCuisineType() %>
                                                                                </td>
                                                                                <td>
                                                                                    <%= r.getDeliveryTime() %> mins
                                                                                </td>
                                                                                <td>⭐ <%= r.getRating() %>
                                                                                </td>
                                                                                <td>
                                                                                    <a href="AdminActionServlet?action=deleteRestaurant&restaurantId=<%= r.getRestaurantId() %>"
                                                                                        onclick="return confirm('Are you sure you want to delete this restaurant?');"
                                                                                        style="color: red; font-weight: 600;">
                                                                                        <i class="fas fa-trash"></i>
                                                                                        Delete
                                                                                    </a>
                                                                                </td>
                                                                            </tr>
                                                                            <% } } else { %>
                                                                                <tr>
                                                                                    <td colspan="6"
                                                                                        style="text-align:center;">
                                                                                        No restaurants found.
                                                                                    </td>
                                                                                </tr>
                                                                                <% } %>
                                                                    </tbody>
                                                                </table>
                                                            </div>
                                                        </div>

                                                    </div>
                                                </section>


                                </main>

                                <script>
                                    function showSection(id) {
                                        // Update active class on content sections
                                        document.querySelectorAll('.section').forEach(s => s.classList.remove('active'));
                                        document.getElementById(id).classList.add('active');

                                        // Update active class on nav buttons
                                        document.querySelectorAll('.nav-item').forEach(b => b.classList.remove('active'));
                                        event.currentTarget.classList.add('active');

                                        // Update Page Title
                                        const titleMap = {
                                            'orders': 'Orders Overview',
                                            'add-restaurant': 'Add Restaurant',
                                            'add-menu': 'Add Menu Item',
                                            'manage-restaurant': 'Manage Restaurants'




                                        };
                                        document.getElementById('page-title').innerText = titleMap[id];
                                    }
                                </script>





                        </body>

                        </html>