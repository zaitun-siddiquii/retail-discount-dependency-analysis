USE retail_discount_analysis;

SELECT
    WEEK_NO,
    COUNT(*) AS transaction_lines,
    COUNT(DISTINCT BASKET_ID) AS total_baskets,
    COUNT(DISTINCT household_key) AS active_households,
    ROUND(SUM(SALES_VALUE), 2) AS total_sales,
    ROUND(AVG(SALES_VALUE), 2) AS avg_line_sales
FROM transaction_lines
GROUP BY WEEK_NO
ORDER BY WEEK_NO;
SELECT
    WEEK_NO,
    ROUND(SUM(SALES_VALUE), 2) AS total_sales,
    COUNT(DISTINCT BASKET_ID) AS total_baskets,
    COUNT(DISTINCT household_key) AS active_households
FROM transaction_lines
GROUP BY WEEK_NO
ORDER BY total_sales DESC
LIMIT 10;
SELECT
    WEEK_NO,
    COUNT(*) AS total_baskets,
    ROUND(AVG(basket_sales), 2) AS avg_basket_value
FROM (
    SELECT
        WEEK_NO,
        BASKET_ID,
        SUM(SALES_VALUE) AS basket_sales
    FROM transaction_lines
    WHERE WEEK_NO IN (68, 92, 99)
    GROUP BY WEEK_NO, BASKET_ID
) AS weekly_baskets
GROUP BY WEEK_NO
ORDER BY WEEK_NO;