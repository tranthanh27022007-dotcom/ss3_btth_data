CREATE DATABASE PRODUCT;
USE PRODUCT;

CREATE TABLE PRODUCT(
    ma_san_pham INT PRIMARY KEY AUTO_INCREMENT,
    ten_san_pham VARCHAR(100) NOT NULL,
    kich_co ENUM("S", "M", "L", "XL", "XXL") NOT NULL,
    gia_san_pham DECIMAL(10,0) CHECK(gia_san_pham > 0) NOT NULL
);

INSERT INTO PRODUCT (ten_san_pham,kich_co,gia_san_pham)
VALUES
    ("Áo sơ mi trắng","L",250000),
    ("Quần Jean xanh","M",450000),
    ("Áo thun Basic","XL",150000),
    ("Áo hoodie","L", 200000);
    
SELECT * FROM PRODUCT;
UPDATE PRODUCT 
SET gia_san_pham = 400000
WHERE ma_san_pham = 2;

SET SQL_SAFE_UPDATES = 0;
UPDATE PRODUCT
SET gia_san_pham = gia_san_pham * 1.10;

DELETE FROM PRODUCT
WHERE ma_san_pham = 3;

SELECT * FROM PRODUCT;
SELECT ten_san_pham,kich_co FROM PRODUCT;

SELECT * FROM PRODUCT
WHERE gia_san_pham > 300000;