select
    txn_id,
    customer_id,
    cast(txn_ts as timestamp)     as txn_ts,
    cast(txn_ts as date)          as txn_date,
    amount,
    upper(currency_code)          as currency,
    status,
    cast(updated_at as timestamp) as updated_at
from {{ source('core_banking', 'raw_transactions') }}