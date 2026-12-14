WITH BASE AS 
( 
    SELECT * FROM {{ ref('whale_alerts') }} LIMIT 10
)
select * from BASE