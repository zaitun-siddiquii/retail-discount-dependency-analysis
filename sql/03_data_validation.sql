SELECT 'products' AS table_name, COUNT(*) AS total_rows FROM products
UNION ALL
SELECT 'transaction_lines', COUNT(*) FROM transaction_lines
UNION ALL
SELECT 'campaigns', COUNT(*) FROM campaigns
UNION ALL
SELECT 'campaign_assignments', COUNT(*) FROM campaign_assignments
UNION ALL
SELECT 'coupon_mappings', COUNT(*) FROM coupon_mappings
UNION ALL
SELECT 'coupon_redemptions', COUNT(*) FROM coupon_redemptions
UNION ALL
SELECT 'household_demographics', COUNT(*) FROM household_demographics
UNION ALL
SELECT 'promotion_exposure', COUNT(*) FROM promotion_exposure;
