select
    station_id,
    name,
    bikes_available,
    docks_available,
    cast(updated_at as timestamp) as updated_at
from {{ ref('stations') }}
