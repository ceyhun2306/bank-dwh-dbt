select
    customer_id,
    full_name,
    city,
    cast(created_at as date) as created_date
from {{ source('core_banking', 'raw_customers') }}