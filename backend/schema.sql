-- Create Database
CREATE DATABASE IF NOT EXISTS stockmaster;
USE stockmaster;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('manager', 'staff') DEFAULT 'staff',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Categories Table
CREATE TABLE IF NOT EXISTS categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Products Table
CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    category_id INT,
    unit VARCHAR(20) DEFAULT 'pcs',
    min_stock_level INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- Locations Table (Warehouses/Storage)
CREATE TABLE IF NOT EXISTS locations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(20) UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Stock Levels Table
CREATE TABLE IF NOT EXISTS stock_levels (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    location_id INT NOT NULL,
    quantity INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (location_id) REFERENCES locations(id) ON DELETE CASCADE,
    UNIQUE KEY (product_id, location_id)
);

-- Movements Table (Stock Ledger)
CREATE TABLE IF NOT EXISTS movements (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    type ENUM('IN', 'OUT', 'TRANSFER', 'ADJUSTMENT') NOT NULL,
    from_location_id INT,
    to_location_id INT,
    quantity INT NOT NULL,
    user_id INT NOT NULL,
    reference_doc VARCHAR(100),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (from_location_id) REFERENCES locations(id) ON DELETE SET NULL,
    FOREIGN KEY (to_location_id) REFERENCES locations(id) ON DELETE SET NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Create Indexes for Performance
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_stock_product ON stock_levels(product_id);
CREATE INDEX idx_stock_location ON stock_levels(location_id);
CREATE INDEX idx_movements_product ON movements(product_id);
CREATE INDEX idx_movements_created ON movements(created_at);
CREATE INDEX idx_movements_user ON movements(user_id);

-- Insert Sample Data
INSERT INTO users (name, email, password_hash, role) VALUES
('Manager User', 'manager@test.com', '$2a$10$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5YmMxSUmmwaFm', 'manager'),
('Staff User', 'staff@test.com', '$2a$10$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5YmMxSUmmwaFm', 'staff');

INSERT INTO categories (name, description) VALUES
('Electronics', 'Electronic components and devices'),
('Raw Materials', 'Raw materials for manufacturing'),
('Finished Goods', 'Ready to ship products'),
('Packaging', 'Packaging materials');

INSERT INTO products (sku, name, category_id, unit, min_stock_level) VALUES
('PROD001', 'Laptop', 1, 'pcs', 5),
('PROD002', 'Mouse', 1, 'pcs', 50),
('PROD003', 'Steel Sheet', 2, 'kg', 100),
('PROD004', 'Packaging Box', 4, 'box', 200);

INSERT INTO locations (name, code, description) VALUES
('Main Warehouse', 'MW', 'Primary storage warehouse'),
('Branch Office', 'BO', 'Secondary office storage'),
('Retail Store', 'RS', 'Front retail display');

INSERT INTO stock_levels (product_id, location_id, quantity) VALUES
(1, 1, 50),
(2, 1, 200),
(3, 1, 500),
(4, 1, 1000),
(1, 2, 10),
(2, 2, 50);
