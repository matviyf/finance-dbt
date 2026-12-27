

SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    p.payment_method,
    p.amount
FROM "analytics"."main"."stg_orders" AS o
INNER JOIN "analytics"."main"."stg_payments" AS p
    ON o.order_id = p.order_id