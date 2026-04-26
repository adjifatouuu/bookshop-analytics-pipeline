
  
    

create or replace transient table BOOKSHOP.MARTS.obt_sales
    
    
    
    as (SELECT
    -- Ventes
    v.id,
    v.annees,
    v.mois,
    v.jour,
    v.pu,
    v.qte,

    -- Factures
    f.id AS facture_id,
    f.code AS facture_code,
    f.qte_totale,
    f.total_amount,
    f.total_paid,

    -- Catégorie
    c.intitule AS categorie,

    -- Livre
    b.code AS book_code,
    b.intitule AS book_intitule,
    b.isbn_10,
    b.isbn_13,

    -- Client
    cu.code AS customer_code,
    cu.nom AS customer_nom

FROM BOOKSHOP.WAREHOUSE.fact_ventes v
JOIN BOOKSHOP.WAREHOUSE.fact_factures f ON v.factures_id = f.id
JOIN BOOKSHOP.WAREHOUSE.dim_books b ON v.books_id = b.id
JOIN BOOKSHOP.WAREHOUSE.dim_category c ON b.category_id = c.id
JOIN BOOKSHOP.WAREHOUSE.dim_customers cu ON f.customers_id = cu.id
    )
;


  