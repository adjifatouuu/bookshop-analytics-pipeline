WITH source AS (
    SELECT * FROM {{ source('raw', 'books') }}
)
SELECT * FROM source