-- 1. Retrieve the 20 richest billionaires.
SELECT name,
       rank,
       age,
       country,
       networth_billion,
       industry
FROM Top200RichestPersonintheWorld
order by 5 desc
limit 20;

-- 2. Identify the five youngest billionaires.
select name,
       age,
       country,
       networth_billion,
       industry
from Top200RichestPersonintheWorld
order by age ASC
limit 5;

-- 3. Identify the five youngest billionaires.
SELECT name,
       age,
       country,
       networth_billion,
       industry
FROM Top200RichestPersonintheWorld
ORDER BY age ASC
LIMIT 5;

-- 4. Identify the five most represented countries.
select country,
       count(*) AS billionaire_count
from Top200RichestPersonintheWorld
group by 1
order by 2 DESC
limit 5;

-- 5. Calculate the combined net worth of billionaires from each country.
select country, 
       SUM(networth_billion) as total_networth
from Top200RichestPersonintheWorld
group by country
order by total_networth desc;

-- 6. Identify the five industries with the highest number of billionaires.
select industry,
       count(*) as highest_num_of_billionaires
from Top200RichestPersonintheWorld
group by industry
order by highest_num_of_billionaires desc
limit 5;

-- 7. Find countries with at least five billionaires.
SELECT country,
       COUNT(*) AS billionaire_count
FROM Top200RichestPersonintheWorld
GROUP BY country
HAVING COUNT(*) >= 5
ORDER BY billionaire_count DESC;

-- 8. Calculate the total wealth of billionaires younger than 50.
select SUM(networth_billion) as total_wealth
from Top200RichestPersonintheWorld
where age < 50;

-- 9. Identify billionaires whose net worth exceeds the overall average net worth.
select name,
       age,
       country,
       networth_billion,
       industry
from Top200RichestPersonintheWorld
where networth_billion > ( 
  select AVG(networth_billion)
from Top200RichestPersonintheWorld
);
                       
-- 10. Identify the industry with the highest average net worth.
select industry,
       AVG(networth_billion) as average_networth
from Top200RichestPersonintheWorld
group by industry
order by average_networth DESC
limit 1;