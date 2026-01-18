CREATE DATABASE ss10_bt4;
USE ss10_bt4;

CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    salary DECIMAL(10,2),
    email VARCHAR(100) UNIQUE,
    phone_number VARCHAR(15)
);

CREATE TABLE salary_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    change_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(id)
);

INSERT INTO employees (first_name, last_name, salary, email, phone_number) VALUES 
('Nguyễn', 'An', 1500.00, 'an.nguyen@example.com', '0901234567'),
('Trần', 'Bình', 2000.00, 'binh.tran@example.com', '0901234568'),
('Lê', 'Chi', 1800.00, 'chi.le@example.com', '0901234569'),
('Phạm', 'Dương', 2200.00, 'duong.pham@example.com', '0901234570'),
('Hoàng', 'Em', 1200.00, 'em.hoang@example.com', '0901234571'),
('Võ', 'Phi', 2500.00, 'phi.vo@example.com', '0901234572'),
('Đặng', 'Gia', 3000.00, 'gia.dang@example.com', '0901234573'),
('Bùi', 'Hạnh', 1700.00, 'hanh.bui@example.com', '0901234574'),
('Đỗ', 'Hùng', 1900.00, 'hung.do@example.com', '0901234575'),
('Ngô', 'Lan', 2100.00, 'lan.ngo@example.com', '0901234576');

DELIMITER $$
CREATE TRIGGER trg_after_update_salary
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO salary_logs (employee_id, old_salary, new_salary)
        VALUES (OLD.id, OLD.salary, NEW.salary);
    END IF;
END $$
DELIMITER ;

UPDATE employees SET salary = 1750.00 WHERE id = 1;
UPDATE employees SET salary = 2300.00 WHERE id = 2;

SELECT * FROM salary_logs;