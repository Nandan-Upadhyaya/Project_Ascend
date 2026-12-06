/*
Table: Visits

+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| visit_id    | int     |
| customer_id | int     |
+-------------+---------+
visit_id is the column with unique values for this table.
This table contains information about the customers who visited the mall.
 

Table: Transactions

+----------------+---------+
| Column Name    | Type    |
+----------------+---------+
| transaction_id | int     |
| visit_id       | int     |
| amount         | int     |
+----------------+---------+
transaction_id is column with unique values for this table.
This table contains information about the transactions made during the visit_id.
 

Write a solution to find the IDs of the users who visited without making any transactions and the number of times they made these types of visits.

Return the result table sorted in any order.

*/




-- Approach 1: Using LEFT JOIN
select vis.customer_id, count(*) as count_no_trans
from Visits vis
left join Transactions trans on vis.visit_id = trans.visit_id
where trans.transaction_id is null
group by customer_id;

-- Approach 2: Using NOT EXISTS
select vis.customer_id, count(*) as count_no_trans
from Visits vis
where not exists (
    select 1
    from Transactions tr
    where tr.visit_id = vis.visit_id
)
group by vis.customer_id