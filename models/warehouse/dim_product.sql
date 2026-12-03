
with products as (
    select *
    from {{ ref('stg_products') }}
)

select
    row_number() over (order by product_id) as product_key,
    products.*,
    current_timestamp as insertion_timestamp
from products
