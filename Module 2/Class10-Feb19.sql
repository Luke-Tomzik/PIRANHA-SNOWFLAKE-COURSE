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


