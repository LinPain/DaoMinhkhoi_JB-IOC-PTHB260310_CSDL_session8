CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary NUMERIC(10,2),
    bonus NUMERIC(10,2) DEFAULT 0,
    status VARCHAR(20) -- Cột bổ sung để lưu trạng thái Junior/Mid/Senior
);

INSERT INTO employees (name, department, salary) VALUES
('Nguyen Van A', 'HR', 4000),
('Tran Thi B', 'IT', 6000),
('Le Van C', 'Finance', 10500),
('Pham Thi D', 'IT', 8000),
('Do Van E', 'HR', 12000);

CREATE OR REPLACE PROCEDURE calculate_bonus(
    p_emp_id INT,
    p_percent NUMERIC,
    OUT p_bonus NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_salary NUMERIC;
BEGIN
    SELECT salary INTO v_salary
    FROM employees
    WHERE id = p_emp_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Employee not found';
    END IF;

    IF p_percent <= 0 THEN
        p_bonus := 0;
    ELSE
        p_bonus := v_salary * p_percent / 100.0;
    END IF;

    UPDATE employees
    SET bonus = p_bonus
    WHERE id = p_emp_id;

END;
$$;