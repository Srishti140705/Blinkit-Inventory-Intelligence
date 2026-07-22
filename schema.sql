CREATE DATABASE blinkit_analysis;
USE blinkit_analysis;

CREATE TABLE products (
    item_identifier VARCHAR(20) PRIMARY KEY,
    item_type VARCHAR(100),
    item_fat_content VARCHAR(30),
    item_weight DECIMAL(5,2)
);

CREATE TABLE outlets (
    outlet_identifier VARCHAR(20) PRIMARY KEY,
    outlet_establishment_year INT,
    outlet_location_type VARCHAR(20),
    outlet_size VARCHAR(20),
    outlet_type VARCHAR(50)
);

CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    item_identifier VARCHAR(20),
    outlet_identifier VARCHAR(20),
    item_visibility DECIMAL(10,6),
    sales DECIMAL(10,2),
    rating INT,

    FOREIGN KEY (item_identifier)
        REFERENCES products(item_identifier),

    FOREIGN KEY (outlet_identifier)
        REFERENCES outlets(outlet_identifier)
);