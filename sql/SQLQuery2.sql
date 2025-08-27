

select * from stg_churn

-- Total Gender Count and Percentage
select Gender,count(Gender) as TotalCount,
count(gender)*100.0/(select count(*) from stg_churn) as percentage
from stg_churn
group by gender 


--Total yearly contract
select [Contract], count([Contract]) as Totalcount,
count([Contract])*100/(select count(*) from stg_churn) as percentage
from stg_churn
group by [Contract]

--Customer Status    
select customer_status, count(customer_status) as totalCount,
sum(total_revenue) as totalRev,
sum(total_revenue)/(select sum(total_revenue) from stg_churn) * 100 as revPercentage
from stg_churn
group by customer_status


-- State Count
select State, count(state) as totalCount,
count(state)*100.0/(select count(*) from stg_churn) as percen
from stg_churn
group by State
order by percen desc

select distinct Internet_Type from stg_churn