
  
  create view "analytics"."main"."stg_orders__dbt_tmp" as (
    

SELECT
    id AS order_id,
    user_id AS customer_id,
    CAST(order_date AS TIMESTAMP) AS order_date,
    status

FROM "analytics"."main"."raw_orders"
  );
