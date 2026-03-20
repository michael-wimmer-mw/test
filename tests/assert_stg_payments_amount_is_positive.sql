
with payments as (SELECT * FROM {{ ref('stg_payments')}})

SELECT 
    orderid,
    sum(amount) as total_amount
from payments
group by orderid
having total_amount < 0