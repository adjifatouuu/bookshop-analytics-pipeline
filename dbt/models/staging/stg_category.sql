WITH source AS (
    SELECT * FROM {{ source('raw', 'category') }}
)
SELECT * FROM source