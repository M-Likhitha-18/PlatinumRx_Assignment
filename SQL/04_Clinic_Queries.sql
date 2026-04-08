-- Q1: Revenue by sales channel
SELECT sales_channel,
SUM(amount) AS revenue
FROM clinic_sales
GROUP BY sales_channel;


-- Q2: Top 10 customers
SELECT uid,
SUM(amount) AS total_spent
FROM clinic_sales
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;


-- Q3: Month-wise revenue, expense, profit
SELECT 
strftime('%m', cs.datetime) AS month,
SUM(cs.amount) AS revenue,
SUM(e.amount) AS expense,
SUM(cs.amount) - SUM(e.amount) AS profit
FROM clinic_sales cs
LEFT JOIN expenses e ON cs.cid = e.cid
GROUP BY month;


-- Q4: Most profitable clinic per city
SELECT city, cid, MAX(profit)
FROM (
    SELECT c.city, cs.cid,
    SUM(cs.amount) - SUM(e.amount) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid
    GROUP BY c.city, cs.cid
)
GROUP BY city;


-- Q5: Second least profitable clinic per state
SELECT state, cid, profit FROM (
    SELECT c.state, cs.cid,
    SUM(cs.amount) - SUM(e.amount) AS profit,
    DENSE_RANK() OVER (PARTITION BY c.state ORDER BY SUM(cs.amount) - SUM(e.amount)) AS rnk
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid
    GROUP BY c.state, cs.cid
)
WHERE rnk = 2;