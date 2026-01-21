USE master;
GO

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'MYDB')
BEGIN
    CREATE DATABASE MYDB;
END
GO

USE MYDB;
GO

-- =========================
-- TABLE: Cars
-- =========================
CREATE TABLE dbo.cars (
    car_id INT IDENTITY(1,1) PRIMARY KEY,
    brand NVARCHAR(50) NOT NULL,
    model NVARCHAR(50) NOT NULL,
    year INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    is_available BIT NOT NULL DEFAULT 1
);
GO

-- =========================
-- TABLE: Customers
-- =========================
CREATE TABLE dbo.customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) UNIQUE NOT NULL,
    phone NVARCHAR(20),
    created_at DATETIME2 DEFAULT GETDATE()
);
GO

-- =========================
-- TABLE: Sales
-- =========================
CREATE TABLE dbo.sales (
    sale_id INT IDENTITY(1,1) PRIMARY KEY,
    car_id INT NOT NULL,
    customer_id INT NOT NULL,
    sale_date DATETIME2 DEFAULT GETDATE(),
    sale_price DECIMAL(10,2) NOT NULL,

    CONSTRAINT FK_sales_car
        FOREIGN KEY (car_id) REFERENCES dbo.cars(car_id),

    CONSTRAINT FK_sales_customer
        FOREIGN KEY (customer_id) REFERENCES dbo.customers(customer_id)
);
GO

-- =========================
-- TABLE: Payments
-- =========================
CREATE TABLE dbo.payments (
    payment_id INT IDENTITY(1,1) PRIMARY KEY,
    sale_id INT NOT NULL,
    payment_method NVARCHAR(50),
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATETIME2 DEFAULT GETDATE(),

    CONSTRAINT FK_payments_sale
        FOREIGN KEY (sale_id) REFERENCES dbo.sales(sale_id)
);
GO
