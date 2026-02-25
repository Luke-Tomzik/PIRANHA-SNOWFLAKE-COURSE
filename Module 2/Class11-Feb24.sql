--Activity Part 1:SQL Challenge 
--Use a case statement to create 5RFM segments rather than just 2 like we did last time 
--used sample to get 1% random sample from the table
select c_custkey,
    rfm_segment,
case 
    when rfm_segment between 100 and 199 then 'segment 1'
    when rfm_segment between 200 and 299 then 'segment 2'
    when rfm_segment between 300 and 399 then 'segment 3'
    when rfm_segment between 400 and 499 then 'segment 4'
    when rfm_segment between 500 and 599 then 'segment 5'
end as condensed_segment
    from customer_rfm sample (1);

    --same query, just segmenting particular ones instead of a range
    select c_custkey,
    rfm_segment,
case 
    when rfm_segment in(111, 125, 123) then 'segment 1'
    when rfm_segment between 200 and 299 then 'segment 2'
    when rfm_segment between 300 and 399 then 'segment 3'
    when rfm_segment between 400 and 499 then 'segment 4'
    when rfm_segment between 500 and 599 then 'segment 5'
    else 'other'
end as condensed_segment
    from customer_rfm sample (1);

--Activity Part 2:Cluster EDA 

--looking at what's in the table. Using sample to get 1% of the sample 
select * 
from churned_customer_clusters
sample(1);

--find count of number of customers in table 
select count(*) 
from churned_customer_clusters;

--seeing what types of clusters there are 
select distinct cluster 
from churned_customer_clusters
order by cluster;

--get count per cluster
select cluster,
    count(c_custkey) as customer_count
from churned_customer_clusters
group by cluster 
order by cluster;

--Activity Part 3a
--going to try window functions on total spend 
--looking at the data and getting average total spend per cluster
--over is the window command. Used round to get 2 decimal places
--aggregate window function
select c_custkey,
    cluster,
total_spend,
    round(avg(total_spend) over(partition by cluster),2) as avg_per_cluster,
    --getting the differnce of the spend vs the average
    total_spend-avg_per_cluster as 
    cust_diff_from_cluster_avg
from churned_customer_clusters
    where cluster=3
order by cluster
limit 10;

--value window function 
select c_custkey,
    cluster,
    total_spend,
    last_value(total_spend) over(partition by cluster order by total_spend)
from churned_customer_clusters
--where cluster=3
order by cluster
limit 10;

--Rank window function 
select c_custkey,
    cluster,
    total_spend,
    rank() over(partition by cluster order by total_spend desc) as customer_rank
from churned_customer_clusters
where cluster=1
order by cluster, customer_rank
limit 10;

--percentile window function 
select c_custkey,
    cluster,
    total_spend,
    ntile(5) over(partition by cluster order by total_spend) as customer_ntile
from churned_customer_clusters
where cluster=1
order by cluster, customer_ntile
limit 10;

--Part 3b Doing the same queries with spend ratio instead of total spend

select c_custkey,
    cluster,
spend_ratio,
    round(avg(spend_ratio) over(partition by cluster),2) as spend_ratio_per_cluster,
    --getting the differnce of the spend vs the average
    spend_ratio-spend_ratio_per_cluster as 
    cust_diff_from_cluster_avg
from churned_customer_clusters
    where cluster=3
order by cluster
limit 10;

select c_custkey,
    cluster,
    spend_ratio,
    rank() over(partition by cluster order by spend_ratio desc) as customer_rank
from churned_customer_clusters
where cluster=1
order by cluster, customer_rank
limit 10;

select c_custkey,
    cluster,
    spend_ratio,
    last_value(spend_ratio) over(partition by cluster order by spend_ratio)
from churned_customer_clusters
--where cluster=3
order by cluster
limit 10;

--Part 3C have cortex code write window functions 
--Write the SQL using window functions to describe each of the 4 clusters for each customer and reuturn 1 sample customer for each cluster. Include the customer difference from the average

--Enhanced: 1 sample customer per cluster with differences from cluster averages
SELECT 
    c_custkey,
    cluster,
    total_spend,
    ROUND(AVG(total_spend) OVER (PARTITION BY cluster), 2) AS cluster_avg_spend,
    ROUND(total_spend - AVG(total_spend) OVER (PARTITION BY cluster), 2) AS spend_diff_from_avg,
    orders_per_year,
    ROUND(AVG(orders_per_year) OVER (PARTITION BY cluster), 2) AS cluster_avg_orders,
    ROUND(orders_per_year - AVG(orders_per_year) OVER (PARTITION BY cluster), 2) AS orders_diff_from_avg,
    avg_order_value,
    ROUND(AVG(avg_order_value) OVER (PARTITION BY cluster), 2) AS cluster_avg_aov,
    ROUND(avg_order_value - AVG(avg_order_value) OVER (PARTITION BY cluster), 2) AS aov_diff_from_avg,
    return_rate,
    ROUND(AVG(return_rate) OVER (PARTITION BY cluster), 4) AS cluster_avg_return_rate,
    ROUND(return_rate - AVG(return_rate) OVER (PARTITION BY cluster), 4) AS return_diff_from_avg
FROM churned_customer_clusters
QUALIFY ROW_NUMBER() OVER (PARTITION BY cluster ORDER BY c_custkey) = 1
ORDER BY cluster;




