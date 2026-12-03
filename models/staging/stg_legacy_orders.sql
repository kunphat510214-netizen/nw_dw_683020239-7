
select
    'legacy' as source_system,

    id as order_id,
    customer_id,
    employee_id,
    shipper_id,

    cast(
        coalesce(
            try_strptime(cast(order_date as varchar), '%m/%d/%Y %H:%M:%S'),
            try_strptime(cast(order_date as varchar), '%m/%d/%Y'),
            try_strptime(cast(order_date as varchar), '%Y-%m-%d %H:%M:%S'),
            try_strptime(cast(order_date as varchar), '%Y-%m-%d')
        ) as date
    ) as order_date,

    cast(
        coalesce(
            try_strptime(cast(shipped_date as varchar), '%m/%d/%Y %H:%M:%S'),
            try_strptime(cast(shipped_date as varchar), '%m/%d/%Y'),
            try_strptime(cast(shipped_date as varchar), '%Y-%m-%d %H:%M:%S'),
            try_strptime(cast(shipped_date as varchar), '%Y-%m-%d')
        ) as date
    ) as shipped_date,

    status_id as order_status_id,

    cast(
        coalesce(
            try_strptime(cast(paid_date as varchar), '%m/%d/%Y %H:%M:%S'),
            try_strptime(cast(paid_date as varchar), '%m/%d/%Y'),
            try_strptime(cast(paid_date as varchar), '%Y-%m-%d %H:%M:%S'),
            try_strptime(cast(paid_date as varchar), '%Y-%m-%d')
        ) as date
    ) as paid_date

from {{ source('raw', 'orders') }}
