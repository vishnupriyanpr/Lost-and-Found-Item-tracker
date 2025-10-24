-- Lost and Found Item Tracker Database Schema
-- MySQL Database Setup Script

-- Drop database if exists (for fresh setup)
DROP DATABASE IF EXISTS lostfound_db;

-- Create database
CREATE DATABASE lostfound_db;

-- Use the database
USE lostfound_db;

-- Users Table
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    role ENUM('STUDENT', 'ADMIN') DEFAULT 'STUDENT',
    is_active BOOLEAN DEFAULT TRUE,
    failed_login_attempts INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_username (username),
    INDEX idx_email (email)
) ENGINE=InnoDB;

-- Items Table
CREATE TABLE items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    tracking_number VARCHAR(20) UNIQUE NOT NULL,
    user_id INT NOT NULL,
    item_name VARCHAR(100) NOT NULL,
    description TEXT,
    category ENUM('ELECTRONICS', 'BOOKS', 'PERSONAL', 'DOCUMENTS', 'ACCESSORIES', 'OTHER') NOT NULL,
    location VARCHAR(100) NOT NULL,
    date_lost DATE,
    date_found DATE,
    status ENUM('LOST', 'FOUND', 'CLAIMED', 'RETURNED') DEFAULT 'LOST',
    found_by INT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (found_by) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_item_name (item_name),
    INDEX idx_category (category),
    INDEX idx_location (location),
    INDEX idx_status (status),
    INDEX idx_tracking_number (tracking_number)
) ENGINE=InnoDB;

-- Status Updates Table (for tracking history)
CREATE TABLE status_updates (
    update_id INT PRIMARY KEY AUTO_INCREMENT,
    item_id INT NOT NULL,
    previous_status ENUM('LOST', 'FOUND', 'CLAIMED', 'RETURNED'),
    new_status ENUM('LOST', 'FOUND', 'CLAIMED', 'RETURNED') NOT NULL,
    updated_by INT NOT NULL,
    comments TEXT,
    update_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (item_id) REFERENCES items(item_id) ON DELETE CASCADE,
    FOREIGN KEY (updated_by) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_item_id (item_id),
    INDEX idx_update_date (update_date)
) ENGINE=InnoDB;

-- Insert default admin user
-- Password: admin123 (hashed with BCrypt)
INSERT INTO users (username, hashed_password, email, role) 
VALUES ('admin', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzQdoaTZoK', 'admin@college.edu', 'ADMIN');

-- Insert sample student user
-- Password: student123 (hashed with BCrypt)
INSERT INTO users (username, hashed_password, email, role) 
VALUES ('john_doe', '$2a$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'john@college.edu', 'STUDENT');

-- Insert sample lost item
INSERT INTO items (tracking_number, user_id, item_name, description, category, location, date_lost, date_found, status, found_by, is_active) VALUES ('LF-20251024-0001', 2, 'Blue Backpack', 'Blue Jansport backpack with laptop inside', 'PERSONAL', 'Library 2nd Floor', '2025-10-23', 'LOST');
('LF-20251020-0001', 1, 'Red Backpack', 'Nike red backpack with laptop compartment', 'PERSONAL', 'Library 2nd Floor', '2025-10-20', NULL, 'LOST', NULL, TRUE),
('LF-20251021-0002', 1, 'iPhone 14 Pro', 'Space gray iPhone with cracked screen protector', 'ELECTRONICS', 'Cafeteria', '2025-10-21', NULL, 'LOST', NULL, TRUE),
('LF-20251022-0003', 1, 'Data Structures Textbook', 'Cormen algorithm book with yellow highlights', 'BOOKS', 'CS Department', '2025-10-22', NULL, 'LOST', NULL, TRUE),
('LF-20251023-0004', 1, 'Black Wallet', 'Leather wallet with student ID card', 'PERSONAL', 'Basketball Court', '2025-10-23', NULL, 'LOST', NULL, TRUE),
('LF-20251024-0005', 1, 'Wireless Earbuds', 'Apple AirPods Pro with charging case', 'ELECTRONICS', 'Lecture Hall B', '2025-10-24', NULL, 'LOST', NULL, TRUE);
-- Insert sample found item
INSERT INTO items (tracking_number, user_id, item_name, description, category, location, date_found, status, found_by) 
VALUES ('LF-20251024-0002', 2, 'iPhone 13', 'Black iPhone 13 with cracked screen', 'ELECTRONICS', 'Cafeteria', '2025-10-24', 'FOUND', 2);
('LF-20251018-0006', 2, 'Blue Water Bottle', 'Insulated steel bottle with dents', 'ACCESSORIES', 'Gym Locker Room', NULL, '2025-10-18', 'FOUND', 2, TRUE),
('LF-20251019-0007', 2, 'Calculator', 'Scientific calculator Casio FX-991', 'ELECTRONICS', 'Math Building', NULL, '2025-10-19', 'FOUND', 2, TRUE),
('LF-20251020-0008', 2, 'Notebook', 'Brown spiral notebook with chemistry notes', 'BOOKS', 'Chemistry Lab', NULL, '2025-10-20', 'FOUND', 2, TRUE),
('LF-20251021-0009', 2, 'Sunglasses', 'Ray-Ban style black sunglasses', 'ACCESSORIES', 'Parking Lot A', NULL, '2025-10-21', 'FOUND', 2, TRUE),
('LF-20251022-0010', 2, 'USB Flash Drive', '32GB SanDisk USB with projects folder', 'ELECTRONICS', 'Computer Lab', NULL, '2025-10-22', 'FOUND', 2, TRUE);
-- Display success message
SELECT 'Database schema created successfully!' AS Status;
