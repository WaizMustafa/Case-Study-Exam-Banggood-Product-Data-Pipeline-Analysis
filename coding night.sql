create database BanggoodAnalytics
select * from dbo.Products

SELECT 
    category_url,
    AVG(price_num) AS avg_price
FROM Products
GROUP BY category_url
ORDER BY avg_price DESC;

SELECT 
    category_url,
    AVG(rating_num) AS avg_rating
FROM Products
GROUP BY category_url
ORDER BY avg_rating DESC;

SELECT 
    category_url,
    COUNT(*) AS product_count
FROM Products
GROUP BY category_url
ORDER BY product_count DESC;

SELECT *
FROM (
    SELECT 
        category_url,
        product_name,
        reviews_num,
        ROW_NUMBER() OVER (PARTITION BY category_url ORDER BY reviews_num DESC) AS rn
    FROM Products
) AS ranked
WHERE rn <= 5
ORDER BY category_url, reviews_num DESC;
SELECT 
    category_url,
    price_bucket,
    COUNT(*) AS product_count,
    100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY category_url) AS pct_of_category
FROM Products
GROUP BY category_url, price_bucket
ORDER BY category_url, pct_of_category DESC;


