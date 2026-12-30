<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.tap.model.Cart" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>Checkout - Food Delivery</title>
            <link rel="stylesheet" href="style.css">
        </head>

        <body>
            <header>
                <div class="container">
                    <nav>
                        <div class="logo">FoodZ</div>
                        <ul class="nav-links">
                            <li><a href="home.jsp">Home</a></li>
                            <li><a href="cart.jsp">Cart</a></li>
                        </ul>
                    </nav>
                </div>
            </header>

            <div class="container">
                <div class="form-container">
                    <h2>Checkout</h2>
                    <% Cart cart=(Cart) session.getAttribute("cart"); if (cart==null || cart.getItems().isEmpty()) {
                        response.sendRedirect("cart.jsp"); } else { %>
                        <div style="margin-bottom: 20px; text-align: center;">
                            <p>Total Items: <%= cart.getItems().size() %>
                            </p>
                            <p style="font-weight: bold; font-size: 1.2rem;">Total Amount: ₹<%= cart.getTotalPrice() %>
                            </p>
                        </div>

                        <form action="OrderServlet" method="post">
                            <input type="hidden" name="totalAmount" value="<%= cart.getTotalPrice() %>">

                            <div class="form-group">
                                <label for="paymentMode">Payment Mode</label>
                                <select id="paymentMode" name="paymentMode"
                                    style="width: 100%; padding: 10px; border-radius: 5px;">
                                    <option value="COD">Cash on Delivery</option>
                                    <option value="Online">Credit/Debit Card</option>
                                    <option value="UPI">UPI</option>
                                </select>
                            </div>

                            <div class="form-group">
                                <label for="address">Delivery Address (Confirm)</label>
                                <textarea id="address" name="address" rows="3"
                                    style="width: 100%; padding: 10px; border-radius: 5px;" required></textarea>
                            </div>

                            <button type="submit" class="btn" style="width: 100%;">Place Order</button>
                        </form>
                        <% } %>
                </div>
            </div>

            <footer>
                <p>&copy; 2024 Food Delivery App. All rights reserved.</p>
            </footer>
        </body>

        </html>