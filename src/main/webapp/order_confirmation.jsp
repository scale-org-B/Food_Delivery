<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Order Confirmed - Food Delivery</title>
        <link rel="stylesheet" href="style.css">
    </head>

    <body>
        <header>
            <div class="container">
                <nav>
                    <div class="logo">FoodZ</div>
                    <ul class="nav-links">
                        <li><a href="home.jsp">Home</a></li>
                        <% if (session.getAttribute("loggedInUser") !=null) { %>
                            <li><a href="logoutServlet">Logout</a></li>
                            <% } else { %>
                                <li><a href="login.jsp">Login</a></li>
                                <% } %>
                    </ul>
                </nav>
            </div>
        </header>

        <div class="container" style="text-align: center; margin-top: 100px;">
            <h1 style="color: #27ae60;">Order Placed Successfully!</h1>
            <p style="font-size: 1.2rem; margin: 20px 0;">Thank you for your order.</p>
            <p>Your Order ID is: <strong>
                    <%= request.getParameter("orderId") %>
                </strong></p>

            <a href="home.jsp" class="btn" style="margin-top: 30px;">Continue Shopping</a>
        </div>

        <footer>
            <p>&copy; 2024 Food Delivery App. All rights reserved.</p>
        </footer>
    </body>

    </html>