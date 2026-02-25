--Class 7 Class Activity part 1 
--looking at the tables 
show tables;
--describing one table 
describe table customer;
--looking at the data
select * from customer 
limit 10;
--getting my count
select count(*)
from customer;

--doing orders now with the same sequence 
describe table orders;

select * from orders 
limit 10;

select count (*) 
from orders;
--same sequence for line item 
describe table lineitem;

select* from lineitem
limit 10;

select count(*) from lineitem;

--Activity Part 3a
--looking at customer table 
select c_custkey,
    c_acctbal,
    c_mktsegment
    from customer
    limit 5;

--doing summary statistics on the columns. Doing the min, max, and average. Also finding how much we have missing.
select min(c_acctbal) as min_act_bal,
max(c_acctbal),
avg(c_acctbal),
count(*)-count(c_acctbal) as missing
from customer;

--Looking at the market segment. Want to find what market segments are in the database. Using the distinct funtion to do this
 select c_custkey,
    c_mktsegment
from customer
limit 5;

select distinct c_mktsegment
from customer;

--Activity Part 3b Writing a query by using the agent 

-- Data Profile for CUSTOMER Table
-- Numerical columns: C_CUSTKEY, C_NATIONKEY, C_ACCTBAL
SELECT 
    'C_CUSTKEY' AS column_name,
    COUNT(*) AS n,
    ROUND(100.0 * SUM(CASE WHEN C_CUSTKEY IS NULL THEN 1 ELSE 0 END) / COUNT(*), 2) AS missing_pct,
    MIN(C_CUSTKEY) AS min_val,
    MAX(C_CUSTKEY) AS max_val,
    ROUND(AVG(C_CUSTKEY), 2) AS avg_val
FROM CUSTOMER
UNION ALL
SELECT 
    'C_NATIONKEY',
    COUNT(*),
    ROUND(100.0 * SUM(CASE WHEN C_NATIONKEY IS NULL THEN 1 ELSE 0 END) / COUNT(*), 2),
    MIN(C_NATIONKEY),
    MAX(C_NATIONKEY),
    ROUND(AVG(C_NATIONKEY), 2)
FROM CUSTOMER
UNION ALL
SELECT 
    'C_ACCTBAL',
    COUNT(*),
    ROUND(100.0 * SUM(CASE WHEN C_ACCTBAL IS NULL THEN 1 ELSE 0 END) / COUNT(*), 2),
    MIN(C_ACCTBAL),
    MAX(C_ACCTBAL),
    ROUND(AVG(C_ACCTBAL), 2)
FROM CUSTOMER;

-- Categorical columns: C_MKTSEGMENT (counts, percentages, missing)
SELECT 
    C_MKTSEGMENT AS category,
    COUNT(*) AS count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 2) AS percentage,
    ROUND(100.0 * SUM(CASE WHEN C_MKTSEGMENT IS NULL THEN 1 ELSE 0 END) OVER() / COUNT(*) OVER(), 2) AS missing_pct
FROM CUSTOMER
GROUP BY C_MKTSEGMENT
ORDER BY count DESC;

-- Categorical: C_NAME (top 10 + summary)
SELECT 
    'C_NAME' AS column_name,
    COUNT(DISTINCT C_NAME) AS unique_values,
    COUNT(*) AS n,
    ROUND(100.0 * SUM(CASE WHEN C_NAME IS NULL THEN 1 ELSE 0 END) / COUNT(*), 2) AS missing_pct
FROM CUSTOMER;

-- Categorical: C_ADDRESS (summary)
SELECT 
    'C_ADDRESS' AS column_name,
    COUNT(DISTINCT C_ADDRESS) AS unique_values,
    COUNT(*) AS n,
    ROUND(100.0 * SUM(CASE WHEN C_ADDRESS IS NULL THEN 1 ELSE 0 END) / COUNT(*), 2) AS missing_pct
FROM CUSTOMER;

-- Categorical: C_PHONE (summary)
SELECT 
    'C_PHONE' AS column_name,
    COUNT(DISTINCT C_PHONE) AS unique_values,
    COUNT(*) AS n,
    ROUND(100.0 * SUM(CASE WHEN C_PHONE IS NULL THEN 1 ELSE 0 END) / COUNT(*), 2) AS missing_pct
FROM CUSTOMER;

-- Categorical: C_COMMENT (summary)
SELECT 
    'C_COMMENT' AS column_name,
    COUNT(DISTINCT C_COMMENT) AS unique_values,
    COUNT(*) AS n,
    ROUND(100.0 * SUM(CASE WHEN C_COMMENT IS NULL THEN 1 ELSE 0 END) / COUNT(*), 2) AS missing_pct
FROM CUSTOMER;

