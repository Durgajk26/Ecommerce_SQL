DROP TABLE IF EXISTS order_items, orders, products, categories, customers CASCADE;

CREATE TABLE customers (
    customer_id  SERIAL PRIMARY KEY,
    full_name    VARCHAR(100),
    email        VARCHAR(100),
    city         VARCHAR(50),
    joined_date  DATE,
    segment      VARCHAR(20)
);

CREATE TABLE categories (
    category_id   SERIAL PRIMARY KEY,
    category_name VARCHAR(50)
);

CREATE TABLE products (
    product_id   SERIAL PRIMARY KEY,
    category_id  INT REFERENCES categories(category_id),
    product_name VARCHAR(100),
    price        NUMERIC(8,2),
    stock_qty    INT
);

CREATE TABLE orders (
    order_id     SERIAL PRIMARY KEY,
    customer_id  INT REFERENCES customers(customer_id),
    order_date   DATE,
    status       VARCHAR(20),
    total_amount NUMERIC(10,2)
);

CREATE TABLE order_items (
    item_id    SERIAL PRIMARY KEY,
    order_id   INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity   INT,
    unit_price NUMERIC(8,2)
);