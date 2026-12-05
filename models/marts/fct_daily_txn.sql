select
    t.customer_id,
    c.full_name,
    t.txn_date,
    count(*)      as txn_count,
    sum(t.amount) as total_amount
from {{ ref('stg_transactions') }} t
join {{ ref('stg_customers') }} c
  on t.customer_id = c.customer_id
where t.status = 'POSTED'
group by 1, 2, 3