{{
    config(
        materialized='incremental',
        unique_key='customer_id',
    )
}}

select
    *,
    current_timestamp() as processed_at
from 
    {{ source('walmart_databricks', 'customers') }}
where 
 

{% if is_incremental() %}
    and updated_timestamp > (select coalesce(max(updated_timestamp), '1900-01-01') from {{ this }})
{% endif %}