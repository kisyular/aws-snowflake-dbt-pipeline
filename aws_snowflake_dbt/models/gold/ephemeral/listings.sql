{{
    config(
        materialized="ephemeral",
    )
}}

with
    listings as (
        -- obt has one row per booking; a dimension needs one row per key
        select distinct
            listing_id,
            property_type,
            room_type,
            city,
            country,
            price_per_night_tag,
            listing_created_at
        from {{ ref("obt") }}
    )
select *
from listings
