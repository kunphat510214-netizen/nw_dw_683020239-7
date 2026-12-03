select
    id as product_id,

    split(cast(supplier_ids as varchar), ';')[1]::integer
       as supplier_id,

    cast(discontinued as boolean) as discontinued,

    case
        when category = 'Dairy' then 'Dairy Products'
        else category
    end as category
from {{ source('raw', 'products') }}