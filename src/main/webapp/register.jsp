<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.tap.model.User" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Create Account | FoodZ</title>
            <!-- Parallel Font Loading -->
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;700&display=swap" rel="stylesheet">
            <link rel="stylesheet" href="style.css?v=2">
            <style>
                /* Critical Auth CSS Injected for Failsafe Loading */
                body,
                html {
                    margin: 0;
                    padding: 0;
                    font-family: 'Outfit', sans-serif;
                }

                .auth-container-split {
                    display: flex;
                    min-height: 100vh;
                    background: #fff;
                    overflow: hidden;
                }

                .auth-image-side {
                    width: 50%;
                    background: url('https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&q=80&w=1920') no-repeat center center/cover;
                    position: relative;
                    display: flex;
                    align-items: flex-end;
                    padding: 60px;
                    color: white;
                }

                .auth-image-side::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background: linear-gradient(to bottom, rgba(0, 0, 0, 0.2) 0%, rgba(0, 0, 0, 0.8) 100%);
                }

                .auth-image-content {
                    position: relative;
                    z-index: 1;
                    max-width: 450px;
                }

                .auth-image-content h2 {
                    color: white;
                    font-size: 48px;
                    line-height: 1.1;
                    margin-bottom: 16px;
                    font-weight: 700;
                }

                .auth-image-content p {
                    font-size: 18px;
                    opacity: 0.9;
                    line-height: 1.6;
                    color: rgba(255, 255, 255, 0.9);
                }

                .auth-form-side {
                    width: 50%;
                    display: flex;
                    flex-direction: column;
                    justify-content: center;
                    padding: 40px 10%;
                    overflow-y: auto;
                }

                .auth-header {
                    margin-bottom: 40px;
                }

                .auth-logo {
                    font-size: 28px;
                    font-weight: 800;
                    color: #fc8019;
                    text-decoration: none;
                    display: inline-block;
                    margin-bottom: 40px;
                }

                .auth-logo span {
                    color: #282c3f;
                }

                .auth-title {
                    font-size: 32px;
                    font-weight: 700;
                    color: #282c3f;
                    margin-bottom: 8px;
                }

                .auth-subtitle {
                    color: #686b78;
                    font-size: 16px;
                    margin: 0;
                }

                .auth-input-group {
                    margin-bottom: 24px;
                }

                .auth-input-group label {
                    display: block;
                    margin-bottom: 8px;
                    font-weight: 600;
                    font-size: 14px;
                    color: #3d4152;
                }

                .auth-input {
                    width: 100%;
                    padding: 16px;
                    border: 1px solid #e9e9eb;
                    border-radius: 12px;
                    font-size: 16px;
                    transition: all 0.3s ease;
                    background: #fdfdfd;
                    box-sizing: border-box;
                }

                .auth-input:focus {
                    outline: none;
                    border-color: #fc8019;
                    background: #fff;
                    box-shadow: 0 4px 12px rgba(252, 128, 25, 0.15);
                }

                .auth-btn {
                    width: 100%;
                    padding: 16px;
                    background: #fc8019;
                    color: white;
                    font-weight: 700;
                    border: none;
                    border-radius: 12px;
                    font-size: 16px;
                    cursor: pointer;
                    transition: all 0.3s ease;
                    margin-top: 8px;
                }

                .auth-btn:hover {
                    background: #e37317;
                    transform: translateY(-2px);
                    box-shadow: 0 8px 20px rgba(252, 128, 25, 0.25);
                }

                .auth-footer {
                    text-align: center;
                    margin-top: 32px;
                    font-size: 14px;
                    color: #686b78;
                }

                .auth-footer a {
                    color: #fc8019;
                    text-decoration: none;
                    font-weight: 600;
                }

                @media (max-width: 968px) {
                    .auth-image-side {
                        display: none;
                    }

                    .auth-form-side {
                        width: 100%;
                        padding: 40px 24px;
                    }
                }
            </style>
        </head>

        <body>

            <div class="auth-container-split">
                <!-- Left Side: Image -->
                <div class="auth-image-side">
                    <div class="auth-image-content">
                        <h2>Join the Food Revolution.</h2>
                        <p>Create an account to explore thousands of dining options and exclusive deals.</p>
                    </div>
                </div>

                <!-- Right Side: Form -->
                <div class="auth-form-side">
                    <div class="auth-header">
                        <a href="home.jsp" class="auth-logo">Food<span>Z</span></a>
                        <h1 class="auth-title">Create Account</h1>
                        <p class="auth-subtitle">Sign up to start your food journey</p>
                    </div>

                    <% String error=request.getParameter("error"); if (error !=null) { %>
                        <div
                            style="background: #FFF5F5; color: #E53E3E; padding: 12px; border-radius: 8px; margin-bottom: 24px; font-size: 14px; text-align: center; border: 1px solid #FED7D7;">
                            <%= error %>
                        </div>
                        <% } %>

                            <form action="registerServlet" method="post">
                                <div class="auth-input-group">
                                    <label for="username">Full Name</label>
                                    <input type="text" id="username" name="username" class="auth-input"
                                        placeholder="John Doe" required>
                                </div>

                                <div class="auth-input-group">
                                    <label for="email">Email Address</label>
                                    <input type="email" id="email" name="email" class="auth-input"
                                        placeholder="name@example.com" required>
                                </div>

                                <div class="auth-input-group">
                                    <label for="phoneNumber">Phone Number</label>
                                    <input type="tel" id="phoneNumber" name="phoneNumber" class="auth-input"
                                        placeholder="1234567890" required>
                                </div>

                                <div class="auth-input-group">
                                    <label for="address">Delivery Address</label>
                                    <input type="text" id="address" name="address" class="auth-input"
                                        placeholder="Flat, Street, Area" required>
                                </div>

                                <div class="auth-input-group">
                                    <label for="password">Password</label>
                                    <input type="password" id="password" name="password" class="auth-input"
                                        placeholder="Minimum 8 characters" required>
                                </div>

                                <button type="submit" class="auth-btn">Create Account</button>
                            </form>

                            <div class="auth-footer">
                                Already have an account? <a href="login.jsp">Sign in</a>
                            </div>

                            <div style="text-align: center; margin-top: 16px;">
                                <a href="home.jsp"
                                    style="color: var(--text-light); text-decoration: none; font-size: 14px;">&larr;
                                    Back to Home</a>
                            </div>
                </div>
            </div>

        </body>

        </html>