{{ config(
    materialized='table',
    engine='MergeTree()',
    order_by='(location_id)'
) }}

SELECT
    location_id,
    borough,
    zone_name,
    service_zone,
    if(service_zone = 'Airports' OR borough = 'EWR', 1, 0) AS je_letiste
FROM {{ ref('stg_taxi_zones') }}
