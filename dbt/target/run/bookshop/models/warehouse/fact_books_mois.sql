
  
    

create or replace transient table BOOKSHOP.WAREHOUSE.fact_books_mois
    
    
    
    as (SELECT
    b.id,
    b.code,
    b.intitule,
    YEAR(v.date_edit) AS annees,
    CASE MONTH(v.date_edit)
        WHEN 1 THEN 'janvier'
        WHEN 2 THEN 'fevrier'
        WHEN 3 THEN 'mars'
        WHEN 4 THEN 'avril'
        WHEN 5 THEN 'mai'
        WHEN 6 THEN 'juin'
        WHEN 7 THEN 'juillet'
        WHEN 8 THEN 'aout'
        WHEN 9 THEN 'septembre'
        WHEN 10 THEN 'octobre'
        WHEN 11 THEN 'novembre'
        WHEN 12 THEN 'decembre'
    END AS mois,
    SUM(v.qte) AS total_qte_vendue
FROM BOOKSHOP.STAGGING.stg_ventes v
JOIN BOOKSHOP.STAGGING.stg_books b ON v.books_id = b.id
GROUP BY b.id, b.code, b.intitule, YEAR(v.date_edit), MONTH(v.date_edit)
    )
;


  