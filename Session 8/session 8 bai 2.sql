CREATE TABLE inventory (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    quantity INT
);
--1
CREATE OR REPLACE PROCEDURE check_stock(p_id INT, p_qty INT)
LANGUAGE plpgsql
AS $$
DECLARE
    current_stock INT;
BEGIN

    SELECT quantity INTO current_stock 
    FROM inventory 
    WHERE product_id = p_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Sản phẩm với ID % không tồn tại', p_id;
    END IF;

    IF current_stock < p_qty THEN
        RAISE EXCEPTION 'Không đủ hàng trong kho (Hiện có: %, Yêu cầu: %)', current_stock, p_qty;
    ELSE
        RAISE NOTICE 'Sản phẩm ID % đủ hàng. Giao dịch hợp lệ.', p_id;
    END IF;
END;
$$;
--2
--a
CALL check_stock(1, 5);
--b
CALL check_stock(2, 20);