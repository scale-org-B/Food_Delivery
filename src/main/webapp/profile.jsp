<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.tap.model.User" %>
        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <title>My Profile - FoodZ</title>
            <link rel="stylesheet" href="style.css">
            
            <style type="text/css">/* ===== ROOT COLORS ===== */
:root {
    --primary-color: black;
    --secondary-color: #333;
    --light-gray: #f5f5f5;
    --white: #ffffff;
}

/* ===== RESET ===== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, Helvetica, sans-serif;
}

/* ===== BODY ===== */
body {
    background: var(--light-gray);
}

/* ===== NAVBAR ===== */
header {
    background: var(--white);
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    padding: 15px 0;
}

.container {
    width: 90%;
    margin: auto;
}

nav {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 24px;
    font-weight: bold;
}

.logo span {
    color: var(--primary-color);
}

.nav-links {
    list-style: none;
    display: flex;
    gap: 15px;
    align-items: center;
}

.nav-links a {
    text-decoration: none;
    color: var(--secondary-color);
    font-weight: 600;
}

.nav-links a.active {
    color: var(--primary-color);
}

/* ===== BUTTON ===== */
.btn {
    padding: 8px 14px;
    background: var(--primary-color);
    color: white !important;
    border-radius: 5px;
}

/* ===== PROFILE CARD ===== */
.form-container {
    background: var(--white);
    margin: 40px auto;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

.form-container h2 {
    text-align: center;
    margin-bottom: 20px;
    color: var(--secondary-color);
}

/* ===== FORM GROUP ===== */
.form-group {
    margin-bottom: 15px;
}

.form-group label {
    font-weight: bold;
    display: block;
    margin-bottom: 5px;
}

.form-group input,
.form-group textarea {
    width: 100%;
    padding: 10px;
    border-radius: 5px;
    border: 1px solid #ccc;
    background: #fafafa;
}

/* ===== FOOTER ===== */
footer {
    text-align: center;
    margin: 30px 0;
    color: gray;
}
            </style>
        </head>

        <body>
            <header>
                <div class="container">
                    <nav>
                        <div class="logo">Food<span>Z</span></div>
                        <ul class="nav-links">
                            <li><a href="home.jsp">Home</a></li>
                            <li><a href="cart.jsp">Cart</a></li>
                            <% User user=(User) session.getAttribute("loggedInUser"); if (user !=null) { %>
                                <li><a href="profile.jsp" class="active">Profile</a></li>
                                <li><a href="logoutServlet" class="btn"
                                        style="background: var(--secondary-color);">Logout</a></li>
                                <% } else { %>
                                    <li><a href="login.jsp" class="btn btn-secondary">Login</a></li>
                                    <li><a href="register.jsp" class="btn">Register</a></li>
                                    <% } %>
                        </ul>
                    </nav>
                </div>
            </header>

            <div class="container">
                <div class="form-container" style="max-width: 600px;">
                    <h2>My Profile</h2>
                    <% if (user !=null) { %>
                        <div style="margin-top: 20px;">
                            <div class="form-group">
                                <label>Username:</label>
                                <input type="text" value="<%= user.getUsername() %>" readonly>
                            </div>
                            <div class="form-group">
                                <label>Email:</label>
                                <input type="text" value="<%= user.getEmail() %>" readonly>
                            </div>
                            <div class="form-group">
                                <label>Phone:</label>
                                <input type="text" value="<%= user.getPhoneNumber() %>" readonly>
                            </div>
                            <div class="form-group">
                                <label>Address:</label>
                                <textarea readonly><%= user.getAddress() %></textarea>
                            </div>
                        </div>
                        <% } else { %>
                            <p>You are not logged in. <a href="login.jsp" style="color: var(--primary-color);">Login
                                    here</a></p>
                            <% } %>
                </div>
            </div>

            <footer>
                <p>&copy; 2024 Food Delivery App. All rights reserved.</p>
            </footer>
        </body>

        </html>