
with customers as (
    select *
    from {{ ref('stg_customers') }}
)

select
    row_number() over (order by customer_id) as customer_key,
    customers.*,
    current_timestamp as insertion_timestamp
from customers
