

SELECT
    id AS customer_id,
    first_name,
    last_name,
    email,
    CAST(signup_date AS DATE) AS signup_date
FROM "analytics"."main"."raw_customers"