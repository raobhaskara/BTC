select count(*) as row_count
from {{ ref('stg_btc') }}
having count(*) <= 100
