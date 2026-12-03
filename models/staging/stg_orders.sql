
select
    id as order_id,

    customer_id,
    employee_id,
    shipper_id,

    try_cast(order_date as date) as order_date,

    try_cast(shipped_date as date) as shipped_date,

    try_cast(paid_date as date) as paid_date,

    status_id as order_status_id,

    'current' as source_system

from {{ source('raw', 'orders') }}
