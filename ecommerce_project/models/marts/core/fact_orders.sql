{{config(materialized='incremental')}}

SELECT
    order_id,
    product_id,
    customer_id,
    CAST(order_timestamp as DATE) as order_date,
    quantity,
    unit_price,
    quantity * unit_price as revenue
FROM {{ref('stg_orders')}}

{% if is_incremental() %}

WHERE order_timestamp >
(
    SELECT MAX(order_date)
    FROM {{this}}
)

{% endif %}
