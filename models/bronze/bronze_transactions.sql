{{ config(
    materialized='table',
    catalog_name='iceberg_catalog'
) }}

select
    id,
    amount,
    cast(transaction_date as date) as transaction_date,
    current_timestamp() as ingestion_ts
from {{ source('bronze', 'ext_transactions') }}
