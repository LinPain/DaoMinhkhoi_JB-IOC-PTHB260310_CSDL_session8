CREATE TABLE order_detail (
    id SERIAL PRIMARY KEY,
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    unit_price NUMERIC
);
--1 & 2
CREATE OR REPLACE PROCEDURE calculate_order_total(
    order_id_input INT, 
    OUT total NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    SELECT SUM(quantity * unit_price)
    INTO total
    FROM order_detail
    WHERE order_id = order_id_input;
    IF total IS NULL THEN
        total := 0;
    END IF;
END;
$$;
-- 3
DO $$
DECLARE
    result_total NUMERIC;
BEGIN
    CALL calculate_order_total(1, result_total);   
    RAISE NOTICE 'Tổng giá trị của đơn hàng số 1 là: %', result_total;
END $$;