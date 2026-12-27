SELECT
    household_key,
    COUNT(DISTINCT BASKET_ID) AS total_baskets,
    COUNT(*) AS transaction_lines,
    ROUND(SUM(SALES_VALUE), 2) AS total_spending,
    ROUND(AVG(SALES_VALUE), 2) AS avg_line_sales
FROM transaction_lines
GROUP BY household_key
ORDER BY total_spending DESC;
WITH household_summary AS (
    SELECT
        household_key,
        COUNT(DISTINCT BASKET_ID) AS total_baskets,
        COUNT(*) AS transaction_lines,
        SUM(SALES_VALUE) AS total_spending
    FROM transaction_lines
    GROUP BY household_key
)

SELECT
    COUNT(*) AS total_households,
    SUM(total_baskets) AS total_baskets,
    SUM(transaction_lines) AS total_transaction_lines,
    ROUND(SUM(total_spending), 2) AS total_recorded_sales,
    ROUND(AVG(total_baskets), 2) AS avg_baskets_per_household,
    ROUND(AVG(total_spending), 2) AS avg_spending_per_household,
    ROUND(
        SUM(total_spending) / SUM(total_baskets), 2
    ) AS overall_avg_basket_value
FROM household_summary;
WITH household_summary AS (
    SELECT
        household_key,
        COUNT(DISTINCT BASKET_ID) AS total_baskets,
        SUM(SALES_VALUE) AS total_spending
    FROM transaction_lines
    GROUP BY household_key
),
customer_segments AS (
    SELECT
        *,
        NTILE(4) OVER (ORDER BY total_baskets) AS frequency_quartile
    FROM household_summary
)

SELECT
    CONCAT('Q', frequency_quartile) AS customer_segment,
    COUNT(*) AS households,
    MIN(total_baskets) AS min_baskets,
    MAX(total_baskets) AS max_baskets,
    ROUND(AVG(total_baskets), 2) AS avg_baskets,
    ROUND(AVG(total_spending), 2) AS avg_spending
FROM customer_segments
GROUP BY frequency_quartile
ORDER BY frequency_quartile;