USE retail_discount_analysis;

SELECT
    p.BRAND,
    COUNT(*) AS transaction_lines,
    COUNT(DISTINCT t.BASKET_ID) AS total_baskets,
    COUNT(DISTINCT t.household_key) AS households,
    ROUND(SUM(t.SALES_VALUE), 2) AS total_sales,
    ROUND(AVG(t.SALES_VALUE), 2) AS avg_line_sales
FROM transaction_lines t
JOIN products p
    ON t.PRODUCT_ID = p.PRODUCT_ID
WHERE p.DEPARTMENT NOT IN (
    'KIOSK-GAS',
    'MISC SALES TRAN',
    'MISC. TRANS.'
)
GROUP BY p.BRAND
ORDER BY total_sales DESC;
