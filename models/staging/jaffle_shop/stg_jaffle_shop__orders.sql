 with source  as (
    select * from {{ source('jaffle_shop', 'orders') }}
 ),
 
 renamed as (   select
        id as order_id,
        user_id as customer_id,
        order_date as order_date,
        lower(status) as status,

    from source --raw.jaffle_shop.customers
    -- For BigQuery users: from dbt-tutorial.jaffle_shop.customers 
 )

 select * from renamed