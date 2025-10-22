USE sales_db;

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
    supplier_id INT NOT NULL,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(id)
);

CREATE TABLE purchases (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_code VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    cost_price DOUBLE NOT NULL,
    sell_price DOUBLE NOT NULL,
    date VARCHAR(50) NOT NULL,
    supplier_id INT NOT NULL,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(id),
    FOREIGN KEY (product_code) REFERENCES products(code)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE customers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  ruc VARCHAR(20),
  phone VARCHAR(20),
  address VARCHAR(200)
);

CREATE TABLE sales (
  id INT AUTO_INCREMENT PRIMARY KEY,
  date DATETIME,
  customer_id INT,
  payment_type VARCHAR(50),
  subtotal DOUBLE,
  discount DOUBLE,
  total DOUBLE,
  FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE sale_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  sale_id INT,
  product_id INT,
  quantity INT,
  price DOUBLE,
  line_total DOUBLE,
  FOREIGN KEY (sale_id) REFERENCES sales(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);


