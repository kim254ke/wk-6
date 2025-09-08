-- Select the database
USE salesDB;

-- Question 1 
-- Get employee details with their office info
-- INNER JOIN only shows employees that match with an office

SELECT e.firstName, e.lastName, e.email, e.officeCode
FROM employees e
INNER JOIN offices o
    ON e.officeCode = o.officeCode;

-- Question 2 
-- Get product details with product line info
-- LEFT JOIN shows ALL products, even if no productLine exists

SELECT p.productName, p.productVendor, p.productLine
FROM products p
LEFT JOIN productlines pl
    ON p.productLine = pl.productLine;

-- Question 3 
-- Get first 10 orders with customer info
-- LIMIT 10 so I only see the first 10 orders

SELECT o.orderDate, o.shippedDate, o.status, o.customerNumber
FROM customers c
RIGHT JOIN orders o
    ON c.customerNumber = o.customerNumber
LIMIT 10;
