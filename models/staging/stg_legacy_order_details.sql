
select
    * exclude (id, discount, date_allocated),

    id as order_detail_id,

    try_cast(discount as decimal(10,2)) as discount,

    try_cast(date_allocated as date) as date_allocated,

    'legacy' as source_system

from {{ source('raw', 'legacy_order_details') }}
