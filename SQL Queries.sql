create database global_ads;
use global_ads;

create table ads_data(`Date` date,
Platform varchar(50),
Campaign_Type varchar(50),
Industry varchar(50),
Country varchar(50),
Impressions int,
Clicks int,
CTR decimal(5,4),
CPC decimal(10,2),
Ad_Spend decimal(12,2),
Conversions int,
CPA decimal(10,2),
Revenue decimal(12,2),
ROAS decimal(10,2),
Profit decimal(12,2),
Conversion_Rate decimal(5,4),
AOV decimal(10,2),
ROAS_Status varchar(20));

# Basic Data Validation
select count(*) as Total_Records from ads_data;

select min(Date) as Start_Date,max(Date) as End_Date from ads_data;

select distinct Platform from ads_data;
select distinct Campaign_Type from ads_data;
select distinct Industry from ads_data;
select distinct Country from ads_data;

# Overall Business Performance
select
sum(Impressions) as Total_Impressions,
sum(Clicks) as Total_Clicks,
round(sum(Clicks)/sum(Impressions)*100,2) as CTR_Percentage,
sum(Ad_Spend) as Total_Spend,
sum(Conversions) as Total_Conversions,
round(sum(Ad_Spend)/sum(Conversions),2) as CPA,
sum(Revenue) as Total_Revenue,
round(sum(Revenue)/sum(Ad_Spend),2) as Overall_ROAS
from ads_data;

# Platform Performance
select Platform,
sum(Ad_Spend) as Spend,
sum(Revenue) as Revenue,
sum(Conversions) as Conversions,
round(sum(Revenue)/sum(Ad_Spend),2) as ROAS,
round(sum(Ad_Spend)/sum(Conversions),2) as CPA
from ads_data
group by Platform
order by ROAS desc;

# Campaign Type Performance
select Campaign_Type,
sum(Ad_Spend) as Spend,
sum(Revenue) as Revenue,
sum(Clicks) as Clicks,
sum(Impressions) as Impressions,
round(sum(Clicks)/sum(Impressions)*100,2) as CTR_Percentage,
round(sum(Revenue)/sum(Ad_Spend),2) as ROAS
from ads_data
group by Campaign_Type
order by ROAS desc;

# Industry Performance
select Industry,
sum(Ad_Spend) as Spend,
sum(Revenue) as Revenue,
round(sum(Revenue)-sum(Ad_Spend),2) as Net_Profit,
round(sum(Revenue)/sum(Ad_Spend),2) as ROAS
from ads_data
group by Industry
order by Revenue desc;

# Country-Wise Profitability
select Country,
sum(Ad_Spend) as Spend,
sum(Revenue) as Revenue,
round(sum(Revenue)/sum(Ad_Spend),2) as ROAS
from ads_data
group by Country
order by ROAS desc;

# Monthly Performance
select date_format(Date,'%Y-%m') as Month,
sum(Ad_Spend) as Spend,
sum(Revenue) as Revenue,
round(sum(Revenue)/sum(Ad_Spend),2) as ROAS
from ads_data
group by Month
order by Month;

# Top 10 High-Performing Segments
select Platform, Country, Campaign_Type,
sum(Ad_Spend) as Spend,
sum(Revenue) as Revenue,
round(sum(Revenue)/sum(Ad_Spend),2) as ROAS
from ads_data
group by Platform, Country, Campaign_Type
order by ROAS desc
limit 10;

# Highest Revenue Camapigns
select Platform, Campaign_Type, Industry, Country,
sum(Revenue) as Revenue
from ads_data
group by Platform, Campaign_Type, Industry, Country
order by Revenue desc
limit 10;

# Highest Ad-Spend
select Platform, Campaign_Type, Industry, Country,
sum(Ad_Spend) as Spend
from ads_data
group by Platform, Campaign_Type, Industry, Country
order by Spend desc
limit 10;

# Platform + Campaign Matrix Combination
select Platform, Campaign_Type,
sum(Ad_Spend) as Spend,
sum(Revenue) as Revenue,
round(sum(Revenue)/sum(Ad_Spend),2) as ROAS
from ads_data
group by Platform, Campaign_Type
order by ROAS desc;


