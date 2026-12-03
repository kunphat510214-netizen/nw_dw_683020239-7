
with employees as (
    select *
    from {{ ref('stg_employees') }}
)

select
    row_number() over (order by employee_id) as employee_key,
    employees.*,
    current_timestamp as insertion_timestamp
from employees
