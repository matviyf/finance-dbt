{{ config(materialized='table') }}

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.signup_date,

    MIN(o.order_date) AS first_order_date,

    MAX(o.order_date) AS most_recent_order_date,

    COUNT(o.order_id) AS number_of_orders,
    
    COALESCE(
        SUM(
            CASE
                WHEN o.status = 'completed' THEN o.amount
                ELSE 0
            END
        ), 0
    )   AS total_lifetime_value

FROM {{ ref('stg_customers') }} AS c
LEFT JOIN {{ ref('fct_orders') }} AS o
    ON c.customer_id = o.customer_id

GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    c.signup_date