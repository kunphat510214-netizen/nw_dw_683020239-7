
with shippers as (
    select
        row_number() over (order by shipper_id) as shipper_key,
        shipper_id,
        shipper_company,
        current_timestamp as insertion_timestamp
    from {{ ref('stg_shippers') }}
),

unknown_shipper as (
    select
        0 as shipper_key,
        null as shipper_id,
        'Unknown' as shipper_company,
        current_timestamp as insertion_timestamp
)

select * from unknown_shipper

union all

select * from shippers
