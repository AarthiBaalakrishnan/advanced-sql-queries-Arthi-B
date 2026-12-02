DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS orders;

CREATE TABLE customers (
                           id INT PRIMARY KEY AUTO_INCREMENT,
                           first_name VARCHAR(50),
                           last_name VARCHAR(50)
);

CREATE TABLE orders (
                        id INT PRIMARY KEY,
                        customer_id INT NULL,
                        order_date DATE,
                        total_amount DECIMAL(10, 2),
                        FOREIGN KEY (customer_id) REFERENCES customers(id)
);

INSERT INTO customers (id, first_name, last_name) VALUES
                                                      (1, 'John', 'Doe'),
                                                      (2, 'Jane', 'Smith'),
                                                      (3, 'Alice', 'Smith'),
                                                      (4, 'Bob', 'Brown');

INSERT INTO orders (id, customer_id, order_date, total_amount) VALUES
                                                                   (1, 1, '2023-01-01', 100.00),
                                                                   (2, 1, '2023-02-01', 150.00),
                                                                   (3, 2, '2023-01-01', 200.00),
                                                                   (4, 3, '2023-04-01', 250.00),
                                                                   (5, 3, '2023-04-01', 300.00),
                                                                   (6, NULL, '2023-04-01', 100.00);

CREATE DATABASE online_store;

USE online_store;

select * from customers;
select * from orders;

-- Task 1: INNER JOIN

SELECT
    customers.id,
    customers.first_name,
    customers.last_name,
    orders.id AS order_id,
    orders.order_date,
    orders.total_amount
FROM customers
         INNER JOIN orders
                    ON customers.id = orders.customer_id;

-- Task 2: LEFT JOIN

SELECT
    customers.id,
    customers.first_name,
    customers.last_name,
    orders.id AS order_id,
    orders.total_amount
FROM customers
         LEFT JOIN orders
                   ON customers.id = orders.customer_id;

-- Task 3: GROUP BY with COUNT

SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM orders
WHERE customer_id IS NOT NULL
GROUP BY customer_id;

-- Task 4: GROUP BY with SUM

SELECT
    customer_id,
    SUM(total_amount) AS total_spent
FROM orders
WHERE customer_id IS NOT NULL
GROUP BY customer_id;

-- Task 5: WHERE clause

SELECT *
FROM orders
WHERE total_amount > 150;

-- Task 6: HAVING clause

SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM orders
WHERE customer_id IS NOT NULL
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Task 7: Subquery with AVG

SELECT *
FROM orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM orders
);


-- Task 8: Subquery with IN

SELECT *
FROM customers
WHERE id IN (
    SELECT customer_id
    FROM orders
    WHERE customer_id IS NOT NULL
);