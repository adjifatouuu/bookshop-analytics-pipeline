
  
    

create or replace transient table BOOKSHOP.STAGGING.stg_ventes
    
    
    
    as (WITH source AS (
    SELECT * FROM BOOKSHOP.RAW.ventes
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
    )
;


  