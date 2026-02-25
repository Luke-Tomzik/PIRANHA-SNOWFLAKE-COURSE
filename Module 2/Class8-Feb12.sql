--SQL challenge 
--practice where clauses 
--customer where key=6009 and mktsegment=automobile 
select * 
from customer 
where c_custkey=6009;

select * from customer 
where c_mktsegment='AUTOMOBILE';

--orders where orderdata>1998-08-01 and where orderdate is between 1998-07-01 and 1998-08-01

select * from orders 
where o_orderdate > '1998-08-01';

select * from orders
where o_orderdate between '1998-07-01' and '1998-08-01'
--could also do count(*) to get the number of rows 
--getting random sample to contrast to limit
select * 
from orders sample(20 rows);
select * 
from orders limit 20;

--Activity Part 1:Inner Join 
--joining the customer and orders based on the cust key to get the orders from these three customers
select * 
from customer as c
inner join orders o on c.c_custkey=o.o_custkey
where c.c_custkey in (1,2,3)
order by c_custkey;
--now demonstrating a left join to see customer 3
--left join returns all the customers even with null customers 
select * 
from customer as c
left join orders o on c.c_custkey=o.o_custkey
where c.c_custkey in (1,2,3)
order by c_custkey;

--Activity Part 2
--for this we are practicing aggregate functions. in this casue we are using count to get the numbers of orders 

select c.c_custkey,
    count(o.o_custkey) as orders_count
from customer as c
left join orders o on c.c_custkey=o.o_custkey
where c.c_custkey in (1,2,3)
group by (c.c_custkey)
order by c_custkey;

--these are just some of the different queries that were shown in class
--using the inner join does not give us the count of customers without orders
select c.c_custkey,
    count(o.o_custkey) as orders_count
from customer as c
inner join orders o on c.c_custkey=o.o_custkey
where c.c_custkey in (1,2,3)
group by (c.c_custkey)
order by c_custkey;

--this just gives the the number of rows, not the number of orders. This is because I used count(*)
select c.c_custkey,
    count(*) as orders_count
from customer as c
left join orders o on c.c_custkey=o.o_custkey
where c.c_custkey in (1,2,3)
group by (c.c_custkey)
order by c_custkey;

--limit instead of where 
--this returns the first 10 rows
select c.c_custkey,
    count(*) as orders_count
from customer as c
left join orders o on c.c_custkey=o.o_custkey
--where c.c_custkey in (1,2,3)
group by (c.c_custkey)
order by c_custkey
limit 10;

--Activity Part 3 a
--finding 10 customers with most orders. Accomplish this by getting rid of the where in our statement and adding the order by orders count
select c.c_custkey,
    count(o.o_custkey) as orders_count
from customer as c
left join orders o on c.c_custkey=o.o_custkey
--where c.c_custkey in (1,2,3)
group by c.c_custkey
order by orders_count desc
limit 10;

--now getting it in ascending order
--this gives the customers that have not ordered anything since they have 0 orders
select c.c_custkey,
    count(o.o_custkey) as orders_count
from customer as c
left join orders o on c.c_custkey=o.o_custkey
--where c.c_custkey in (1,2,3)
group by c.c_custkey
order by orders_count asc
limit 10;

--Activity part 3b
--practicing HAVING function. This puts a condition on our aggregation. "Essentially a WHERE for our aggregation." We used this to find our customers that do not have orders 
select c.c_custkey,
    count(o.o_custkey) as orders_count
from customer as c
left join orders o on c.c_custkey=o.o_custkey
--where c.c_custkey in (1,2,3)
group by c.c_custkey
having orders_count=0
order by orders_count asc;

--finding more than 35 orders or more 
select c.c_custkey,
    count(o.o_custkey) as orders_count
from customer as c
left join orders o on c.c_custkey=o.o_custkey
--where c.c_custkey in (1,2,3)
group by c.c_custkey
having orders_count>35
order by orders_count asc;

--Activity Part 4: Cortex Code 
--Going to use cortex code to write some of the code for us 

--Orders with more than 5 line items
SELECT 
    l_orderkey,
    COUNT(*) AS line_item_count
FROM lineitem
GROUP BY l_orderkey
HAVING line_item_count > 5
ORDER BY line_item_count DESC;

--How many orders for each line item count
SELECT 
    line_item_count,
    COUNT(*) AS order_count
FROM (
    SELECT l_orderkey, COUNT(*) AS line_item_count
    FROM lineitem
    GROUP BY l_orderkey
)
GROUP BY line_item_count
ORDER BY line_item_count;













