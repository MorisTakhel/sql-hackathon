CREATE TEMPORARY TABLE category_avg_price AS
SELECT
    category_id,
    AVG(price) AS avg_category_price
FROM products
GROUP BY category_id;


CREATE TEMPORARY TABLE overall_avg_price AS
SELECT
    AVG(price) AS avg_price
FROM products;

SELECT
    c.category_id,
    c.avg_category_price
FROM category_avg_price c
JOIN overall_avg_price o ON c.avg_category_price > o.avg_price;

DROP TEMPORARY TABLE category_avg_price;
DROP TEMPORARY TABLE overall_avg_price;