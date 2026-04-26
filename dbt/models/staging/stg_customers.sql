WITH source AS (
    SELECT * FROM {{ source('raw', 'customers') }}
)
SELECT * FROM source