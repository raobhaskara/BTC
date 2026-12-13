{{ config(
    materialized='incremental',
    incremental_strategy='append'
) }}

with flattened_outputs as (
    select
        btc.HASH_KEY,
        btc.BLOCK_NUMBER,
        btc.BLOCK_TIMESTAMP,
        btc.IS_COINBASE,
        outputs_flat.value:address::string as OUTPUT_ADDRESS,
        outputs_flat.value:value::float as OUTPUT_VALUE
    from {{ ref('stg_btc') }} as btc,
    lateral flatten(input => btc.OUTPUTS) as outputs_flat
    where outputs_flat.value:address::string is not null

    {% if is_incremental() %}
    and btc.BLOCK_TIMESTAMP > (
        select max(BLOCK_TIMESTAMP)
        from {{ this }}
    )
    {% endif %}
)

select *
from flattened_outputs
