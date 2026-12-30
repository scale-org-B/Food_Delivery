<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.tap.model.User" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>FoodZ | Chase The Flavor</title>
            <!-- Parallel Font Loading -->
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
            <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;700&display=swap" rel="stylesheet">
            <link rel="stylesheet" href="style.css">
        </head>

        <body>

            <!-- Navigation -->
            <header class="animate-down">
                <div class="container">
                    <nav>
                        <a href="home.jsp" class="logo">Food<span>Z</span></a>
                        <ul class="nav-links">
                            <li><a href="home.jsp" class="active">Home</a></li>
                            <% if (session.getAttribute("loggedInUser")==null) { %>
                                <li><a href="login.jsp">Login</a></li>
                                <li><a href="register.jsp" class="btn btn-primary">Sign Up</a></li>
                                <% } else { %>
                                    <li><a href="restaurants">Restaurants</a></li>
                                    <li><a href="cart.jsp">Cart</a></li>
                                    <li><a href="profile.jsp">Profile</a></li>
                                    <li><a href="logoutServlet" class="btn btn-secondary">Logout</a></li>
                                    <% } %>
                        </ul>
                    </nav>
                </div>
            </header>

            <!-- Hero Section -->
            <section class="hero">
                <div class="container">
                    <div class="hero-grid">
                        <div class="hero-content animate-up">
                            <h1>Chase The <span>Flavor</span>, Delivered Fresh.</h1>
                            <p>Experience the finest cuisines from top-rated restaurants near you. Fast, fresh, and
                                straight to your doorstep.</p>

                            <!-- Search Mockup -->
                            <div class="search-container delay-1">
                                <input type="text" class="search-input" placeholder="Search for your favorite food...">
                                <button class="search-btn">Search</button>
                            </div>

                            <div class="cta-buttons delay-2" style="margin-top: 40px;">
                                <% if (session.getAttribute("loggedInUser")==null) { %>
                                    <a href="register.jsp" class="btn btn-primary" style="margin-right: 16px;">Get
                                        Started</a>
                                    <a href="login.jsp" class="btn btn-secondary">Login Now</a>
                                    <% } else { %>
                                        <a href="restaurants" class="btn btn-primary">Browse Restaurants</a>
                                        <% } %>
                            </div>
                        </div>
                        <div class="hero-image-container animate-up delay-1">
                            <img src="https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&q=60&w=800"
                                alt="Delicious Food" class="hero-image">
                        </div>
                    </div>
                </div>
            </section>

            <!-- Popular Categories -->
            <section class="section">
                <div class="container">
                    <h2 class="section-title animate-up">Popular Categories</h2>
                    <div class="categories-grid">
                        <!-- Pizza -->
                        <a href="restaurants" class="category-card animate-up delay-1">
                            <div class="category-img-wrapper">
                                <img src="https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&q=60&w=200"
                                    alt="Pizza">
                            </div>
                            <span class="category-name">Pizza</span>
                        </a>
                        <!-- Burger -->
                        <a href="restaurants" class="category-card animate-up delay-2">
                            <div class="category-img-wrapper">
                                <img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&q=60&w=200"
                                    alt="Burger">
                            </div>
                            <span class="category-name">Burger</span>
                        </a>
                        <!-- Biryani -->
                        <a href="restaurants" class="category-card animate-up delay-3">
                            <div class="category-img-wrapper">
                                <img src="https://images.unsplash.com/photo-1589302168068-964664d93dc0?auto=format&fit=crop&q=60&w=200"
                                    alt="Biryani">
                            </div>
                            <span class="category-name">Biryani</span>
                        </a>
                        <!-- Sushi -->
                        <a href="restaurants" class="category-card animate-up delay-1">
                            <div class="category-img-wrapper">
                                <img src="https://images.unsplash.com/photo-1579871494447-9811cf80d66c?auto=format&fit=crop&q=60&w=200"
                                    alt="Sushi">
                            </div>
                            <span class="category-name">Sushi</span>
                        </a>
                        <!-- Desserts -->
                        <a href="restaurants" class="category-card animate-up delay-2">
                            <div class="category-img-wrapper">
                                <img src="https://images.unsplash.com/photo-1563729784474-d77dbb933a9e?auto=format&fit=crop&q=60&w=200"
                                    alt="Desserts">
                            </div>
                            <span class="category-name">Desserts</span>
                        </a>
                        <!-- Drinks -->
                        <a href="restaurants" class="category-card animate-up delay-3">
                            <div class="category-img-wrapper">
                                <img src="https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?auto=format&fit=crop&q=60&w=200"
                                    alt="Drinks">
                            </div>
                            <span class="category-name">Drinks</span>
                        </a>
                    </div>
                </div>
            </section>

            <!-- Features Section -->
            <section class="section" style="background: var(--surface);">
                <div class="container">
                    <div style="text-align: center; max-width: 600px; margin: 0 auto 60px;">
                        <h2 style="font-size: 36px; margin-bottom: 16px;">Why Choose FoodZ?</h2>
                        <p style="color: var(--text-light); font-size: 18px;">We bridge the gap between you and your
                            cravings with speed and care.</p>
                    </div>
                    <div class="features-grid">
                        <div class="feature-card animate-up">
                            <div class="feature-icon-box">🚚</div>
                            <h3>Super Fast Delivery</h3>
                            <p>Hot and fresh food delivered to your doorstep in under 30 minutes.</p>
                        </div>
                        <div class="feature-card animate-up delay-1">
                            <div class="feature-icon-box">🏢</div>
                            <h3>Best Restaurants</h3>
                            <p>Hand-picked top-rated restaurants to ensure the best quality meals.</p>
                        </div>
                        <div class="feature-card animate-up delay-2">
                            <div class="feature-icon-box">📍</div>
                            <h3>Live Tracking</h3>
                            <p>Know exactly where your order is with our real-time tracking system.</p>
                        </div>
                    </div>
                </div>
            </section>

            <!-- CTA Banner -->
            <section class="section">
                <div class="container">
                    <div class="cta-banner animate-up">
                        <div class="cta-content">
                            <h2>Experience FoodDel on the go</h2>
                            <p>Download our mobile app for exclusive deals, faster ordering, and more.</p>
                            <div class="app-buttons">
                                <a href="#" class="app-btn">
                                    <div style="font-size: 24px;">🍎</div>
                                    <div style="text-align: left;">
                                        <div style="font-size: 10px; font-weight: 400;">Download on the</div>
                                        <div style="font-size: 16px;">App Store</div>
                                    </div>
                                </a>
                                <a href="#" class="app-btn">
                                    <div style="font-size: 24px;">🤖</div>
                                    <div style="text-align: left;">
                                        <div style="font-size: 10px; font-weight: 400;">GET IT ON</div>
                                        <div style="font-size: 16px;">Google Play</div>
                                    </div>
                                </a>
                            </div>
                        </div>
                        <div style="position: relative; height: 300px;">
                            <img src="https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?auto=format&fit=crop&q=60&w=400"
                                alt="Mobile App"
                                style="width: 100%; height: 100%; object-fit: cover; border-radius: var(--radius); transform: rotate(-5deg); box-shadow: var(--shadow-lg);">
                        </div>
                    </div>
                </div>
            </section>

            <!-- Footer -->
            <footer>
                <div class="container">
                    <div class="footer-content">
                        <div>
                            <div class="footer-logo">Food<span>Z</span></div>
                            <p class="footer-text">Delivering happiness, one meal at a time. The best food from
                                top-rated restaurants, delivered fresh to your door.</p>
                        </div>
                        <div>
                            <h4 style="margin-bottom: 24px;">Company</h4>
                            <ul style="list-style: none; color: #93959F; font-size: 14px;">
                                <li style="margin-bottom: 12px;">About Us</li>
                                <li style="margin-bottom: 12px;">Contact</li>
                                <li>Careers</li>
                            </ul>
                        </div>
                        <div>
                            <h4 style="margin-bottom: 24px;">Legal</h4>
                            <ul style="list-style: none; color: #93959F; font-size: 14px;">
                                <li style="margin-bottom: 12px;">Terms & Conditions</li>
                                <li style="margin-bottom: 12px;">Privacy Policy</li>
                                <li>Cookie Policy</li>
                            </ul>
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