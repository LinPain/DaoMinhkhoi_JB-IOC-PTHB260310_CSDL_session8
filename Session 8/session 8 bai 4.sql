CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    price NUMERIC,
    discount_percent INT
);
--1 & 2
CREATE OR REPLACE PROCEDURE calculate_discount(
    p_id INT, 
    OUT p_final_price NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_price NUMERIC;
    v_discount INT;
BEGIN
    SELECT price, discount_percent INTO v_price, v_discount
    FROM products
    WHERE id = p_id;

    IF NOT FOUND THEN
        p_final_price := 0;
        RETURN;
    END IF;

    IF v_discount > 50 THEN
        v_discount := 50;
    END IF;

    p_final_price := v_price - (v_price * v_discount / 100.0);

    UPDATE products
    SET price = p_final_price
    WHERE id = p_id;

END;
$$;
--3
DO $$
DECLARE
    final_price_result NUMERIC;
BEGIN

    CALL calculate_discount(2, final_price_result);

    RAISE NOTICE 'Giá sau khi áp dụng giảm giá (giới hạn 50%%): %', final_price_result;
END $$;

SELECT * FROM products WHERE id = 2;