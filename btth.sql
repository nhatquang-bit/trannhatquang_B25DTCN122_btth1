
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(100),
    customer_type VARCHAR(10)
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price INT,
    stock INT
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    total_price INT
);

INSERT INTO customers VALUES
(1,'A','111','HN','VIP'),
(2,'B','222','HN','Normal'),
(3,'C','333','HN','VIP'),
(4,'D','444','HN','Normal'),
(5,'E','555','HN','Normal'),
(6,'F','666','HN','Normal'),
(7,'G','777','HN','Normal');
INSERT INTO products VALUES
(1,'sp1','food',10,50),
(2,'sp2','food',20,60),
(3,'sp3','drink',15,70),
(4,'sp4','drink',25,80),
(5,'sp5','drink',30,90),
(6,'sp6','food',5,100),
(7,'sp7','food',12,0),
(8,'sp8','house',15,40),
(9,'sp9','house',30,30),
(10,'sp10','house',25,20);
INSERT INTO orders VALUES
(1,1,'2024-01-01','completed'),
(2,2,'2024-01-02','completed'),
(3,3,'2024-01-03','cancelled'),
(4,4,'2024-01-04','completed'),
(5,5,'2024-01-05','completed');
INSERT INTO order_details VALUES
(1,1,1,2,20),
(2,1,2,1,20),
(3,2,3,2,30),
(4,2,4,1,25),
(5,3,5,1,30),
(6,3,6,2,10),
(7,4,1,1,10),
(8,4,3,1,15),
(9,5,2,2,40),
(10,5,4,1,25),
(11,5,6,3,15),
(12,2,5,1,30);
UPDATE products
SET stock = stock - 5
WHERE id = 1;