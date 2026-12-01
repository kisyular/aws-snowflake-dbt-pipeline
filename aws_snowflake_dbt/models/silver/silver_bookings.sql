{{ config(materialized="incremental", unique_key="booking_id") }}

select
    booking_id,
    listing_id,
    booking_date,
    nights_booked,
    booking_amount,
    -- using macro to multiply two numbers and round the result to the specified
    -- precision
    {{ multiply("nights_booked", "booking_amount", 2) }} as total_amount,
    service_fee,
    cleaning_fee,
    -- using macro to convert to uppercase
    {{ upper_case("booking_status") }} as booking_status,
    created_at
from {{ ref("bronze_bookings") }}

{% if is_incremental() %}
    where created_at >= (select coalesce(max(created_at), '1900-01-01') from {{ this }})
{% endif %}

-- bronze keeps every version of a record; silver keeps the latest per key
qualify row_number() over (partition by booking_id order by created_at desc) = 1
