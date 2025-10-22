USE sales_db;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  full_name VARCHAR(200),
  role VARCHAR(50) DEFAULT 'employee', -- e.g., admin, employee
  active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, password_hash, full_name, role)
VALUES ('hari', '1234', 'Hari', 'admin');


CREATE TABLE suppliers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(150),
    contact VARCHAR(50)
);


CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    date VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    cost_price DOUBLE NOT NULL,
    sell_price DOUBLE NOT NULL,
    supplier VARCHAR(100) NOT NULL
);


CREATE TABLE purchases (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_code VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    cost_price DOUBLE NOT NULL,
    sell_price DOUBLE NOT NULL,
    supplier_id INT NOT NULL,
    date DATE NOT NULL,
	FOREIGN KEY (supplier_id) REFERENCES suppliers(id),
    CONSTRAINT fk_product
        FOREIGN KEY (product_code)
        REFERENCES products(code)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);





