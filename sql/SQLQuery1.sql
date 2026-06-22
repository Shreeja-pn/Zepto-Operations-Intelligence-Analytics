SELECT
    p.product_name,
    p.category,
    SUM(t.quantity) AS total_quantity_sold,
    SUM(t.amount) AS revenue,
    RANK() OVER(
        ORDER BY SUM(t.amount) DESC
    ) AS product_rank
FROM transactions t
JOIN products p
ON t.product_id = p.product_id
GROUP BY
    p.product_name,
    p.category
ORDER BY product_rank;