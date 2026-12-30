<%-- FIXED VERSION --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <%@ page import="com.tap.model.MenuItem, java.util.List" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Menu | FoodZ</title>
                <!-- Parallel Font Loading -->
                <link rel="preconnect" href="https://fonts.googleapis.com">
                <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
                <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;700&display=swap"
                    rel="stylesheet">
                <link rel="stylesheet" href="style.css">
            </head>

            <body>

                <!-- Navigation -->
                <header>
                    <div class="container">
                        <nav>
                            <a href="home.jsp" class="logo">Food<span>Z</span></a>
                            <ul class="nav-links">
                                <li><a href="home.jsp">Home</a></li>
                                <li><a href="restaurants">Restaurants</a></li>
                                <li><a href="cart.jsp">Cart</a></li>
                                <% if (session.getAttribute("loggedInUser")==null) { %>
                                    <li><a href="login.jsp" class="btn btn-secondary">Login</a></li>
                                    <% } else { %>
                                        <li><a href="profile.jsp">Profile</a></li>
                                        <li><a href="logoutServlet" class="btn btn-secondary">Logout</a></li>
                                        <% } %>
                            </ul>
                        </nav>
                    </div>
                </header>

                <div class="menu-header">
                    <div class="container">
                        <h1>Our Menu</h1>
                        <p style="color: rgba(255,255,255,0.7); margin-top: 8px;">Discover delicious dishes crafted with
                            passion</p>
                    </div>
                </div>

                <main class="container" style="margin-bottom: 80px;">
                    <div style="max-width: 800px; margin: 0 auto;">
                        <% List<MenuItem> menuList = (List <MenuItem>) request.getAttribute("menuList");
                            if (menuList != null && !menuList.isEmpty()) {
                            for (MenuItem item : menuList) {
                            %>
                            <div class="menu-item">
                                <div class="menu-item-info">
                                    <h3 class="menu-item-name">
                                        <%= item.getItemName() %>
                                    </h3>
                                    <div class="menu-item-price">₹<%= item.getPrice() %>
                                    </div>
                                    <p class="menu-item-desc">
                                        <%= (item.getDescription() !=null) ? item.getDescription()
                                            : "Fresh and delicious dish prepared with the finest ingredients." %>
                                    </p>

                                    <form action="CartServlet" method="post" style="margin-top: 24px;">
                                        <input type="hidden" name="action" value="add">
                                        <input type="hidden" name="itemId" value="<%= item.getMenuId() %>">
                                        <input type="hidden" name="restaurantId"
                                            value='<%= request.getAttribute("restaurantId") %>'>
                                        <input type="hidden" name="name" value="<%= item.getItemName() %>">
                                        <input type="hidden" name="price" value="<%= item.getPrice() %>">

                                        <div style="display: flex; gap: 12px; align-items: center;">
                                            <div class="form-group" style="margin-bottom: 0;">
                                                <input type="number" name="quantity" value="1" min="1" max="10"
                                                    class="form-input"
                                                    style="width: 70px; padding: 10px; text-align: center;">
                                            </div>
                                            <button type="submit" class="btn btn-outline" style="padding: 10px 20px;">
                                                ADD +
                                            </button>
                                        </div>
                                    </form>
                                </div>
                                <% if (item.getImagePath() !=null && !item.getImagePath().isEmpty()) { %>
                                    <img src="<%= item.getImagePath() %>" alt="<%= item.getItemName() %>"
                                        class="menu-item-image">
                                    <% } else { %>
                                        <img src="https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&q=60&w=200"
                                            alt="Food" class="menu-item-image">
                                        <% } %>
                            </div>
                            <% } } else { %>
                                <div style="text-align: center; padding: 80px 0;">
                                    <img src="https://cdni.iconscout.com/illustration/premium/thumb/empty-cart-5521508-4610092.png?h=200"
                                        alt="Empty" style="width: 200px; opacity: 0.5;">
                                    <h3 style="margin-top: 24px; color: var(--text-light);">Menu items coming soon!</h3>
                                    <p style="color: var(--text-light);">Please check back later or explore other
                                        restaurants.</p>
                                    <a href="restaurants" class="btn btn-primary" style="margin-top: 32px;">Back to
                                        Restaurants</a>
                                </div>
                                <% } %>
                    </div>
                </main>
                <footer>
                    <div class="container">
                        <div class="footer-content">
                            <div>
                                <div class="footer-logo">Food<span>Z</span></div>
                                <p class="footer-text">Delivering happiness, one meal at a time. The best food from
                                    top-rated restaurants, delivered fresh to your door.</p>
                            </div>
                        </div>
                        <p
                            style="text-align: center; color: #93959F; font-size: 14px; border-top: 1px solid #484C5C; padding-top: 32px;">
                            &copy; 2024 FoodZ. Crafted with ❤️.
                        </p>
                    </div>
                </footer>

            </body>

            </html>