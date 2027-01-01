 with source  as (
    select * from {{ source('jaffle_shop', 'customers') }}
 ),
 
 renamed as (   select
        id as customer_id,
        first_name ||' '|| last_name as customer

    from source --raw.jaffle_shop.customers
    -- For BigQuery users: from dbt-tutorial.jaffle_shop.customers 
 )

 select * from renamed