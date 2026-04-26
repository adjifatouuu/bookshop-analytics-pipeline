
  
    

create or replace transient table BOOKSHOP.STAGGING.stg_factures
    
    
    
    as (WITH source AS (
    SELECT * FROM BOOKSHOP.RAW.factures
)
SELECT
    id,
    code,
    TO_DATE(date_edit, 'YYYYMMDD') AS date_edit,
    customers_id,
    qte_totale,
    total_amount,
    total_paid,
    created_at
FROM source
    )
;


  