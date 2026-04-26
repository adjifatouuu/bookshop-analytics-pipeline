
  
    

create or replace transient table BOOKSHOP.WAREHOUSE.fact_books_annees
    
    
    
    as (SELECT
    b.id,
    b.code,
    b.intitule,
    YEAR(v.date_edit) AS annees,
    SUM(v.qte) AS total_qte_vendue
FROM BOOKSHOP.STAGGING.stg_ventes v
JOIN BOOKSHOP.STAGGING.stg_books b ON v.books_id = b.id
GROUP BY b.id, b.code, b.intitule, YEAR(v.date_edit)
    )
;


  