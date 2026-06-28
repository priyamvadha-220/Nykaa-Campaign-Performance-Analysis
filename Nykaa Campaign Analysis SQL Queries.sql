create database nykaa;

use nykaa;

select * from nykaa_data;

-- 1. Which campaign type gives highest ROI consistently?

select campaign_type, round(avg(ROI), 2) as Average_ROI, round(stddev(ROI), 2) as Consistency_of_ROI
from nykaa_data
group by campaign_type
order by Consistency_of_ROI asc;

-- SEO is the campaign type performing consistently because it has relatively high roi than email and a much better variation of ROI than social media. 

-- 2. Total revenue by campaign type

select campaign_type, sum(revenue) as Total_Revenue from nykaa_data
group by campaign_type
order by Total_Revenue desc;

-- 3. Average ROI by campaign type

select campaign_type, avg(ROI) as Average_ROI from nykaa_data
group by campaign_type
order by Average_ROI desc;

-- 4. Revenue by Customer Segment

select customer_segment, sum(revenue) as Total_Revenue from nykaa_data
group by customer_segment
order by Total_Revenue desc;

-- 5. Conversion Rate by Channel

select channel_used, round((sum(conversions)/sum(clicks))*100,2) as Conversion_Rate from nykaa_data
group by channel_used
order by Conversion_Rate desc;

-- 6. cost vs revenue 

select campaign_type, round(sum(acquisition_cost),2) as Total_Cost, sum(revenue) as Total_Revenue from nykaa_data
group by campaign_type;

-- 7. monthly revenue trend

select month(str_to_date(date, '%d-%m-%Y')) as Month, sum(revenue) as Monthly_Revenue from nykaa_data
group by month
order by Month asc;

-- 8. Inefficient Campaigns (High Cost, Low ROI)

select campaign_id, campaign_type, acquisition_cost, roi from nykaa_data
where acquisition_cost > (select avg(acquisition_cost) as Avg_Cost from nykaa_data)
and roi < (select avg(roi) as Avg_ROI from nykaa_data);

-- 9. High impressions but low conversions

select campaign_id, campaign_type, impressions, conversions from nykaa_data
where impressions > (select avg(impressions) as Avg_Impressions from nykaa_data)
and conversions < (select avg(conversions) as Avg_Conversions from nykaa_data);

-- 10. Which customer segments generates the highest profit?

select customer_segment, round(sum(revenue - acquisition_cost), 0) as Total_Profit from nykaa_data
group by customer_segment
order by Total_Profit desc;

-- 11. Which campaign types have the highest engagement score on average?

select campaign_type, round(avg(engagement_score), 2) as Avg_Engagement_Score from nykaa_data
group by campaign_type
order by Avg_Engagement_Score desc;

