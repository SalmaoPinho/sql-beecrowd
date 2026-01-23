-- Beecrowd SQL Exercises - Initialization Script
-- Database: beecrowd

-- Create customers table
CREATE TABLE customers (
    id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    street VARCHAR(255),
    city VARCHAR(100),
    state CHAR(2),
    credit_limit NUMERIC(10, 2)
);

-- Insert sample data
INSERT INTO customers (id, name, street, city, state, credit_limit) VALUES
(1, 'Pedro Augusto da Rocha', 'Rua Pedro Carlos Hoffman', 'Porto Alegre', 'RS', 700.00),
(2, 'Antonio Carlos Mamel', 'Av. Pinheiros', 'Belo Horizonte', 'MG', 3500.50),
(3, 'Luiza Augusta Mhor', 'Rua Salto Grande', 'Niteroi', 'RJ', 4000.00),
(4, 'Jane Ester', 'Av 7 de setembro', 'Erechim', 'RS', 800.00),
(5, 'Marcos Antônio dos Santos', 'Av Farrapos', 'Porto Alegre', 'RS', 4250.25);

-- Create products table
CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    amount INTEGER,
    price NUMERIC(10, 2)
);

-- Insert products data
INSERT INTO products (id, name, amount, price) VALUES
(1, 'Two-doors wardrobe', 100, 800.00),
(2, 'Dining table', 1000, 560.00),
(3, 'Towel holder', 10000, 25.50),
(4, 'Computer desk', 350, 320.50),
(5, 'Chair', 3000, 210.64),
(6, 'Single bed', 750, 460.00);

-- Verify data
SELECT * FROM customers;
SELECT * FROM products;
