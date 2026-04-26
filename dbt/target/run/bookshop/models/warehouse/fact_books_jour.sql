
  
    

create or replace transient table BOOKSHOP.WAREHOUSE.fact_books_jour
    
    
    
    as (SELECT
    b.id,
    b.code,
    b.intitule,
    CASE DAYOFWEEK(v.date_edit)
        WHEN 1 THEN 'dimanche'
        WHEN 2 THEN 'lundi'
        WHEN 3 THEN 'mardi'
        WHEN 4 THEN 'mercredi'
        WHEN 5 THEN 'jeudi'
        WHEN 6 THEN 'vendredi'
        WHEN 7 THEN 'samedi'
    END AS jour,
    SUM(v.qte) AS total_qte_vendue
FROM BOOKSHOP.STAGGING.stg_ventes v
JOIN BOOKSHOP.STAGGING.stg_books b ON v.books_id = b.id
GROUP BY b.id, b.code, b.intitule, DAYOFWEEK(v.date_edit)
    )
;


  