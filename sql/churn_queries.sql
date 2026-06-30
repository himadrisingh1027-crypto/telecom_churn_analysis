CREATE DATABASE telecom;
USE telecom;

-- no. of customers
SELECT COUNT(*) FROM customers;

-- Total Churn
SELECT Churn, COUNT(*)
FROM customers
GROUP BY Churn;

-- Average Monthly Charge
SELECT AVG(MonthlyCharges)
FROM customers;

-- Churn By Contact
SELECT Contract,
COUNT(*) AS Customers,
SUM(CASE WHEN Churn='Yes' THEN 1 ELSE 0 END) AS Churned
FROM customers
GROUP BY Contract;

-- Churn By Payment Method
SELECT PaymentMethod,
COUNT(*),
SUM(CASE WHEN Churn='Yes' THEN 1 END)
FROM customers
GROUP BY PaymentMethod;

-- Churn By Internet Service
SELECT InternetService,
COUNT(*),
SUM(CASE WHEN Churn='Yes' THEN 1 END)
FROM customers
GROUP BY InternetService;

-- Average Tenure
SELECT AVG(tenure)
FROM customers;

-- high Monthly Charge Customers
SELECT *
FROM customers
WHERE MonthlyCharges>80;

-- Top Risk Group
SELECT Contract,
InternetService,
AVG(MonthlyCharges),
SUM(CASE WHEN Churn='Yes' THEN 1 END)
FROM customers
GROUP BY Contract,InternetService;

