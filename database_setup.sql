CREATE DATABASE IF NOT EXISTS food_del;
USE food_del;

-- Drop tables if they exist to refresh data
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS cart;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS menu;
DROP TABLE IF EXISTS restaurant;
DROP TABLE IF EXISTS user;
SET FOREIGN_KEY_CHECKS = 1;

-- User Table
CREATE TABLE user (
    userId INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    address VARCHAR(255),
    phoneNumber VARCHAR(20),
    role VARCHAR(20),
    createdDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    lastLoginDate TIMESTAMP
);

-- Restaurant Table
CREATE TABLE restaurant (
    restaurantId INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    cuisineType VARCHAR(100),
    deliveryTime INT,
    address VARCHAR(255),
    rating DECIMAL(2,1),
    isActive BOOLEAN DEFAULT TRUE,
    imagePath VARCHAR(255)
);

-- Menu Table
CREATE TABLE menu (
    menuId INT AUTO_INCREMENT PRIMARY KEY,
    restaurantId INT,
    itemName VARCHAR(100),
    description TEXT,
    price DECIMAL(10,2),
    isAvailable BOOLEAN DEFAULT TRUE,
    imagePath VARCHAR(255),
    FOREIGN KEY (restaurantId) REFERENCES restaurant(restaurantId)
);

-- Orders Table
CREATE TABLE orders (
    orderId INT AUTO_INCREMENT PRIMARY KEY,
    userId INT,
    restaurantId INT,
    totalAmount DECIMAL(10,2),
    status VARCHAR(50),
    paymentMode VARCHAR(50),
    orderDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userId) REFERENCES user(userId),
    FOREIGN KEY (restaurantId) REFERENCES restaurant(restaurantId)
);

-- Order Items Table
CREATE TABLE order_items (
    orderItemId INT AUTO_INCREMENT PRIMARY KEY,
    orderId INT,
    menuId INT,
    quantity INT,
    totalAmount DECIMAL(10,2),
    FOREIGN KEY (orderId) REFERENCES orders(orderId),
    FOREIGN KEY (menuId) REFERENCES menu(menuId)
);

-- Insert Sample Restaurants
INSERT INTO restaurant (name, cuisineType, deliveryTime, address, rating, isActive, imagePath) VALUES
('Spice Villa', 'Indian', 30, '123 MG Road', 4.5, true, 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=500&auto=format&fit=crop&q=60'),
('Pizza Hut', 'Italian', 45, '456 Brigade Rd', 4.2, true, 'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?w=500&auto=format&fit=crop&q=60'),
('Burger King', 'American', 25, '789 Church St', 4.0, true, 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=500&auto=format&fit=crop&q=60'),
('Wok & Roll', 'Chinese', 35, '88 Residency Rd', 4.3, true, 'https://images.unsplash.com/photo-1541696490865-92260f3d1017?w=500&auto=format&fit=crop&q=60');


-- Insert Sample Menu Items
-- Spice Villa (Indian)
INSERT INTO menu (restaurantId, itemName, description, price, isAvailable, imagePath) VALUES
(1, 'Butter Chicken', 'Tender chicken in rich tomato sauce', 350.00, true, 'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?w=500&auto=format&fit=crop&q=60'),
(1, 'Garlic Naan', 'Oven-baked flatbread with garlic', 60.00, true, 'https://images.unsplash.com/photo-1626074353765-517a681e40be?w=500&auto=format&fit=crop&q=60'),
(1, 'Paneer Tikka', 'Spiced grilled cottage cheese', 280.00, true, 'https://images.unsplash.com/photo-1599307767316-77f69feed65e?w=500&auto=format&fit=crop&q=60'),
(1, 'Chicken Biryani', 'Aromatic rice with spiced chicken', 250.00, true, 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=500&auto=format&fit=crop&q=60');

-- Pizza Hut (Italian)
INSERT INTO menu (restaurantId, itemName, description, price, isAvailable, imagePath) VALUES
(2, 'Pepperoni Pizza', 'Classic cheese and pepperoni', 550.00, true, 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=500&auto=format&fit=crop&q=60'),
(2, 'Margherita', 'Fresh cheese, basil, and tomato sauce', 399.00, true, 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=500&auto=format&fit=crop&q=60'),
(2, 'Pasta Alfredo', 'Creamy white sauce pasta', 299.00, true, 'https://images.unsplash.com/photo-1645112411341-6c4fd023714a?w=500&auto=format&fit=crop&q=60');


-- Burger King (American)
INSERT INTO menu (restaurantId, itemName, description, price, isAvailable, imagePath) VALUES
(3, 'Whopper', 'Flame-grilled beef burger', 199.00, true, 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500&auto=format&fit=crop&q=60'),
(3, 'Cheeseburger Deluxe', 'Double cheese and patty', 249.00, true, 'https://images.unsplash.com/photo-1550547660-d9450f859349?w=500&auto=format&fit=crop&q=60'),
(3, 'French Fries', 'Crispy golden fries', 120.00, true, 'https://images.unsplash.com/photo-1573080496987-a20c38217dfd?w=500&auto=format&fit=crop&q=60');

-- Wok & Roll (Chinese)
INSERT INTO menu (restaurantId, itemName, description, price, isAvailable, imagePath) VALUES
(4, 'Kung Pao Chicken', 'Spicy stir-fry with peanuts', 320.00, true, 'https://images.unsplash.com/photo-1525755662778-989d0524087e?w=500&auto=format&fit=crop&q=60'),
(4, 'Veg Noodles', 'Stir-fried noodles with veggies', 180.00, true, 'https://images.unsplash.com/photo-1645696317822-29eeebb4c1d6?w=500&auto=format&fit=crop&q=60'),
(4, 'Spring Rolls', 'Crispy veg rolls', 150.00, true, 'https://images.unsplash.com/photo-1544681280-d2dc0444bedd?w=500&auto=format&fit=crop&q=60');
