
  
    

create or replace transient table BOOKSHOP.WAREHOUSE.dim_category
    
    
    
    as (SELECT * FROM BOOKSHOP.STAGGING.stg_category
    )
;


  