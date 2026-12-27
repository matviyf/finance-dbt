
  
  create view "analytics"."main"."stg_payments__dbt_tmp" as (
    

SELECT
    id AS payment_id,
    order_id,
    payment_method,
    

    ROUND(CAST(amount_cents AS NUMERIC) / 100.0, 2)

 AS amount
FROM "analytics"."main"."raw_payments"
  );
