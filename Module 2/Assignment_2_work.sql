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


describe table orders;
select * from orders;

describe table lineitem;
select * from lineitem
limit 5;

describe table nation;
select * from nation
limit 5;


show tables;

select * from part
limit 5;
describe table part;

select * from partsupp
limit 4;
describe table partsupp;

select * from region
limit 3;
describe table region;

select * from supplier 
limit 3;
describe table supplier;

--Average part size by part type
SELECT 
    P_TYPE,
    AVG(P_SIZE) AS avg_part_size
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.PART
GROUP BY P_TYPE
ORDER BY P_TYPE;

select p_type,
    avg(p_size) as avg_part_size
from part


select p_type, 
    avg(p_size) as avg_part_size
from part
where ai_filter(prompt('The part type {0} contains large copper as a material', p_type))
group by p_type;

--Average part size by metal type (3rd word in p_type)
SELECT 
    SPLIT_PART(p_type, ' ', 3) AS metal_type,
    AVG(p_size) AS avg_part_size
FROM part
GROUP BY metal_type
ORDER BY metal_type;

--Average part size by metal type using AI_CLASSIFY
SELECT 
    AI_CLASSIFY(p_type, ['copper', 'tin', 'steel', 'brass', 'nickel']):label::STRING AS metal_type,
    AVG(p_size) AS avg_part_size
FROM part
GROUP BY metal_type
ORDER BY metal_type;

--Manufacturers with the most brands
SELECT 
    p_mfgr,
    COUNT(DISTINCT p_brand) AS brand_count
FROM part
GROUP BY p_mfgr
ORDER BY brand_count DESC;

--Sum of parts by part type for Brand#34
SELECT 
    p_type,
    COUNT(*) AS part_count
FROM part
WHERE p_brand = 'Brand#34'
GROUP BY p_type
ORDER BY part_count DESC;

select 
    p_type,
    COUNT(*) as part_count
from part
where p_brand = 'Brand#34'
group by p_type
order by part_count desc;

select * from partsupp
limit 4;

--Brands, supplier names, and supply costs over $800 grouped by brand
SELECT 
    p.P_BRAND,
    COUNT(DISTINCT s.S_NAME) AS supplier_count,
    SUM(ps.PS_SUPPLYCOST) AS total_supply_cost,
    AVG(ps.PS_SUPPLYCOST) AS avg_supply_cost
FROM PART p
JOIN PARTSUPP ps ON p.P_PARTKEY = ps.PS_PARTKEY
JOIN SUPPLIER s ON ps.PS_SUPPKEY = s.S_SUPPKEY
WHERE ps.PS_SUPPLYCOST > 800
GROUP BY p.P_BRAND
ORDER BY p.P_BRAND;

--Brand with highest total supply cost and its top 5 suppliers
WITH top_brand AS (
    SELECT p.P_BRAND
    FROM PART p
    JOIN PARTSUPP ps ON p.P_PARTKEY = ps.PS_PARTKEY
    WHERE ps.PS_SUPPLYCOST > 800
    GROUP BY p.P_BRAND
    ORDER BY SUM(ps.PS_SUPPLYCOST) DESC
    LIMIT 1
)
SELECT 
    p.P_BRAND,
    s.S_NAME,
    SUM(ps.PS_SUPPLYCOST) AS total_supply_cost
FROM PART p
JOIN PARTSUPP ps ON p.P_PARTKEY = ps.PS_PARTKEY
JOIN SUPPLIER s ON ps.PS_SUPPKEY = s.S_SUPPKEY
WHERE ps.PS_SUPPLYCOST > 800
  AND p.P_BRAND = (SELECT P_BRAND FROM top_brand)
GROUP BY p.P_BRAND, s.S_NAME
ORDER BY total_supply_cost DESC
LIMIT 5;

--Total available quantity of steel items
SELECT SUM(ps.PS_AVAILQTY) AS total_available_qty
FROM PART p
LEFT JOIN PARTSUPP ps ON p.P_PARTKEY = ps.PS_PARTKEY
WHERE p.P_TYPE LIKE '%STEEL%';

--Heatmap: Average supply cost by brand and material type
SELECT 
    p.P_MFGR,
    SPLIT_PART(p.P_TYPE, ' ', 3) AS material_type,
    ROUND(AVG(ps.PS_SUPPLYCOST), 2) AS avg_supply_cost
FROM PART p
LEFT JOIN PARTSUPP ps ON p.P_PARTKEY = ps.PS_PARTKEY
GROUP BY p.P_MFGR, material_type
ORDER BY p.P_MFGR, material_type;

select n.n_name,
r.r_comment,
r.r_name
from nation as n
left join region r on n.n_regionkey=r.r_regionkey
limit 5;

select c.c_acctbal,
    c.c_name,
    o.o_totalprice
from customer as c 
inner join orders o on c.c_custkey=o.o_custkey
limit 4;














