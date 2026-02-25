--Activity Part 1:SQL Challenge 
--How many customers per RFM segment? Query the insturctor customer RMF table. Count how many customers are in each RFM group

--selecting rfm segment and counting customer keys then grouping by rfm segment
select rfm_segment,
    count(c_custkey) as customer_count
from customer_rfm
group by RFM_SEGMENT
order by rfm_segment;

--Activity Part 2
--using case statement to create column where we classify high or low risk 
select c_custkey,
    rfm_segment,
    case
        when rfm_segment <250 then 'High Risk'
        when rfm_segment >=250 then 'low risk'
        end as churn_risk
from customer_rfm
order by rfm_segment desc
limit 10;

--Activity Part 2
--practicing cte using a with statemnt
with cte as (
    select c_custkey,
        rfm_segment,
        case
            when rfm_segment <250 then 'High Risk'
            when rfm_segment >=250 then 'low risk'
            end as churn_risk
    from customer_rfm
    order by rfm_segment desc
    )
select churn_risk,
    count(c_custkey)
from cte
group by churn_risk;

--Activity Part 3 (Using the registered model)
select 
rfm_churn_predictor2!predict(3,2,1);
--getting the probability
select
rfm_churn_predictor2!predict_proba(3,2,1);

--Activity Part 4
select * 
from churn_predictions
limit 10;

--RFM Scores with Churn Predictions grouped by RFM Total Score
SELECT 
    r.RFM_TOTAL_SCORE,
    COUNT(r.C_CUSTKEY) AS customer_count,
    SUM(c.PREDICTED_CHURN) AS predicted_churn_count,
    SUM(c.CHURNED) AS actual_churn_count
FROM Z_DB_INSTRUCTOR1.MODULE2.CUSTOMER_RFM r
JOIN Z_DB_INSTRUCTOR1.MODULE2.CHURN_PREDICTIONS c
    ON r.C_CUSTKEY = c.C_CUSTKEY
GROUP BY r.RFM_TOTAL_SCORE
ORDER BY r.RFM_TOTAL_SCORE;

--Heatmap: Recency vs Frequency with Churn Rate
SELECT 
    r.RECENCY_SCORE,
    r.FREQUENCY_SCORE,
    COUNT(r.C_CUSTKEY) AS customer_count,
    AVG(c.CHURNED) AS churn_rate,
    AVG(r.MONETARY) AS avg_spend
FROM Z_DB_INSTRUCTOR1.MODULE2.CUSTOMER_RFM r
JOIN Z_DB_INSTRUCTOR1.MODULE2.CHURN_PREDICTIONS c
    ON r.C_CUSTKEY = c.C_CUSTKEY
GROUP BY r.RECENCY_SCORE, r.FREQUENCY_SCORE
ORDER BY r.RECENCY_SCORE, r.FREQUENCY_SCORE;

--Line Graph: RFM Total Score vs Items Per Order
SELECT 
    r.RFM_TOTAL_SCORE,
    AVG(c.ITEMS_PER_ORDER) AS avg_items_per_order
FROM Z_DB_INSTRUCTOR1.MODULE2.CUSTOMER_RFM r
JOIN Z_DB_INSTRUCTOR1.MODULE2.CHURN_PREDICTIONS c
    ON r.C_CUSTKEY = c.C_CUSTKEY
GROUP BY r.RFM_TOTAL_SCORE
ORDER BY r.RFM_TOTAL_SCORE;

