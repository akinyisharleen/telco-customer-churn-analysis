-- Churn Rate

select count(case
		when Churn = 'Yes'then 1 end)as customers_churned,
	count(*) as total_customers,
      round(count(case
			when churn = 'Yes' then 1 end)*100.0/count(*),2)as churn_rate
from customers;

-- Churn Rate By Contract Type

select contract,count(*)total_customers,
		count(case
				when Churn='Yes' then 1 end)churned_customers,
        round(count(case
				when Churn='Yes' then 1 end)*100/count(customerID),2)churn_rate     
from customers
group by Contract;

    -- Monthly Revenue lost due to churn
	
    select round(sum(MonthlyCharges),2)monthly_revenuelost
    from customers
    where Churn= 'Yes'; 
    
    -- Customer Churn Rate By Payment Method
    
    select PaymentMethod,count(*)total_customers,count(case
				when Churn='Yes' then 1 end)churned_customers,
                round(count(case
				when Churn='Yes' then 1 end)*100/count(*),2)churn_rate
	from customers
    group by PaymentMethod
    order by churn_rate desc;
    
    -- FINDINGS:
    -- 1. Electronic Check had the highest customer churn rate
    -- 2.Mailed Check had the second-highest customer churn rate
    -- BUSINESS IMPLICATION:
    -- The company should investigate why customers using these payment methods have higher churn rates and consider targeted retention strategies
    
    -- CHURN BY TENURE BAND
    
    select * from customers;
    select case
			when tenure between 0 and 12 then 'New customers'
            when tenure between 13 and 24 then 'Developing customers'
            when tenure between 25 and 48 then 'Established customers'
            else 'Long term customers' end as Tenure_band,
            count(*)total_customers,
            count(case
				when Churn='Yes' then 1 end)churned_customers,
                round(count(case
				when Churn='Yes' then 1 end)*100/count(customerID),2)churn_rate
			from customers
            group by tenure_band
            order by min(tenure);
            
	-- FINDINGS:
    -- 1.New customers (0-12 months) have the highest churn rate
    -- 2.Long term customers have the lowest churn rate
    -- 3.Churn rate decreases as tenure increases
    -- BUSINESS IMPLICATION:
    -- Retention effort should focus on the first year
    
    -- Monthly Revenue lost By Internet Service
    
    select InternetService,count(case
									when Churn='Yes' then 1 end)churned_customers,
			round(sum(MonthlyCharges),2)monthly_revenue_lost
    from customers
    group by InternetService
    order by monthly_revenue_lost desc;
-- FINDINGS:
-- Fiber optic customers contributed the highest monthly revenue loss(282,287.55)
-- while customers without internet service contributed the lowest(32,085.45)
-- BUSINESS IMPLICATION: 
-- The company should investigate factors driving fiber optic customers churn and consider
-- targeted retention strategies.

-- Average monthly charges by churn status

select case 
		when churn= 'Yes' then 'churned_customers'
        when churn = 'No' then 'retained_customers'
        end as churn_status,
	count(*)total_customers,round(avg(MonthlyCharges),2)average_monthly_charges,
    round(avg(tenure),1)avg_tenure_months
	from customers
    group by churn_status;
    
-- FINDINGS:
-- Churned customers have higher average monthly charges of (74.20) 
-- compared with retained customers (61.14)
-- Churned customers have a shorter average tenure(18months) compared with
-- retained customers (37.7 months)

-- BUSINESS IMPLICATION:
-- Higher monthly charges and shorter customer tenure are associated with customer churn
-- The company should investigate pricing,service value and early customer experience
-- Targeted retention strategies could help reduce early customer churn

-- CHURN REDUCTION SCENARIO MODEL - FINANCIAL INPUTS

-- Business Question:
-- How much monthly revenue could the company retain if it reduced its customer churn rate?

select count(*)total_customers,sum(churn='Yes') churned_customers,
  round(avg(case when churn='yes' then monthlycharges end),2)avg_monthlycharge_churned,
  round(sum(case when churn='yes' then monthlycharges end),2)monthly_revenue_lost
  from customers;
    

    
    
    
    
    
    












