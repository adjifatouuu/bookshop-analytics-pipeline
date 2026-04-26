
  
    

create or replace transient table BOOKSHOP.STAGGING.stg_customers
    
    
    
    as (WITH source AS (
    SELECT * FROM BOOKSHOP.RAW.customers
)
SELECT * FROM source
    )
;


  