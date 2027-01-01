/*
Table: Weather

+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| id            | int     |
| recordDate    | date    |
| temperature   | int     |
+---------------+---------+
id is the column with unique values for this table.
There are no different rows with the same recordDate.
This table contains information about the temperature on a certain day.
 

Write a solution to find all dates' id with higher temperatures compared to its previous calendar dates (yesterday).

Return the result table in any order.

The result format is in the following example.

*/


-- Write your PostgreSQL query statement below (LAG approach)
with prev_temperature_cte as (
    select id, 
    temperature,
    recordDate,
    lag(temperature) over(order by recordDate) as prev_temp,
    lag(recordDate) over(order by recordDate) as prev_date
    from Weather
)

select id
from prev_temperature_cte
where prev_temp < temperature and recordDate - prev_date = 1

-- Self Join approach
SELECT w1.id
FROM Weather w1
JOIN Weather w2
    ON w1.recordDate = w2.recordDate + 1
WHERE w1.temperature > w2.temperature;

