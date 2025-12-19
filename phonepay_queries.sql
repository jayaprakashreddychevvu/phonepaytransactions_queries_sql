create database phonep;
use phonep;
CREATE TABLE phonepe_transactions (
    user_id VARCHAR(50),
    name VARCHAR(100),
    age INT,
    join_date DATE,
    transaction_id VARCHAR(50),
    recharge_type VARCHAR(50),
    amount DECIMAL(10,2),
    date DATE,
    payment_status VARCHAR(20),
    reason VARCHAR(100)
);
show tables;
select * from phonepe_transactions;
drop table phonepe_transactions;
select count(*) from phonepe_transactions;



SELECT * 
FROM phonepe_transactions 
LIMIT 10;


SELECT COUNT(DISTINCT user_id) AS total_users
FROM phonepe_transactions;


SELECT payment_status, COUNT(*) AS total_transactions
FROM phonepe_transactions
GROUP BY payment_status;


SELECT 
  DATE_FORMAT(date, '%Y-%m') AS month,
  SUM(amount) AS monthly_amount
FROM phonepe_transactions
GROUP BY month
ORDER BY month;

SELECT 
  CASE
    WHEN age < 25 THEN 'Below 25'
    WHEN age BETWEEN 25 AND 40 THEN '25-40'
    ELSE 'Above 40'
  END AS age_group,
  COUNT(*) AS total_transactions
FROM phonepe_transactions
GROUP BY age_group;


SELECT user_id, name, SUM(amount) AS total_spent
FROM phonepe_transactions
GROUP BY user_id, name
ORDER BY total_spent DESC
LIMIT 5;


SELECT recharge_type, SUM(amount) AS total_amount
FROM phonepe_transactions
GROUP BY recharge_type
ORDER BY total_amount DESC;


SELECT SUM(amount) AS total_transaction_amount
FROM phonepe_transactions;


