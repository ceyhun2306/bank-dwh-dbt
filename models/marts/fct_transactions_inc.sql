{{
  config(
    materialized='incremental',
    unique_key='txn_id',
    incremental_strategy='merge'
  )
}}

select
    txn_id,
    customer_id,
    amount,
    updated_at
from {{ ref('stg_transactions') }}

{% if is_incremental() %}
  where updated_at > (select max(updated_at) from {{ this }})
{% endif %}