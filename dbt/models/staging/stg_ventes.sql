WITH source AS (
    SELECT * FROM {{ source('raw', 'ventes') }}
)
SELECT
    id,
    code,
    TO_DATE(date_edit, 'YYYYMMDD') AS date_edit,
    factures_id,
    books_id,
    pu,
    qte,
    created_at
FROM source