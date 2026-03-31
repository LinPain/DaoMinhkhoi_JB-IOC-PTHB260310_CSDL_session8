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

CREATE OR REPLACE PROCEDURE update_employee_status(
    p_emp_id INT,
    OUT p_status TEXT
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

    IF v_salary < 5000 THEN
        p_status := 'Junior';
    ELSIF v_salary >= 5000 AND v_salary <= 10000 THEN
        p_status := 'Mid-level';
    ELSE
        p_status := 'Senior';
    END IF;

    UPDATE employees
    SET status = p_status
    WHERE id = p_emp_id;
END;
$$;


DO $$
DECLARE r_status TEXT;
BEGIN
    CALL update_employee_status(1, r_status);
    RAISE NOTICE 'Nhân viên 1: %', r_status;
END $$;

DO $$
DECLARE r_status TEXT;
BEGIN
    CALL update_employee_status(3, r_status);
    RAISE NOTICE 'Nhân viên 3: %', r_status;
END $$;

SELECT * FROM employees;