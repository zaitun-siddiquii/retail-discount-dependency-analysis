USE retail_discount_analysis;

SELECT
    p.BRAND,
    COUNT(*) AS transaction_lines,

    SUM(
        CASE
            WHEN t.RETAIL_DISC < 0
              OR t.COUPON_DISC < 0
              OR t.COUPON_MATCH_DISC < 0
            THEN 1
            ELSE 0
        END
    ) AS discounted_lines,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN t.RETAIL_DISC < 0
                  OR t.COUPON_DISC < 0
                  OR t.COUPON_MATCH_DISC < 0
                THEN 1
                ELSE 0
            END
        ) / COUNT(*), 2
    ) AS discounted_line_percentage,

    ROUND(SUM(CASE WHEN t.RETAIL_DISC < 0
                   THEN -t.RETAIL_DISC ELSE 0 END), 2)
        AS retail_discount_total,

    ROUND(SUM(CASE WHEN t.COUPON_DISC < 0
                   THEN -t.COUPON_DISC ELSE 0 END), 2)
        AS coupon_discount_total,

    ROUND(SUM(CASE WHEN t.COUPON_MATCH_DISC < 0
                   THEN -t.COUPON_MATCH_DISC ELSE 0 END), 2)
        AS coupon_match_discount_total

FROM transaction_lines t
JOIN products p
    ON t.PRODUCT_ID = p.PRODUCT_ID

WHERE p.DEPARTMENT NOT IN (
    'KIOSK-GAS',
    'MISC SALES TRAN',
    'MISC. TRANS.'
)

GROUP BY p.BRAND
ORDER BY discounted_line_percentage DESC;
SELECT
    c.CAMPAIGN,
    c.DESCRIPTION,
    COUNT(*) AS total_redemptions,
    COUNT(DISTINCT cr.household_key) AS households_redeeming,
    COUNT(DISTINCT cr.COUPON_UPC) AS distinct_coupons_redeemed
FROM coupon_redemptions cr
JOIN campaigns c
    ON cr.CAMPAIGN = c.CAMPAIGN
GROUP BY
    c.CAMPAIGN,
    c.DESCRIPTION
ORDER BY total_redemptions DESC;
SELECT
    CASE
        WHEN `display` = '0' THEN 'No display'
        ELSE 'Display'
    END AS display_status,

    CASE
        WHEN mailer = '0' THEN 'No mailer'
        ELSE 'Mailer'
    END AS mailer_status,

    COUNT(*) AS exposure_records

FROM promotion_exposure

GROUP BY
    CASE WHEN `display` = '0' THEN 'No display' ELSE 'Display' END,
    CASE WHEN mailer = '0' THEN 'No mailer' ELSE 'Mailer' END

ORDER BY exposure_records DESC;