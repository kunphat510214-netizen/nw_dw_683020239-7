
with dates as (
    select
        unnest(generate_series(
            date '2012-01-01',
            date '2015-12-31',
            interval '1 day'
        ))::date as full_date
)

select
    cast(strftime(full_date, '%Y%m%d') as integer) as date_key,
    full_date,
    extract(year from full_date) as year,
    extract(quarter from full_date) as quarter,
    extract(month from full_date) as month,
    strftime(full_date, '%B') as month_name,
    extract(day from full_date) as day,
    strftime(full_date, '%A') as day_name,
    current_timestamp as insertion_timestamp
from dates
