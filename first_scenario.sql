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
('Keyboard', 650.00, 1, 15);
