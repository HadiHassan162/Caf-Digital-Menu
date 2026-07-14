-- Cafe Aal Ball Menu Database Schema
-- Run this SQL script to create the database and table

CREATE DATABASE IF NOT EXISTS cafe_menu_db;
USE cafe_menu_db;

-- Create menu_items table
CREATE TABLE IF NOT EXISTS menu_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description TEXT,
    image_url TEXT,
    is_pinned BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_category (category),
    INDEX idx_pinned (is_pinned),
    INDEX idx_created (created_at)
);

-- Insert sample data
INSERT INTO menu_items (name, category, price, description, image_url, is_pinned) VALUES
('Espresso', 'Coffee', 75000, 'Rich and bold espresso shot', 'https://images.unsplash.com/photo-1510707577719-ae7c14805e3a?w=400&h=300&fit=crop', TRUE),
('Cappuccino', 'Coffee', 105000, 'Espresso with steamed milk and foam', 'https://images.unsplash.com/photo-1572442388796-11668a67e53d?w=400&h=300&fit=crop', TRUE),
('Latte', 'Coffee', 120000, 'Smooth espresso with steamed milk', 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=400&h=300&fit=crop', FALSE),
('Americano', 'Coffee', 90000, 'Espresso diluted with hot water', 'https://images.unsplash.com/photo-1521302080334-4bebac2763a6?w=400&h=300&fit=crop', FALSE),
('Mocha', 'Coffee', 135000, 'Espresso with chocolate and steamed milk', 'https://images.unsplash.com/photo-1578314675249-a6910f80cc4e?w=400&h=300&fit=crop', FALSE),
('Green Tea', 'Tea', 60000, 'Refreshing green tea', 'https://images.unsplash.com/photo-1556881286-fc6915169721?w=400&h=300&fit=crop', FALSE),
('Black Tea', 'Tea', 45000, 'Classic black tea', 'https://images.unsplash.com/photo-1594631252845-29fc4cc8cde9?w=400&h=300&fit=crop', FALSE),
('Croissant', 'Pastries', 75000, 'Buttery, flaky French pastry', 'https://images.unsplash.com/photo-1555507036-ab1f4038024a?w=400&h=300&fit=crop', TRUE),
('Muffin', 'Pastries', 60000, 'Fresh baked blueberry muffin', 'https://images.unsplash.com/photo-1607958996333-41aef7caefaa?w=400&h=300&fit=crop', FALSE),
('Chocolate Cake', 'Desserts', 150000, 'Rich chocolate layer cake', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400&h=300&fit=crop', FALSE),
('Cheesecake', 'Desserts', 135000, 'Creamy New York style cheesecake', 'https://images.unsplash.com/photo-1524351199678-941a58a3df50?w=400&h=300&fit=crop', FALSE),
('Orange Juice', 'Beverages', 90000, 'Freshly squeezed orange juice', 'https://images.unsplash.com/photo-1621506289937-a8e4df240d0b?w=400&h=300&fit=crop', FALSE);