
-- ==========================================
-- WEEK 6 ASSIGNMENT: SQL JOINS AND RELATIONSHIPS
-- Database: classicmodels
-- Student: Phillip
-- ==========================================

-- Select the database
USE classicmodels;


-- ==========================================
-- QUESTION 1: INNER JOIN
-- Join employees and offices
-- Display employee details and office code
-- ==========================================

SELECT
    employees.firstName,
    employees.lastName,
    employees.email,
    employees.officeCode
FROM employees
INNER JOIN offices
    ON employees.officeCode = offices.officeCode;


-- ==========================================
-- QUESTION 2: LEFT JOIN
-- Join products and productlines
-- Display product details
-- ==========================================

SELECT
    products.productName,
    products.productVendor,
    products.productLine
FROM products
LEFT JOIN productlines
    ON products.productLine = productlines.productLine;


-- ==========================================
-- QUESTION 3: RIGHT JOIN
-- Join customers and orders
-- Display the first 10 orders
-- ==========================================

SELECT
    orders.orderDate,
    orders.shippedDate,
    orders.status,
    orders.customerNumber
FROM customers
RIGHT JOIN orders
    ON customers.customerNumber = orders.customerNumber
ORDER BY orders.orderNumber
LIMIT 10;


-- ==========================================
-- END OF WEEK 6 ASSIGNMENT
-- ==========================================
