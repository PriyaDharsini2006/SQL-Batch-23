use advancedsql;

CREATE TABLE bank_accounts (
account_id INT PRIMARY KEY,
account_name VARCHAR(50),
balance DECIMAL(10,2)
);

INSERT INTO bank_accounts VALUES
(101, 'Arun', 5000),
(102, 'Priya', 3000);


START TRANSACTION;

UPDATE bank_accounts
SET balance = balance - 1000
WHERE account_id = 101;

UPDATE bank_accounts
SET balance = balance + 1000
WHERE account_id = 102;

COMMIT;

select * from bank_accounts;

start transaction;

UPDATE bank_accounts
SET balance = balance - 500
WHERE account_id = 101;

UPDATE bank_accounts
SET balance = balance + 500
WHERE account_id = 102;

rollback;


START TRANSACTION;
UPDATE bank_accounts SET balance = balance - 500
WHERE account_id = 101;
SAVEPOINT first_transfer;
UPDATE bank_accounts SET balance = balance + 500
WHERE account_id = 102;
SAVEPOINT second_transfer;
UPDATE bank_accounts SET balance = balance - 1000
WHERE account_id = 101;
ROLLBACK TO SAVEPOINT second_transfer;

commit;

-- DELIMITER //
-- CREATE PROCEDURE get_students()
-- BEGIN
-- SELECT * FROM  bank_accounts;
-- END //
-- DELIMITER ;



select name,marks,lead(marks) over(
   order by student_id
) as previous_marks from students;
