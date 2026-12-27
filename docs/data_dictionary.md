
# Data Dictionary

Source: dunnhumby – The Complete Journey

| CSV file | SQL table | Rows |
|---|---|---:|
| product.csv | products | 92,353 |
| transaction_data.csv | transaction_lines | 2,595,732 |
| campaign_desc.csv | campaigns | 30 |
| campaign_table.csv | campaign_assignments | 7,208 |
| coupon.csv | coupon_mappings | 124,548 |
| coupon_redempt.csv | coupon_redemptions | 2,318 |
| hh_demographic.csv | household_demographics | 801 |
| causal_data.csv | promotion_exposure | 36,786,524 |

## Main Tables

### products
Product identifiers, manufacturer, department, brand, commodity and product size.

### transaction_lines
Household, basket, day, product, quantity, sales value, store, transaction time, week and discount information.

### campaigns
Campaign descriptions and their start and end days.

### campaign_assignments
Relationships between households and assigned campaigns.

### coupon_mappings
Coupon UPC, eligible product and campaign mappings.

### coupon_redemptions
Household coupon redemption activity, including day, coupon UPC and campaign.

### household_demographics
Available household classifications, homeownership and household composition information.

### promotion_exposure
Product, store and week-level promotional exposure, including display and mailer fields.

## Important Notes

- PRODUCT_ID connects products to transaction lines.
- household_key connects transactions to available household demographic information.
- Campaign and coupon identifiers support campaign-related joins.
- coupon_mappings contains repeated combinations; deduplication must be considered before analytical joins.
- Demographic data covers only a subset of transaction households.
- DAY and WEEK_NO are sequential dataset values.
