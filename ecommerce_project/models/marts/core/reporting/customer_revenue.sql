SELECT
customer_id,
SUM(revenue) AS total_revenue,

CASE
    WHEN SUM(revenue) > 10000 THEN 'VIP'
    WHEN SUM(revenue) > 5000 THEN 'Gold'
    ELSE 'Regular'
END AS customer_segment
FROM {{ref('fact_orders')}}
GROUP BY customer_id