
DROP TABLE IF EXISTS users;
CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  status ENUM('active', 'inactive') DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, password, email, status) VALUES
  ('admin', 'pass123', 'admin@test.com', 'active'),
  ('john', 'secret', 'john@test.com', 'active'),
  ('marie', 'demo', 'marie@test.com', 'inactive');


DROP TABLE IF EXISTS products;
CREATE TABLE products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  product_name VARCHAR(150) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  category_id INT,
  stock INT DEFAULT 0
);
INSERT INTO products (product_name, price, category_id, stock) VALUES
  ('Mouse', 250.00, 1, 20),
  ('Keyboard', 650.00, 1, 15),
  ('Laptop Stand', 850.00, 2, 30);


DROP TABLE IF EXISTS categories;
CREATE TABLE categories (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  category_name VARCHAR(150) NOT NULL
);
INSERT INTO categories (category_name) VALUES
  ('Computer Accessories'),
  ('Office Equipment'),
  ('Gadgets');


DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  total DECIMAL(10,2) DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO orders (user_id, total) VALUES
  (1, 550.00),
  (2, 250.00);

DROP TABLE IF EXISTS order_items;
CREATE TABLE order_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  qty INT NOT NULL
);
INSERT INTO order_items (order_id, product_id, qty) VALUES
  (1, 1, 1),
  (1, 2, 1),
  (2, 1, 1);

DROP TABLE IF EXISTS students;
CREATE TABLE students (
  student_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  email VARCHAR(150) UNIQUE,
  age INT DEFAULT 0
);
INSERT INTO students (first_name, last_name, email, age) VALUES
  ('Ana', 'Santos', 'ana@test.com', 20),
  ('Mark', 'Reyes', 'mark@test.com', 22),
  ('Liza', 'Cruz', 'liza@test.com', 19);

DROP TABLE IF EXISTS logs;
CREATE TABLE logs (
  log_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO logs (user_id, description) VALUES
  (1, 'Logged in'),
  (2, 'Added item to cart');


DROP TABLE IF EXISTS settings;
CREATE TABLE settings (
  setting_key VARCHAR(100) PRIMARY KEY,
  setting_value VARCHAR(255)
);
INSERT INTO settings VALUES
  ('site_name', 'My Training App'),
  ('items_per_page', '10');
