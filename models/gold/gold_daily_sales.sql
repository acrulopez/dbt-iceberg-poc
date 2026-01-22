select
    transaction_date,
    sum(amount) as total_amount,
    count(id) as transaction_count,
    max(ingestion_ts) as last_ingested_at
from {{ ref('silver_transactions') }}
group by 1
