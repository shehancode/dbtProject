SELECT
    InvoiceNo      AS order_id,
    StockCode      AS product_id,
    Description    AS product_name,
    Quantity       AS quantity,
    InvoiceDate    AS order_timestamp,
    CustomerID     AS customer_id,
    Country        AS country,
    UnitPrice      AS unit_price
FROM {{source('ecommerce', 'raw_orders')}}
WHERE Quantity > 0
  AND UnitPrice > 0
  AND CustomerID IS NOT NULL