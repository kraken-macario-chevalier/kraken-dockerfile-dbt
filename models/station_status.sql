select
    station_id,
    name,
    bikes_available,
    docks_available,
    case
        when bikes_available = 0 then 'empty'
        when docks_available = 0 then 'full'
        else 'ok'
    end as status,
    round(
        bikes_available * 1.0 / (bikes_available + docks_available), 2
    ) as fill_rate
from {{ ref('stg_stations') }}
where bikes_available + docks_available > 0
