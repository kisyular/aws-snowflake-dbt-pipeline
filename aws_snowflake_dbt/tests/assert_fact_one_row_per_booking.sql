-- fact must keep exactly one row per booking; a fan-out in a dimension join breaks this
select booking_id, count(*) as row_count
from {{ ref('fact') }}
group by booking_id
having count(*) > 1
