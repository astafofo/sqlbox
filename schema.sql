PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    city TEXT NOT NULL
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    price REAL NOT NULL CHECK (price >= 0)
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    ordered_at TEXT NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('pending', 'paid', 'shipped'))
);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO customers VALUES
    (1, 'Mina Patel', 'mina@example.test', 'Leeds'),
    (2, 'Theo Martin', 'theo@example.test', 'Bristol'),
    (3, 'Ari Chen', 'ari@example.test', 'Leeds');

INSERT INTO products VALUES
    (1, 'Notebook', 'Stationery', 4.50),
    (2, 'Desk lamp', 'Home', 28.00),
    (3, 'Pen set', 'Stationery', 8.25),
    (4, 'Water bottle', 'Outdoor', 15.00);

INSERT INTO orders VALUES
    (101, 1, '2025-02-02', 'shipped'),
    (102, 1, '2025-02-08', 'paid'),
    (103, 2, '2025-02-10', 'pending');

INSERT INTO order_items VALUES
    (101, 1, 2), (101, 2, 1), (102, 3, 1), (103, 4, 2);
