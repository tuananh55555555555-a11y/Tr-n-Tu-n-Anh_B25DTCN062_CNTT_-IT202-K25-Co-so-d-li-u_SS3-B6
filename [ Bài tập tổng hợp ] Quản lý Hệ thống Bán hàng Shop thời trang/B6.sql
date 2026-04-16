DROP TABLE IF EXISTS  products;

CREATE TABLE products (
    ma_san_pham CHAR(5) PRIMARY KEY,
    ten_san_pham VARCHAR(100) NOT NULL,
    size VARCHAR(10),
    gia DECIMAL(10,2) CHECK (gia >= 0)
);

INSERT INTO products (ma_san_pham, ten_san_pham, size, gia) VALUES
	('P01', 'Áo sơ mi trắng', 'L', 250000),
	('P02', 'Quần Jean xanh', 'M', 450000),
	('P03', 'Áo thun Basic', 'XL', 150000),
	('P04', 'Áo hoodie', NULL, 0);

UPDATE products
	SET gia = 400000
	WHERE ma_san_pham = 'P02';

UPDATE products
	SET gia = gia * 1.10;

DELETE FROM products
	WHERE ma_san_pham = 'P03';
    
SELECT * FROM products;

SELECT ten_san_pham, size
	FROM products;
SELECT *
	FROM products
	WHERE gia > 300000;