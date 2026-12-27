# Retail Discount Dependency Analysis

A SQL-based business analysis project exploring retail purchasing behaviour, private-label adoption, discount activity, coupon redemptions, and promotional exposure using the **dunnhumby – The Complete Journey** dataset.

## Project Overview

Retail promotions can influence what customers purchase, which brands they choose, and how frequently they shop.

This project examines the relationship between promotional activity and household purchasing behaviour, with particular attention to national versus private-label brands.

**Research focus:** How do discounts and promotional activities relate to brand preferences and household purchasing patterns?

The analysis is descriptive and observational. It identifies purchasing patterns and associations rather than establishing causal relationships.

## Dataset

**Source:** [dunnhumby – The Complete Journey](https://www.dunnhumby.com/source-files/)

The dataset contains household-level retail transactions, product information, campaign records, coupon activity, demographic information, and promotional exposure data.

Eight CSV files were used:

| Dataset | Records |
|---|---:|
| `transaction_data.csv` | 2,595,732 |
| `product.csv` | 92,353 |
| `campaign_desc.csv` | 30 |
| `campaign_table.csv` | 7,208 |
| `coupon.csv` | 124,548 |
| `coupon_redempt.csv` | 2,318 |
| `hh_demographic.csv` | 801 |
| `causal_data.csv` | 36,786,524 |

The original CSV files are not included in this repository because of their size. Refer to the official dataset source to obtain them.

## Technology Stack

- **MySQL:** Database creation, data storage, and business analysis.
- **MySQL Workbench:** SQL execution and database management.
- **Python:** Initial dataset inspection and validation.
- **Pandas & NumPy:** Data auditing and quality checks.
- **Jupyter Notebook:** Documenting the dataset audit.

## Project Structure

```text
retail-discount-dependency-analysis/
│
├── data/
│   └── raw/                       
│
├── notebooks/
│   └── 01_dataset_audit.ipynb
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_import_data.sql
│   ├── 03_data_validation.sql
│   ├── 04_sales_trends.sql
│   ├── 05_product_brand_analysis.sql
│   ├── 06_customer_analysis.sql
│   └── 07_discount_promotion_analysis.sql
│
├── docs/
│   ├── data_dictionary.md
│   └── findings.md
│
├── .gitignore
└── README.md
```

## Analysis Performed

### 1. Sales Trends
- Analysed weekly sales performance.
- Compared transaction activity, shopping baskets, and active households.
- Examined average basket values across selected weeks.

### 2. Product & Brand Performance
- Compared national and private-label brands.
- Examined transaction volumes, sales contribution, and household reach.
- Evaluated average recorded sales per transaction line.

### 3. Customer Purchasing Behaviour
- Analysed household-level purchasing activity and spending.
- Grouped households into four purchasing-frequency segments using `NTILE()`.
- Compared basket frequency and average household spending.

### 4. Discount & Promotion Analysis
- Compared discount incidence between national and private-label purchases.
- Examined coupon redemptions across campaigns.
- Summarised product exposure through in-store displays and mailers.

## Key Findings

- **Brand performance:** National brands contributed approximately 78.6% of combined recorded sales, compared with 21.4% for private-label brands in the analysed merchandise categories.
- **Private-label adoption:** 2,495 of the 2,500 transaction households purchased private-label products.
- **Discount incidence:** 57.21% of private-label transaction lines had a recorded discount, compared with 47.93% of national-brand lines.
- **Customer behaviour:** The highest purchasing-frequency quartile averaged 256.63 baskets per household, compared with 21.82 in the lowest quartile.
- **Coupon activity:** Campaigns 18, 13, and 8 accounted for approximately 71.35% of recorded coupon redemptions.
- **Promotional exposure:** Mailer-only exposure represented the largest share of recorded promotional exposure combinations.

See [`docs/findings.md`](docs/findings.md) for the detailed results.

## Data Quality & Limitations

The initial dataset audit established:

- No missing values across the eight source files.
- All transaction product IDs matched product records.
- No exact duplicate transaction rows were detected.
- Coupon mappings contained 5,164 excess duplicate rows across 1,824 repeated combinations.
- Demographic records covered 801 of the 2,500 transaction households (32.04%).

Additional considerations:

- Demographic findings apply only to households with available records.
- Unusually large quantities were observed in gasoline and miscellaneous transaction categories.
- Coupon redemption counts do not establish redemption rates or campaign effectiveness.
- Promotional exposure counts do not independently establish sales impact.
- Recorded sales values are not profit measures.
- The observational analysis does not establish causation.

## Running the Project

1. Install MySQL Server and MySQL Workbench.
2. Download **The Complete Journey** dataset from the official source.
3. Extract all eight CSV files into `data/raw/`.
4. Open and execute `sql/01_database_setup.sql`.
5. Update the local file paths in `sql/02_import_data.sql` to match your machine.
6. Ensure that MySQL's local file import permission is configured, then execute the import script.
7. Run `sql/03_data_validation.sql` to verify imported record counts.
8. Execute the SQL analysis scripts in numerical order.
9. Review the dataset audit notebook and documentation under `notebooks/` and `docs/`.

Python is used for the initial dataset audit; the main business analysis is performed in MySQL.

## Conclusion

This project demonstrates the use of SQL for analysing large retail datasets and identifying patterns in sales, brand preferences, customer purchasing behaviour, discounts, and promotional exposure.

It combines database development, data validation, relational queries, aggregation, and business interpretation into one reproducible analysis workflow.