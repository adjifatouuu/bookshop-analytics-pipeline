
  
    

create or replace transient table BOOKSHOP.WAREHOUSE.dim_books
    
    
    
    as (SELECT * FROM BOOKSHOP.STAGGING.stg_books
    )
;


  