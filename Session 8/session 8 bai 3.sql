-- Tạo bảng nhân viên
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100),
    job_level INT,
    salary NUMERIC
);
--1
CREATE OR REPLACE PROCEDURE adjust_salary(
    p_emp_id INT, 
    OUT p_new_salary NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE employees
    SET salary = CASE 
        WHEN job_level = 1 THEN salary * 1.05 
        WHEN job_level = 2 THEN salary * 1.10 
        WHEN job_level = 3 THEN salary * 1.15 
        ELSE salary                           
    END
    WHERE emp_id = p_emp_id
    RETURNING salary INTO p_new_salary;

    IF p_new_salary IS NULL THEN
        RAISE NOTICE 'Không tìm thấy nhân viên có ID %', p_emp_id;
    END IF;
END;
$$;
DO $$
DECLARE 
    v_new_salary NUMERIC;
BEGIN

    CALL adjust_salary(3, v_new_salary);

    RAISE NOTICE 'Lương mới của nhân viên ID 3 là: %', v_new_salary;
END $$;