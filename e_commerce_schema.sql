-- Short PostgreSQL E‑commerce Schema (core tables only)

-- CREATE DATABASE ecommerce_db; -- run separately
-- \c ecommerce_db

CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  first_name VARCHAR(80),
  last_name VARCHAR(80),
  email VARCHAR(255) UNIQUE,
  password_hash VARCHAR(255),
  phone VARCHAR(20),
  created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
  category_id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  slug VARCHAR(120) UNIQUE,
  parent_category_id INT REFERENCES categories(category_id) ON DELETE SET NULL
);

CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  sku VARCHAR(64) UNIQUE,
  name VARCHAR(255),
  price NUMERIC(10,2) DEFAULT 0.00,
  stock_quantity INT DEFAULT 0,
  category_id INT REFERENCES categories(category_id) ON DELETE SET NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
  order_id SERIAL PRIMARY KEY,
  user_id INT REFERENCES users(user_id) ON DELETE CASCADE,
  status VARCHAR(20) DEFAULT 'pending',
  total NUMERIC(10,2),
  placed_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
  order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
  product_id INT REFERENCES products(product_id) ON DELETE RESTRICT,
  quantity INT DEFAULT 1,
  unit_price NUMERIC(10,2),
  PRIMARY KEY (order_id, product_id)
);

CREATE TABLE payments (
  payment_id SERIAL PRIMARY KEY,
  order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
  method VARCHAR(20),
  amount NUMERIC(10,2),
  status VARCHAR(20) DEFAULT 'initiated'
);

CREATE TABLE reviews (
  review_id SERIAL PRIMARY KEY,
  product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
  user_id INT REFERENCES users(user_id) ON DELETE CASCADE,
  rating SMALLINT CHECK (rating BETWEEN 1 AND 5),
  UNIQUE (product_id, user_id)
);

-- End of short schema
