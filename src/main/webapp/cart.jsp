<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.tap.model.Cart, com.tap.model.CartItem, java.util.Map" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Your Cart | FoodZ</title>
            <!-- Parallel Font Loading -->
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;700&display=swap" rel="stylesheet">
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
                            <li><a href="cart.jsp" class="active">Cart</a></li>
                            <% if (session.getAttribute("loggedInUser") !=null) { %>
                                <li><a href="profile.jsp">Profile</a></li>
                                <li><a href="logoutServlet" class="btn btn-secondary">Logout</a></li>
                                <% } else { %>
                                    <li><a href="login.jsp" class="btn btn-secondary">Login</a></li>
                                    <% } %>
                        </ul>
                    </nav>
                </div>
            </header>

            <main class="container" style="margin-bottom: 80px;">
                <div class="cart-header">
                    <h1>Your Cart</h1>
                    <p style="color: var(--text-light); margin-top: 8px;">Review your items and proceed to checkout</p>
                </div>

                <% String msg=(String) session.getAttribute("cart_message"); if (msg !=null) { %>
                    <div
                        style="background: #ebfbee; color: #2b8a3e; padding: 12px; border-radius: 8px; margin-bottom: 24px; font-size: 14px; text-align: center;">
                        <%= msg %>
                    </div>
                    <% session.removeAttribute("cart_message"); } Cart cart=(Cart) session.getAttribute("cart"); if
                        (cart !=null && !cart.getItems().isEmpty()) { %>
                        <div
                            style="background: var(--white); border-radius: var(--radius); border: 1px solid var(--border); padding: 32px; box-shadow: var(--shadow);">
                            <div style="margin-bottom: 32px;">
                                <% for (CartItem item : cart.getItems().values()) { %>
                                    <div class="cart-item">
                                        <div style="flex: 1;">
                                            <h3 style="font-size: 18px; margin-bottom: 4px;">
                                                <%= item.getName() %>
                                            </h3>
                                            <p style="font-weight: 600; color: var(--text);">₹<%= item.getPrice() %>
                                            </p>
                                        </div>

                                        <div style="display: flex; align-items: center; gap: 32px;">
                                            <form action="CartServlet" method="post"
                                                style="display: flex; align-items: center; gap: 12px;">
                                                <input type="hidden" name="action" value="update">
                                                <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
                                                <input type="number" name="quantity" value="<%= item.getQuantity() %>"
                                                    min="1" max="10" class="form-input"
                                                    style="width: 64px; padding: 8px; text-align: center;">
                                                <button type="submit" class="btn btn-outline"
                                                    style="padding: 8px 16px; font-size: 14px;">Update</button>
                                            </form>

                                            <div
                                                style="min-width: 100px; text-align: right; font-weight: 700; font-size: 18px;">
                                                ₹<%= item.getSubtotal() %>
                                            </div>

                                            <form action="CartServlet" method="post">
                                                <input type="hidden" name="action" value="remove">
                                                <input type="hidden" name="itemId" value="<%= item.getItemId() %>">
                                                <button type="submit"
                                                    style="background: none; border: none; color: #ff4757; cursor: pointer; font-size: 14px; font-weight: 600;">Remove</button>
                                            </form>
                                        </div>
                                    </div>
                                    <% } %>
                            </div>

                            <div
                                style="border-top: 2px solid var(--border); padding-top: 24px; display: flex; justify-content: space-between; align-items: center;">
                                <div>
                                    <p style="font-size: 14px; color: var(--text-light);">Total Amount</p>
                                    <h2 style="font-size: 32px; color: var(--secondary);">₹<%= cart.getTotalPrice() %>
                                    </h2>
                                </div>
                                <div style="display: flex; gap: 16px;">
                                    <a href="restaurants" class="btn btn-secondary">Add More Items</a>
                                    <a href="checkout.jsp" class="btn btn-primary"
                                        style="padding: 12px 48px;">Checkout</a>
                                </div>
                            </div>
                        </div>
                        <% } else { %>
                            <div style="text-align: center; padding: 80px 0;">
                                <img src="https://cdni.iconscout.com/illustration/premium/thumb/empty-cart-5521508-4610092.png?h=240"
                                    alt="Empty Cart" style="width: 240px; opacity: 0.6;">
                                <h2 style="margin-top: 32px; color: var(--secondary);">Your cart is empty</h2>
                                <p style="color: var(--text-light); margin-top: 8px; margin-bottom: 32px;">Looks like
                                    you haven't added anything to your cart yet</p>
                                <a href="restaurants" class="btn btn-primary">Browse Restaurants</a>
                            </div>
                            <% } %>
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