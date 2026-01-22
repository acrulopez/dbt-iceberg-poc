{{ config(
    materialized='incremental',
    unique_key='id',
    incremental_strategy='merge',
    catalog_name='iceberg_catalog'
) }}

with source_data as (
    select * from {{ ref('bronze_transactions') }}
),

deduplicated as (
    select *
    from (
        select 
            *,
            row_number() over (partition by id order by transaction_date desc) as rn
        from source_data
    )
    where rn = 1
)

select
    id,
    amount,
    transaction_date,
    ingestion_ts
from deduplicated
