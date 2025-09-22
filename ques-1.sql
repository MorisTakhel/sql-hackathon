CREATE TEMPORARY TABLE product_sales (
    product_id INT,
    product_name VARCHAR(50),
    category_id INT,
    total_sales DECIMAL(10,2)
);

INSERT INTO product_sales
SELECT
    p.product_id,
    p.product_name,
    p.category_id,
    SUM(s.sales_amount) AS total_sales
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category_id;

CREATE TEMPORARY TABLE ranked_sales AS
SELECT
    *,
    RANK() OVER (PARTITION BY category_id ORDER BY total_sales DESC) AS sales_rank
FROM product_sales;

SELECT
    product_id,
    product_name,
    category_id,
    total_sales
FROM ranked_sales
WHERE sales_rank = 1;

-- Optional: Clean up temporary tables
DROP TEMPORARY TABLE product_sales;
DROP TEMPORARY TABLE ranked_sales;