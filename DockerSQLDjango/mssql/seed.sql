USE MYDB;
GO

-- =========================
-- INSERT CARS
-- =========================
INSERT INTO dbo.cars (brand, model, year, price, is_available) VALUES
('Toyota', 'Corolla', 2022, 22000, 1),
('Honda', 'Civic', 2021, 21000, 1),
('Ford', 'Mustang', 2020, 35000, 0),
('BMW', 'X5', 2023, 60000, 1),
('Audi', 'A4', 2022, 42000, 1),
('Tesla', 'Model 3', 2023, 48000, 0),
('Hyundai', 'Elantra', 2021, 19000, 1),
('Kia', 'Sportage', 2022, 27000, 1),
('Mercedes', 'C-Class', 2023, 52000, 1),
('Nissan', 'Altima', 2020, 20000, 1);
GO

-- =========================
-- INSERT CUSTOMERS
-- =========================
INSERT INTO dbo.customers (full_name, email, phone) VALUES
('John Carter', 'john.carter@email.com', '555-1010'),
('Emily Watson', 'emily.watson@email.com', '555-1020'),
('Michael Brown', 'michael.brown@email.com', '555-1030'),
('Sarah Johnson', 'sarah.johnson@email.com', '555-1040'),
('David Miller', 'david.miller@email.com', '555-1050'),
('Olivia Smith', 'olivia.smith@email.com', '555-1060'),
('Daniel Wilson', 'daniel.wilson@email.com', '555-1070'),
('Sophia Taylor', 'sophia.taylor@email.com', '555-1080'),
('James Anderson', 'james.anderson@email.com', '555-1090'),
('Emma Thomas', 'emma.thomas@email.com', '555-1100');
GO

-- =========================
-- INSERT SALES
-- =========================
INSERT INTO dbo.sales (car_id, customer_id, sale_price) VALUES
(3, 1, 34000),
(6, 2, 47000),
(1, 3, 21500),
(2, 4, 20500),
(5, 5, 41000),
(4, 6, 59000),
(8, 7, 26500),
(9, 8, 51000),
(7, 9, 18500),
(10, 10, 19500);
GO

-- =========================
-- INSERT PAYMENTS
-- =========================
INSERT INTO dbo.payments (sale_id, payment_method, amount) VALUES
(1, 'Bank Transfer', 34000),
(2, 'Credit Card', 47000),
(3, 'Cash', 21500),
(4, 'Credit Card', 20500),
(5, 'Bank Transfer', 41000),
(6, 'Loan', 59000),
(7, 'Cash', 26500),
(8, 'Credit Card', 51000),
(9, 'Cash', 18500),
(10, 'Bank Transfer', 19500);
GO
