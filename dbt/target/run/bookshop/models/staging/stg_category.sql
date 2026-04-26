
  
    

create or replace transient table BOOKSHOP.STAGGING.stg_category
    
    
    
    as (WITH source AS (
    SELECT * FROM BOOKSHOP.RAW.category
)
SELECT * FROM source
    )
;


  