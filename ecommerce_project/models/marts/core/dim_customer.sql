SELECT DISTINCT
customer_id,
MAX(country) AS country
FROM {{ref('stg_orders')}}
where customer_id IS NOT NULL
GROUP BY customer_id