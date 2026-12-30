<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List, com.tap.model.Restaurant, com.tap.model.User" %>
        <% User loggedInUser=(User) session.getAttribute("loggedInUser"); if (loggedInUser==null) {
            response.sendRedirect("login.jsp?error=Please login to view restaurants"); return; } %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Restaurants | FoodZ</title>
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
                                <li><a href="restaurants" class="active">Restaurants</a></li>
                                <li><a href="cart.jsp">Cart</a></li>
                                <li><a href="profile.jsp">Profile</a></li>
                                <li><a href="logoutServlet" class="btn btn-secondary">Logout</a></li>
                            </ul>
                        </nav>
                    </div>
                </header>

                <main class="container">
                    <div class="section-title">
                        <h2>Available Restaurants</h2>
                    </div>

                    <div class="restaurant-grid">
                        <% List<Restaurant> allRestaurants = (List<Restaurant>) request.getAttribute("allRestaurants");
                                if (allRestaurants != null && !allRestaurants.isEmpty()) {
                                for (Restaurant r : allRestaurants) {
                                %>
                                <a href="MenuServlet?restaurantId=<%= r.getRestaurantId() %>" class="restaurant-card">
                                    <div class="card">
                                        <div class="img-container">
                                            <img src="<%= r.getImagePath() %>" alt="<%= r.getName() %>">
                                        </div>
                                        <div class="restaurant-info">
                                            <div
                                                style="display: flex; justify-content: space-between; align-items: flex-start;">
                                                <h3 class="restaurant-name">
                                                    <%= r.getName() %>
                                                </h3>
                                                <div class="rating-badge">
                                                    <%= r.getRating() %> ★
                                                </div>
                                            </div>
                                            <p class="cuisine">
                                                <%= r.getCuisineType() %>
                                            </p>
                                            <div class="restaurant-meta" style="margin-top: 12px;">
                                                <span>🕒 <%= r.getDeliveryTime() %> mins</span>
                                                <span>•</span>
                                                <span style="color: #2ecc71;">📍 <%= r.getAddress() %></span>
                                            </div>
                                        </div>
                                    </div>
                                </a>
                                <% } } else { %>
                                    <div style="grid-column: 1 / -1; text-align: center; padding: 80px 0;">
                                        <img src="https://cdni.iconscout.com/illustration/premium/thumb/empty-cart-5521508-4610092.png?h=200"
                                            alt="Empty" style="width: 200px; opacity: 0.5;">
                                        <h3 style="margin-top: 24px; color: var(--text-light);">No restaurants currently
                                            available.</h3>
                                        <p style="color: var(--text-light);">Please check back later or explore other
                                            areas.</p>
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
                            &copy; 2024 FoodDel. Crafted with ❤️.
                        </p>
                    </div>
                </footer>

            </body>

            </html>