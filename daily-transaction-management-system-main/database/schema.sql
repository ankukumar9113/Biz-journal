-- BizJournal Database Schema

CREATE DATABASE IF NOT EXISTS bizjournal;
USE bizjournal;

-- 1. Users Table (Authentication)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(50) NOT NULL,
    role VARCHAR(20) DEFAULT 'USER'
);

-- 2. Transactions Table (Sales & Expenses)
CREATE TABLE IF NOT EXISTS transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type ENUM('SALE', 'EXPENSE') NOT NULL,
    item_name VARCHAR(100),
    quantity INT DEFAULT 0,
    amount DECIMAL(10,2) NOT NULL,
    transaction_date DATE NOT NULL,
    description VARCHAR(255)
);

-- 3. Credit Sales Table
CREATE TABLE IF NOT EXISTS credit_sales (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    item_details VARCHAR(255),
    amount_due DECIMAL(10,2) NOT NULL,
    due_date DATE,
    status ENUM('PENDING', 'PAID') DEFAULT 'PENDING'
);

-- 4. Seed Data
-- Default Admin: admin / admin123
INSERT INTO users (username, password, role) VALUES ('admin', 'admin123', 'ADMIN') 
ON DUPLICATE KEY UPDATE id=id;

-- Sample Transaction
INSERT INTO transactions (type, item_name, quantity, amount, transaction_date, description) 
VALUES ('SALE', 'Initial Test Sale', 1, 100.00, CURDATE(), 'System check');
