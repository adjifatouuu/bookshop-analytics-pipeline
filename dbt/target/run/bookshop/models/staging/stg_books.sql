
  
    

create or replace transient table BOOKSHOP.STAGGING.stg_books
    
    
    
    as (WITH source AS (
    SELECT * FROM BOOKSHOP.RAW.books
)
SELECT * FROM source
    )
;


  