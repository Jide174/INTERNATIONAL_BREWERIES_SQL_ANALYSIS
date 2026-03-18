create table international_breweries(
sales_id int primary key,
sales_rep varchar(50),
emails varchar(50),
brands varchar(50),
plant_cost int,
unit_price int, 
quantity int,
cost decimal(10,2),
profit decimal(10,2),
countries varchar(50),
region varchar(50),
months varchar(50),
years varchar(50)
);

select * from international_breweries;

-- SECTION A (PROFIT ANALYSIS)
-- 1. Within the space of the last three (3) years, what was the profit worth of the breweries, Anglophone 
-- and Francophone territories inclusive? 
SELECT SUM(profit) AS total_profit 
FROM international_breweries;

-- 2. Compare the total profit between these two territories in order for the territory manager, Mr. 
-- Stone to make a strategic decision that will aid profit maximisation in 2020.
SELECT 
CASE 
WHEN countries IN ('Nigeria', 'Ghana') THEN 'Anglophone' 
WHEN countries IN ('Togo', 'Benin', 'Senegal') THEN 'Francophone' 
ELSE 'Other' 
END AS territory, 
SUM(profit) AS total_profit 
FROM international_breweries 
GROUP BY territory 
ORDER BY total_profit DESC;

-- 3. What country generated the highest profit in 2019?
SELECT countries, SUM(profit) AS total_profit 
FROM international_breweries 
WHERE years = '2019' 
GROUP BY countries 
ORDER BY total_profit DESC 
LIMIT 1;

-- 4. Find the year with the highest profit
SELECT years, SUM(profit) AS total_profit 
FROM international_breweries 
GROUP BY years 
ORDER BY total_profit DESC 
LIMIT 1;

-- 5. Which month in the three years was the least profit generated?
SELECT months, SUM(profit) AS total_profit 
FROM international_breweries 
GROUP BY months  
ORDER BY total_profit ASC 
LIMIT 1;

-- 6. What was the minimum profit in the month of December 2018? 
SELECT MIN(profit) AS min_profit_dec_2018 
FROM international_breweries 
WHERE months = 'December' AND years = '2018';

-- 7. Compare the profit for each of the months in 2019
SELECT 
     months, 
     SUM(profit) AS total_profit
FROM international_breweries
WHERE years = '2019'
GROUP BY months
ORDER BY total_profit DESC;

-- 8. Which particular brand generated the highest profit in Senegal?
SELECT
    brands,
    SUM(profit) AS total_profit
FROM international_breweries
WHERE countries = 'Senegal'
GROUP BY brands
ORDER BY total_profit DESC
LIMIT 1;

-- SECTION B (BRAND ANALYSIS )
-- B_1. Within the last two years, the brand manager wants to know the top three brands consumed in the 
-- Francophone countries. 
SELECT  
brands, 
SUM(quantity) AS total_quantity 
FROM international_breweries 
WHERE countries IN ('Togo', 'Benin', 'Senegal') 
AND years IN ('2018', '2019') 
GROUP BY brands 
ORDER BY total_quantity DESC 
LIMIT 3;

-- B_2. Find out the top two choice of consumer brands in Ghana. 
SELECT  
brands, 
SUM(quantity) AS total_quantity 
FROM international_breweries 
WHERE countries = 'Ghana' 
GROUP BY brands 
ORDER BY total_quantity DESC 
LIMIT 2;

-- B_3. Find out the details of beers consumed in the past three (3) years in the most oil reached country 
-- in West Africa.
SELECT 
brands, 
SUM(quantity) AS total_quantity, 
sum(profit) AS total_profit 
FROM international_breweries 
WHERE countries = 'Nigeria'  
AND brands NOT LIKE '%malt%' 
GROUP BY brands 
ORDER BY total_quantity DESC;

-- B_4. Favourites malt brands in  Anglophone region between 2018 and 2019
SELECT 
brands, SUM(quantity) AS total_quantity 
FROM international_breweries  
WHERE countries IN ('Nigeria', 'Ghana') 
AND brands LIKE '%malt%' 
AND years IN ('2018', '2019') 
GROUP BY brands 
ORDER BY total_quantity DESC 
LIMIT 1; 

-- B_5. Which brands sold the highest in 2019 in Nigeria?
SELECT 
brands,  
SUM(quantity) AS total_quantity 
FROM international_breweries 
WHERE countries = 'Nigeria' AND years = '2019' 
GROUP BY brands  
ORDER BY total_quantity DESC 
LIMIT 1;

-- B_6. Favourite brands in South_South region in Nigeria
SELECT  
brands, 
SUM(quantity) AS total_quantity 
FROM international_breweries 
WHERE countries = 'Nigeria' AND years = '2019' 
GROUP BY brands 
ORDER BY total_quantity DESC; 

-- B_7. Level of Beer consumption in Nigeria
SELECT 
SUM(quantity) AS total_beer_quantity 
FROM international_breweries 
WHERE countries = 'Nigeria' AND brands NOT LIKE '%malt%';

-- B_8. Level of consumption of Budweiser in the regions in Nigeria
SELECT  
region, 
SUM(quantity) AS total_quantity 
FROM international_breweries 
WHERE countries = 'Nigeria' AND brands = 'budweriser' 
GROUP BY region 
ORDER BY total_quantity DESC; 

-- B_9. Level of consumption of Budweiser in the regions in Nigeria in 2019
SELECT 
region, 
SUM(quantity) AS total_quantity 
FROM international_breweries 
WHERE countries = 'Nigeria' AND brands = 'budweiser' AND years = '2019' 
GROUP BY region 
ORDER BY total_quantity DESC;

-- SECTION C (COUNTRIES ANALYSIS)
-- C_1. Country with the highest consumption of Beer 
SELECT 
countries, 
SUM(quantity) AS total_beer_quantity 
FROM international_breweries 
WHERE brands NOT LIKE '%malt%' 
GROUP BY countries 
ORDER BY total_beer_quantity DESC 
LIMIT 1;

-- C_2. Highest sales personnel of Budweiser in Senegal
SELECT 
sales_rep, 
SUM(quantity) AS total_quantity 
FROM international_breweries 
WHERE countries = 'Senegal' AND brands = 'budweiser' 
GROUP BY sales_rep  
ORDER BY total_quantity DESC 
LIMIT 1;

-- C_3. Country with the highest profit of the fourth quarter in 2019
SELECT  
countries, 
SUM(profit) AS total_profit 
FROM international_breweries 
WHERE years = '2019' AND months IN ('October', 'Novermber', 'December') 
GROUP BY countries  
ORDER BY total_profit DESC 
LIMIT 1;