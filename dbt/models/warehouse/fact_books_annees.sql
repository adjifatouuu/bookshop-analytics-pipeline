SELECT
    b.id,
    b.code,
    b.intitule,
    YEAR(v.date_edit) AS annees,
    SUM(v.qte) AS total_qte_vendue
FROM {{ ref('stg_ventes') }} v
JOIN {{ ref('stg_books') }} b ON v.books_id = b.id
GROUP BY b.id, b.code, b.intitule, YEAR(v.date_edit)