-- ============================================================
--  COMPREHENSIVE SQL QUERY COLLECTION
--  Covers: DDL, DML, Joins, Aggregations, Subqueries,
--          Window Functions, CTEs, Indexes, Transactions,
--          Stored Procedures, Views, and more.
-- ============================================================


-- ============================================================
-- SECTION 1: CREATE TABLES (DDL)
-- ============================================================

CREATE TABLE departments (
    department_id   INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL,
    location        VARCHAR(100),
    budget          DECIMAL(15, 2),
    created_at      DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id     INT PRIMARY KEY AUTO_INCREMENT,
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50),
    email           VARCHAR(100) UNIQUE NOT NULL,
    phone           VARCHAR(20),
    hire_date       DATE NOT NULL,
    job_title       VARCHAR(100),
    salary          DECIMAL(10, 2),
    department_id   INT,
    manager_id      INT,
    is_active       BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (manager_id)    REFERENCES employees(employee_id)
);

CREATE TABLE products (
    product_id      INT PRIMARY KEY AUTO_INCREMENT,
    product_name    VARCHAR(150) NOT NULL,
    category        VARCHAR(100),
    price           DECIMAL(10, 2) NOT NULL,
    stock_quantity  INT DEFAULT 0,
    supplier_id     INT,
    created_at      DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id     INT PRIMARY KEY AUTO_INCREMENT,
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50),
    email           VARCHAR(100) UNIQUE,
    phone           VARCHAR(20),
    city            VARCHAR(100),
    country         VARCHAR(100) DEFAULT 'India',
    created_at      DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id        INT PRIMARY KEY AUTO_INCREMENT,
    customer_id     INT NOT NULL,
    order_date      DATETIME DEFAULT CURRENT_TIMESTAMP,
    status          VARCHAR(50) DEFAULT 'Pending',
    total_amount    DECIMAL(12, 2),
    shipping_city   VARCHAR(100),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id         INT PRIMARY KEY AUTO_INCREMENT,
    order_id        INT NOT NULL,
    product_id      INT NOT NULL,
    quantity        INT NOT NULL,
    unit_price      DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE salaries (
    salary_id       INT PRIMARY KEY AUTO_INCREMENT,
    employee_id     INT NOT NULL,
    amount          DECIMAL(10, 2) NOT NULL,
    effective_date  DATE NOT NULL,
    end_date        DATE,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE attendance (
    attendance_id   INT PRIMARY KEY AUTO_INCREMENT,
    employee_id     INT NOT NULL,
    check_in        DATETIME,
    check_out       DATETIME,
    work_date       DATE NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);


-- ============================================================
-- SECTION 2: INSERT DATA (DML)
-- ============================================================

INSERT INTO departments (department_name, location, budget) VALUES
('Human Resources',   'Mumbai',    500000.00),
('Engineering',       'Bangalore', 2000000.00),
('Marketing',         'Delhi',     800000.00),
('Finance',           'Chennai',   1200000.00),
('Sales',             'Hyderabad', 1500000.00),
('Operations',        'Pune',      900000.00),
('Legal',             'Kolkata',   600000.00),
('IT Support',        'Agra',      400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, salary, department_id, manager_id) VALUES
('Rahul',    'Sharma',  'rahul.sharma@company.com',  '2019-03-15', 'HR Manager',          75000,  1, NULL),
('Priya',    'Mehta',   'priya.mehta@company.com',   '2020-06-01', 'Software Engineer',   90000,  2, NULL),
('Amit',     'Verma',   'amit.verma@company.com',    '2018-11-20', 'Senior Engineer',     120000, 2, 2),
('Sneha',    'Joshi',   'sneha.joshi@company.com',   '2021-01-10', 'Marketing Executive', 60000,  3, NULL),
('Vikram',   'Singh',   'vikram.singh@company.com',  '2017-07-05', 'Finance Head',        150000, 4, NULL),
('Ananya',   'Nair',    'ananya.nair@company.com',   '2022-03-22', 'Sales Executive',     55000,  5, NULL),
('Rohit',    'Das',     'rohit.das@company.com',     '2020-09-14', 'Operations Manager',  95000,  6, NULL),
('Kavya',    'Pillai',  'kavya.pillai@company.com',  '2023-01-05', 'Legal Advisor',       85000,  7, NULL),
('Suresh',   'Kumar',   'suresh.kumar@company.com',  '2019-05-30', 'IT Support Lead',     70000,  8, NULL),
('Deepika',  LNU,       'deepika.lnu@company.com',   '2021-08-17', 'HR Executive',        58000,  1, 1);

INSERT INTO customers (first_name, last_name, email, phone, city, country) VALUES
('Arun',     'Iyer',     'arun.iyer@gmail.com',     '9876543210', 'Chennai',   'India'),
('Meena',    'Patel',    'meena.patel@gmail.com',   '9123456780', 'Ahmedabad', 'India'),
('Raj',      'Kapoor',   'raj.kapoor@gmail.com',    '9012345678', 'Mumbai',    'India'),
('Sunita',   'Reddy',    'sunita.reddy@gmail.com',  '9988776655', 'Hyderabad', 'India'),
('Farhan',   'Khan',     'farhan.khan@gmail.com',   '9871234560', 'Delhi',     'India'),
('Lakshmi',  LNU,        'lakshmi.lnu@gmail.com',   '9765432100', 'Bengaluru', 'India'),
('Carlos',   'Mendez',   'carlos.mendez@gmail.com', '8001234567', 'Mumbai',    'India'),
('Neha',     'Tiwari',   'neha.tiwari@gmail.com',   '9654321087', 'Agra',      'India');

INSERT INTO products (product_name, category, price, stock_quantity) VALUES
('Laptop Pro 15',       'Electronics',  75000.00, 50),
('Wireless Mouse',      'Accessories',  1500.00,  200),
('Mechanical Keyboard', 'Accessories',  4500.00,  150),
('Monitor 27"',         'Electronics',  22000.00, 80),
('USB-C Hub',           'Accessories',  2500.00,  300),
('Webcam HD',           'Electronics',  3800.00,  120),
('Desk Lamp',           'Furniture',    1200.00,  500),
('Office Chair',        'Furniture',    18000.00, 40),
('Notebook A4 Pack',    'Stationery',   350.00,   1000),
('Pen Set',             'Stationery',   150.00,   2000);

INSERT INTO orders (customer_id, order_date, status, total_amount, shipping_city) VALUES
(1, '2024-01-10', 'Delivered', 76500.00,  'Chennai'),
(2, '2024-01-15', 'Shipped',   23500.00,  'Ahmedabad'),
(3, '2024-02-01', 'Pending',   4650.00,   'Mumbai'),
(4, '2024-02-14', 'Delivered', 18150.00,  'Hyderabad'),
(5, '2024-03-05', 'Cancelled', 1500.00,   'Delhi'),
(6, '2024-03-20', 'Delivered', 22350.00,  'Bengaluru'),
(7, '2024-04-01', 'Shipped',   3800.00,   'Mumbai'),
(8, '2024-04-18', 'Pending',   19200.00,  'Agra'),
(1, '2024-05-02', 'Delivered', 6000.00,   'Chennai'),
(3, '2024-05-22', 'Shipped',   500.00,    'Mumbai');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,  1, 1, 75000.00),
(1,  2, 1, 1500.00),
(2,  4, 1, 22000.00),
(2,  5, 2, 2500.00),
(3,  3, 1, 4500.00),
(3,  2, 1, 1500.00),
(4,  8, 1, 18000.00),
(4,  7, 1, 1200.00),
(5,  2, 1, 1500.00),
(6,  4, 1, 22000.00),
(6,  2, 1, 1500.00),
(7,  6, 1, 3800.00),
(8,  8, 1, 18000.00),
(8,  3, 1, 4500.00),
(9,  9, 4, 350.00),
(9, 10, 6, 150.00),
(10, 9, 4, 350.00),
(10,10, 6, 150.00);

INSERT INTO salaries (employee_id, amount, effective_date, end_date) VALUES
(1, 70000, '2019-03-15', '2021-03-14'),
(1, 75000, '2021-03-15', NULL),
(2, 80000, '2020-06-01', '2022-05-31'),
(2, 90000, '2022-06-01', NULL),
(3, 110000,'2018-11-20', '2020-11-19'),
(3, 120000,'2020-11-20', NULL),
(5, 140000,'2017-07-05', '2020-07-04'),
(5, 150000,'2020-07-05', NULL);

INSERT INTO attendance (employee_id, check_in, check_out, work_date) VALUES
(1, '2024-05-01 09:00:00', '2024-05-01 18:00:00', '2024-05-01'),
(2, '2024-05-01 08:45:00', '2024-05-01 17:45:00', '2024-05-01'),
(3, '2024-05-01 09:15:00', '2024-05-01 18:30:00', '2024-05-01'),
(1, '2024-05-02 09:00:00', '2024-05-02 18:00:00', '2024-05-02'),
(2, '2024-05-02 09:00:00', '2024-05-02 17:30:00', '2024-05-02');


-- ============================================================
-- SECTION 3: BASIC SELECT QUERIES
-- ============================================================

-- All employees
SELECT * FROM employees;

-- Specific columns
SELECT first_name, last_name, job_title, salary FROM employees;

-- Employees with salary above 80000
SELECT first_name, last_name, salary FROM employees WHERE salary > 80000;

-- Employees hired after 2020
SELECT * FROM employees WHERE hire_date > '2020-01-01';

-- Active employees only
SELECT * FROM employees WHERE is_active = TRUE;

-- Employees sorted by salary descending
SELECT first_name, last_name, salary FROM employees ORDER BY salary DESC;

-- Top 5 highest paid employees
SELECT first_name, last_name, salary FROM employees ORDER BY salary DESC LIMIT 5;

-- Distinct job titles
SELECT DISTINCT job_title FROM employees;

-- Search by name pattern
SELECT * FROM employees WHERE first_name LIKE 'R%';

-- Employees with salary between 60000 and 100000
SELECT * FROM employees WHERE salary BETWEEN 60000 AND 100000;

-- Employees in department 1 or 2
SELECT * FROM employees WHERE department_id IN (1, 2);

-- Employees without a manager (top level)
SELECT * FROM employees WHERE manager_id IS NULL;

-- Count employees
SELECT COUNT(*) AS total_employees FROM employees;


-- ============================================================
-- SECTION 4: UPDATE & DELETE
-- ============================================================

-- Give all engineers a 10% raise
UPDATE employees
SET salary = salary * 1.10
WHERE job_title LIKE '%Engineer%';

-- Mark an employee as inactive
UPDATE employees
SET is_active = FALSE
WHERE employee_id = 10;

-- Update stock after order
UPDATE products
SET stock_quantity = stock_quantity - 1
WHERE product_id = 1;

-- Change order status
UPDATE orders
SET status = 'Delivered'
WHERE order_id = 7 AND status = 'Shipped';

-- Delete cancelled orders older than 1 year
DELETE FROM orders
WHERE status = 'Cancelled'
  AND order_date < DATE_SUB(CURRENT_DATE, INTERVAL 1 YEAR);

-- Delete out-of-stock products
DELETE FROM products WHERE stock_quantity = 0;


-- ============================================================
-- SECTION 5: JOINS
-- ============================================================

-- INNER JOIN: Employees with their department
SELECT e.first_name, e.last_name, e.job_title, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

-- LEFT JOIN: All employees, including those without department
SELECT e.first_name, e.last_name, d.department_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id;

-- RIGHT JOIN: All departments including those with no employees
SELECT d.department_name, e.first_name, e.last_name
FROM employees e
RIGHT JOIN departments d ON e.department_id = d.department_id;

-- Self Join: Employee and their manager
SELECT e.first_name AS employee, m.first_name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.employee_id;

-- Multi-table join: Order details with customer and product info
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', COALESCE(c.last_name, 'LNU')) AS customer_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_total
FROM orders o
JOIN customers c    ON o.customer_id  = c.customer_id
JOIN order_items oi ON o.order_id     = oi.order_id
JOIN products p     ON oi.product_id  = p.product_id;

-- Employees with department and salary history
SELECT
    e.first_name,
    e.last_name,
    d.department_name,
    s.amount AS current_salary,
    s.effective_date
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN salaries s    ON e.employee_id   = s.employee_id
WHERE s.end_date IS NULL;


-- ============================================================
-- SECTION 6: AGGREGATION & GROUP BY
-- ============================================================

-- Total salary by department
SELECT
    d.department_name,
    COUNT(e.employee_id)  AS num_employees,
    SUM(e.salary)         AS total_salary,
    AVG(e.salary)         AS avg_salary,
    MAX(e.salary)         AS max_salary,
    MIN(e.salary)         AS min_salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name;

-- Departments with average salary above 80000
SELECT
    d.department_name,
    AVG(e.salary) AS avg_salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING AVG(e.salary) > 80000;

-- Monthly revenue
SELECT
    YEAR(order_date)  AS year,
    MONTH(order_date) AS month,
    COUNT(order_id)   AS total_orders,
    SUM(total_amount) AS monthly_revenue
FROM orders
WHERE status != 'Cancelled'
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

-- Top selling products by quantity
SELECT
    p.product_name,
    SUM(oi.quantity)              AS total_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- Orders per customer
SELECT
    CONCAT(c.first_name, ' ', COALESCE(c.last_name, 'LNU')) AS customer,
    COUNT(o.order_id)   AS total_orders,
    SUM(o.total_amount) AS lifetime_value
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, customer;

-- Employee count by job title
SELECT job_title, COUNT(*) AS count
FROM employees
GROUP BY job_title
ORDER BY count DESC;


-- ============================================================
-- SECTION 7: SUBQUERIES
-- ============================================================

-- Employees earning above company average
SELECT first_name, last_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Employees in departments with budget over 1 million
SELECT first_name, last_name, department_id
FROM employees
WHERE department_id IN (
    SELECT department_id FROM departments WHERE budget > 1000000
);

-- Customers who have placed at least one order
SELECT * FROM customers
WHERE customer_id IN (SELECT DISTINCT customer_id FROM orders);

-- Customers who have never ordered
SELECT * FROM customers
WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM orders);

-- Product with maximum price
SELECT * FROM products
WHERE price = (SELECT MAX(price) FROM products);

-- Correlated subquery: employees earning more than dept average
SELECT e.first_name, e.last_name, e.salary, e.department_id
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

-- Orders above average order value
SELECT order_id, customer_id, total_amount
FROM orders
WHERE total_amount > (SELECT AVG(total_amount) FROM orders);


-- ============================================================
-- SECTION 8: COMMON TABLE EXPRESSIONS (CTEs)
-- ============================================================

-- CTE: Department salary summary
WITH dept_summary AS (
    SELECT
        department_id,
        AVG(salary)   AS avg_salary,
        COUNT(*)      AS headcount
    FROM employees
    GROUP BY department_id
)
SELECT d.department_name, ds.avg_salary, ds.headcount
FROM dept_summary ds
JOIN departments d ON ds.department_id = d.department_id
ORDER BY ds.avg_salary DESC;

-- CTE: Top 3 customers by order value
WITH customer_totals AS (
    SELECT
        customer_id,
        SUM(total_amount) AS total_spent
    FROM orders
    WHERE status != 'Cancelled'
    GROUP BY customer_id
)
SELECT
    CONCAT(c.first_name, ' ', COALESCE(c.last_name, 'LNU')) AS customer,
    ct.total_spent
FROM customer_totals ct
JOIN customers c ON ct.customer_id = c.customer_id
ORDER BY ct.total_spent DESC
LIMIT 3;

-- Recursive CTE: Employee hierarchy
WITH RECURSIVE emp_hierarchy AS (
    SELECT employee_id, first_name, last_name, manager_id, 1 AS level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT e.employee_id, e.first_name, e.last_name, e.manager_id, eh.level + 1
    FROM employees e
    JOIN emp_hierarchy eh ON e.manager_id = eh.employee_id
)
SELECT * FROM emp_hierarchy ORDER BY level;

-- Multiple CTEs
WITH
    high_value_orders AS (
        SELECT customer_id, COUNT(*) AS order_count, SUM(total_amount) AS spent
        FROM orders WHERE status = 'Delivered'
        GROUP BY customer_id
    ),
    premium_customers AS (
        SELECT customer_id FROM high_value_orders WHERE spent > 50000
    )
SELECT c.first_name, c.last_name, c.city, hvo.spent
FROM premium_customers pc
JOIN customers c ON pc.customer_id = c.customer_id
JOIN high_value_orders hvo ON pc.customer_id = hvo.customer_id;


-- ============================================================
-- SECTION 9: WINDOW FUNCTIONS
-- ============================================================

-- Row number by salary
SELECT
    first_name, last_name, salary, department_id,
    ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY salary DESC) AS rank_in_dept
FROM employees;

-- Rank employees by salary overall
SELECT
    first_name, last_name, salary,
    RANK()       OVER (ORDER BY salary DESC) AS salary_rank,
    DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_rank,
    NTILE(4)     OVER (ORDER BY salary DESC) AS salary_quartile
FROM employees;

-- Running total of orders
SELECT
    order_id,
    customer_id,
    order_date,
    total_amount,
    SUM(total_amount) OVER (ORDER BY order_date) AS running_total
FROM orders
WHERE status != 'Cancelled';

-- Moving average salary within department
SELECT
    first_name,
    department_id,
    salary,
    AVG(salary) OVER (
        PARTITION BY department_id
        ORDER BY hire_date
        ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
    ) AS moving_avg_salary
FROM employees;

-- Lead and Lag: Salary comparison with previous record
SELECT
    first_name, hire_date, salary,
    LAG(salary)  OVER (ORDER BY hire_date) AS prev_hire_salary,
    LEAD(salary) OVER (ORDER BY hire_date) AS next_hire_salary
FROM employees;

-- First and Last value per department
SELECT
    first_name, department_id, salary,
    FIRST_VALUE(salary) OVER (PARTITION BY department_id ORDER BY salary DESC) AS top_salary_in_dept,
    LAST_VALUE(salary)  OVER (
        PARTITION BY department_id ORDER BY salary DESC
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
    ) AS lowest_salary_in_dept
FROM employees;


-- ============================================================
-- SECTION 10: VIEWS
-- ============================================================

CREATE VIEW vw_employee_details AS
SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', COALESCE(e.last_name, 'LNU')) AS full_name,
    e.email,
    e.job_title,
    e.salary,
    d.department_name,
    e.hire_date,
    e.is_active
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id;

CREATE VIEW vw_order_summary AS
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', COALESCE(c.last_name, 'LNU')) AS customer,
    o.order_date,
    o.status,
    o.total_amount,
    COUNT(oi.item_id) AS items_count
FROM orders o
JOIN customers c    ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
GROUP BY o.order_id, customer, o.order_date, o.status, o.total_amount;

CREATE VIEW vw_department_budget_vs_salary AS
SELECT
    d.department_name,
    d.budget,
    SUM(e.salary) AS total_salary_cost,
    d.budget - SUM(e.salary) AS remaining_budget
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name, d.budget;

-- Query the views
SELECT * FROM vw_employee_details WHERE is_active = TRUE;
SELECT * FROM vw_order_summary WHERE status = 'Delivered' ORDER BY total_amount DESC;
SELECT * FROM vw_department_budget_vs_salary ORDER BY remaining_budget;


-- ============================================================
-- SECTION 11: INDEXES
-- ============================================================

CREATE INDEX idx_emp_department    ON employees(department_id);
CREATE INDEX idx_emp_salary        ON employees(salary);
CREATE INDEX idx_emp_hire_date     ON employees(hire_date);
CREATE INDEX idx_order_customer    ON orders(customer_id);
CREATE INDEX idx_order_date        ON orders(order_date);
CREATE INDEX idx_order_status      ON orders(status);
CREATE INDEX idx_product_category  ON products(category);
CREATE UNIQUE INDEX idx_emp_email  ON employees(email);

-- Check indexes
SHOW INDEX FROM employees;
SHOW INDEX FROM orders;


-- ============================================================
-- SECTION 12: STORED PROCEDURES
-- ============================================================

DELIMITER $$

CREATE PROCEDURE GetEmployeesByDepartment(IN dept_id INT)
BEGIN
    SELECT
        employee_id,
        CONCAT(first_name, ' ', COALESCE(last_name, 'LNU')) AS full_name,
        job_title,
        salary
    FROM employees
    WHERE department_id = dept_id AND is_active = TRUE
    ORDER BY salary DESC;
END$$

CREATE PROCEDURE GiveRaise(IN dept_id INT, IN percentage DECIMAL(5,2))
BEGIN
    UPDATE employees
    SET salary = salary * (1 + percentage / 100)
    WHERE department_id = dept_id AND is_active = TRUE;

    SELECT ROW_COUNT() AS employees_updated;
END$$

CREATE PROCEDURE GetOrdersByDateRange(IN start_date DATE, IN end_date DATE)
BEGIN
    SELECT
        o.order_id,
        CONCAT(c.first_name, ' ', COALESCE(c.last_name, 'LNU')) AS customer,
        o.order_date,
        o.status,
        o.total_amount
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_date BETWEEN start_date AND end_date
    ORDER BY o.order_date DESC;
END$$

DELIMITER ;

-- Call procedures
CALL GetEmployeesByDepartment(2);
CALL GiveRaise(3, 5.00);
CALL GetOrdersByDateRange('2024-01-01', '2024-06-30');


-- ============================================================
-- SECTION 13: TRANSACTIONS
-- ============================================================

-- Transaction: Place a new order safely
START TRANSACTION;

INSERT INTO orders (customer_id, order_date, status, total_amount, shipping_city)
VALUES (1, CURRENT_TIMESTAMP, 'Pending', 4500.00, 'Chennai');

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES (LAST_INSERT_ID(), 3, 1, 4500.00);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 3;

COMMIT;

-- Transaction with rollback on error example
START TRANSACTION;

UPDATE employees SET salary = salary + 5000 WHERE employee_id = 1;

SAVEPOINT after_raise;

DELETE FROM employees WHERE employee_id = 999; -- no row, safe

ROLLBACK TO SAVEPOINT after_raise;

COMMIT;


-- ============================================================
-- SECTION 14: STRING FUNCTIONS
-- ============================================================

SELECT UPPER(first_name), LOWER(last_name)               FROM employees;
SELECT CONCAT(first_name, ' ', COALESCE(last_name,'LNU')) FROM employees;
SELECT LENGTH(email), TRIM(email)                        FROM employees;
SELECT SUBSTRING(email, 1, INSTR(email, '@') - 1)
       AS username                                       FROM employees;
SELECT REPLACE(email, '@company.com', '@newdomain.com')  FROM employees;
SELECT LPAD(employee_id, 5, '0') AS emp_code            FROM employees;


-- ============================================================
-- SECTION 15: DATE & TIME FUNCTIONS
-- ============================================================

SELECT NOW(), CURDATE(), CURTIME();

SELECT
    first_name,
    hire_date,
    DATEDIFF(CURDATE(), hire_date)                         AS days_employed,
    TIMESTAMPDIFF(YEAR, hire_date, CURDATE())              AS years_employed,
    DATE_FORMAT(hire_date, '%d-%b-%Y')                     AS formatted_date,
    MONTHNAME(hire_date)                                   AS hire_month,
    YEAR(hire_date)                                        AS hire_year
FROM employees;

-- Orders this month
SELECT * FROM orders
WHERE MONTH(order_date) = MONTH(CURDATE())
  AND YEAR(order_date)  = YEAR(CURDATE());

-- Employees with work anniversaries this month
SELECT first_name, last_name, hire_date
FROM employees
WHERE MONTH(hire_date) = MONTH(CURDATE());


-- ============================================================
-- SECTION 16: CONDITIONAL EXPRESSIONS
-- ============================================================

-- CASE: Salary band
SELECT
    first_name, salary,
    CASE
        WHEN salary < 60000  THEN 'Junior'
        WHEN salary < 100000 THEN 'Mid-Level'
        WHEN salary < 130000 THEN 'Senior'
        ELSE 'Executive'
    END AS salary_band
FROM employees;

-- CASE: Order status label
SELECT
    order_id, status,
    CASE status
        WHEN 'Delivered' THEN '✓ Complete'
        WHEN 'Shipped'   THEN '→ In Transit'
        WHEN 'Pending'   THEN '○ Waiting'
        WHEN 'Cancelled' THEN '✗ Cancelled'
        ELSE 'Unknown'
    END AS status_label
FROM orders;

-- COALESCE and IFNULL
SELECT
    first_name,
    COALESCE(last_name, 'LNU')         AS last_name,
    IFNULL(phone, 'Not Provided')      AS phone
FROM employees;

-- NULLIF example
SELECT department_id, NULLIF(salary, 0) AS salary FROM employees;


-- ============================================================
-- SECTION 17: SET OPERATIONS
-- ============================================================

-- UNION: All cities from customers and departments
SELECT city AS location FROM customers
UNION
SELECT location FROM departments;

-- UNION ALL: Including duplicates
SELECT city FROM customers
UNION ALL
SELECT location FROM departments;

-- Employees in Engineering OR Finance departments
SELECT first_name, last_name FROM employees WHERE department_id = 2
UNION
SELECT first_name, last_name FROM employees WHERE department_id = 4;


-- ============================================================
-- SECTION 18: PIVOT-STYLE QUERY (CONDITIONAL AGGREGATION)
-- ============================================================

SELECT
    d.department_name,
    SUM(CASE WHEN YEAR(e.hire_date) = 2019 THEN 1 ELSE 0 END) AS hired_2019,
    SUM(CASE WHEN YEAR(e.hire_date) = 2020 THEN 1 ELSE 0 END) AS hired_2020,
    SUM(CASE WHEN YEAR(e.hire_date) = 2021 THEN 1 ELSE 0 END) AS hired_2021,
    SUM(CASE WHEN YEAR(e.hire_date) = 2022 THEN 1 ELSE 0 END) AS hired_2022,
    SUM(CASE WHEN YEAR(e.hire_date) = 2023 THEN 1 ELSE 0 END) AS hired_2023
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name;


-- ============================================================
-- SECTION 19: ANALYTICAL QUERIES
-- ============================================================

-- Month-over-month revenue growth
WITH monthly AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(total_amount) AS revenue
    FROM orders WHERE status != 'Cancelled'
    GROUP BY month
)
SELECT
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month)                         AS prev_month_revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month))
        / LAG(revenue) OVER (ORDER BY month) * 100, 2
    ) AS growth_pct
FROM monthly;

-- Customer RFM snapshot (Recency, Frequency, Monetary)
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', COALESCE(c.last_name, 'LNU')) AS customer,
    DATEDIFF(CURDATE(), MAX(o.order_date))  AS recency_days,
    COUNT(o.order_id)                       AS frequency,
    SUM(o.total_amount)                     AS monetary
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id AND o.status != 'Cancelled'
GROUP BY c.customer_id, customer
ORDER BY monetary DESC;

-- Product category revenue share
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS category_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price)
        / SUM(SUM(oi.quantity * oi.unit_price)) OVER () * 100, 2
    ) AS revenue_share_pct
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

-- Employees attendance hours
SELECT
    e.first_name, e.last_name,
    a.work_date,
    TIMESTAMPDIFF(HOUR, a.check_in, a.check_out) AS hours_worked
FROM attendance a
JOIN employees e ON a.employee_id = e.employee_id
ORDER BY a.work_date, hours_worked DESC;


-- ============================================================
-- SECTION 20: CLEANUP (DROP statements)
-- ============================================================

-- Uncomment below to drop all objects if needed:

-- DROP VIEW IF EXISTS vw_employee_details;
-- DROP VIEW IF EXISTS vw_order_summary;
-- DROP VIEW IF EXISTS vw_department_budget_vs_salary;
-- DROP PROCEDURE IF EXISTS GetEmployeesByDepartment;
-- DROP PROCEDURE IF EXISTS GiveRaise;
-- DROP PROCEDURE IF EXISTS GetOrdersByDateRange;
-- DROP TABLE IF EXISTS attendance;
-- DROP TABLE IF EXISTS salaries;
-- DROP TABLE IF EXISTS order_items;
-- DROP TABLE IF EXISTS orders;
-- DROP TABLE IF EXISTS customers;
-- DROP TABLE IF EXISTS products;
-- DROP TABLE IF EXISTS employees;
-- DROP TABLE IF EXISTS departments;

-- ============================================================
-- END OF FILE
-- ============================================================
