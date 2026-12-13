{{ config(materialized='ephemeral') }}

select *
from {{ ref('stg_btc_outputs') }}
where IS_COINBASE = false