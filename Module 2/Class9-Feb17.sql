--Activity Part 1:SQL Challenge 
--Return one query that returns for each market segment: how many orders in total, what is the average amount of money customers spent per order, what is the sum of all order totals 

--join the orders and customer tables with left join
--then need to get my aggregations. count the number of order keys, avg the total price for the orders, and the sum of the total prices. 
select c.c_mktsegment,
    count(o_orderkey) as orders_count,
    round(avg(o_totalprice),2) as orders_total_avg,
    sum(o_totalprice) as orders_total_sum
from customer c
left join orders o on c.c_custkey=o.o_custkey
group by c.c_mktsegment;

--Activity Part 2: Cortex Code RFM
--ask cortex code to create RFM metrics and show just 10 rows 

--CREATE OR REPLACE VIEW SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.CUSTOMER_RFM AS
WITH rfm_base AS (
    SELECT 
        c.c_custkey,
        c.c_name,
        DATEDIFF('day', MAX(o.o_orderdate), CURRENT_DATE()) AS recency_days,
        COUNT(o.o_orderkey) AS frequency,
        SUM(o.o_totalprice) AS monetary
    FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.CUSTOMER c
    LEFT JOIN SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.ORDERS o 
        ON c.c_custkey = o.o_custkey
    GROUP BY c.c_custkey, c.c_name
),
rfm_scores AS (
    SELECT 
        c_custkey,
        c_name,
        recency_days,
        frequency,
        monetary,
        NTILE(5) OVER (ORDER BY recency_days DESC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
    FROM rfm_base
)
SELECT 
    c_custkey,
    c_name,
    recency_days,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    r_score + f_score + m_score AS rfm_total_score,
    r_score || f_score || m_score AS rfm_segment
FROM rfm_scores
LIMIT 10;

--This is the view that the professor had already created
select * 
from z_db_instructor1.module2.v_customer_rfm
limit 10;

--Activity Part 3:Subquery 
--having cortex code write a subquery with a from keyword 
SELECT 
    c.c_custkey,
    c.c_name,
    recency.last_order_date,
    recency.recency_days
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.CUSTOMER c
JOIN (
    SELECT 
        o_custkey,
        MAX(o_orderdate) AS last_order_date,
        DATEDIFF('day', MAX(o_orderdate), CURRENT_DATE()) AS recency_days
    FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.ORDERS
    GROUP BY o_custkey
) recency ON c.c_custkey = recency.o_custkey
ORDER BY recency.recency_days ASC
LIMIT 10;

--now doing a subquery with a where in clause
SELECT 
    c_custkey,
    c_name,
    c_mktsegment
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.CUSTOMER
WHERE c_custkey IN (
    SELECT o_custkey
    FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.ORDERS
    WHERE o_orderdate >= DATEADD('year', -1, (SELECT MAX(o_orderdate) FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.ORDERS))
)
LIMIT 10;

--Activity Part 4: Practice CTES 
--having cortex code rewrite an query to include a WITH
WITH recency AS (
    SELECT 
        o_custkey,
        MAX(o_orderdate) AS last_order_date,
        DATEDIFF('day', MAX(o_orderdate), CURRENT_DATE()) AS recency_days
    FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.ORDERS
    GROUP BY o_custkey
)
SELECT 
    c.c_custkey,
    c.c_name,
    recency.last_order_date,
    recency.recency_days
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.CUSTOMER c
JOIN recency ON c.c_custkey = recency.o_custkey
ORDER BY recency.recency_days ASC
LIMIT 10;

--CTE on my own practice 
with cte as (
    select c.c_mktsegment,
        count(o_orderkey) as orders_count,
        round(avg(o_totalprice),2) as orders_total_avg,
        sum(o_totalprice) as orders_total_sum
    from customer c
    left join orders o on c.c_custkey=o.o_custkey
    group by c.c_mktsegment
)
select c_mktsegment,orders_count 
from cte
where orders_count >300000;

--Activity PArt 5:Practice Creating a View 
--save simple CTE as a view to my database 
create or replace view z_db_piranha.public.v_mktsegment_stats as
    select c.c_mktsegment,
            count(o_orderkey) as orders_count,
            round(avg(o_totalprice),2) as orders_total_avg,
            sum(o_totalprice) as orders_total_sum
        from snowflake_sample_data.tpch_sf1.customer c
        left join snowflake_sample_data.tpch_sf1.orders o           on c.c_custkey=o.o_custkey
        group by c.c_mktsegment;
--testing to make sure the view worked by selecting from it 
select *
from z_db_piranha.public.v_mktsegment_stats;
--now selecting the view from the instructor's database
select * 
from z_db_instructor1.module2.v_customer_rfm
limit 10;

--Activity Part 6:Create Table As Select (CTAS)
--turning my view into a table
create or replace table z_db_piranha.public.customer_rfm as
select * 
from z_db_piranha.public.v_mktsegment_stats;

--testing to be sure it worked 
select * 
from z_db_piranha.public.customer_rfm;

--selecting from the instructor view now 
select * from 
z_db_instructor1.module2.customer_rfm;

















