{{
    config(
        materialized="ephemeral",
    )
}}

with
    hosts as (
        -- obt has one row per booking; a dimension needs one row per key
        select distinct
            host_id,
            host_name,
            host_since,
            is_superhost,
            response_rate_quality,
            host_created_at
        from {{ ref("obt") }}
    )
select *
from hosts
