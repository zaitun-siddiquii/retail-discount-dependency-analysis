USE retail_discount_analysis;

LOAD DATA LOCAL INFILE
'C:/path/to/retail-discount-dependency-analysis/data/raw/product.csv'
INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    PRODUCT_ID,
    MANUFACTURER,
    DEPARTMENT,
    BRAND,
    COMMODITY_DESC,
    SUB_COMMODITY_DESC,
    CURR_SIZE_OF_PRODUCT
);

LOAD DATA LOCAL INFILE
'C:/path/to/retail-discount-dependency-analysis/data/raw/transaction_data.csv'
INTO TABLE transaction_lines
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    household_key,
    BASKET_ID,
    DAY,
    PRODUCT_ID,
    QUANTITY,
    SALES_VALUE,
    STORE_ID,
    RETAIL_DISC,
    TRANS_TIME,
    WEEK_NO,
    COUPON_DISC,
    COUPON_MATCH_DISC
);
SELECT COUNT(*) AS total_transactions
FROM transaction_lines;
LOAD DATA LOCAL INFILE
'C:/path/to/retail-discount-dependency-analysis/data/raw/campaign_desc.csv'
INTO TABLE campaigns
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    DESCRIPTION,
    CAMPAIGN,
    START_DAY,
    END_DAY
); 
SELECT COUNT(*) AS total_campaigns
FROM campaigns; 
LOAD DATA LOCAL INFILE
'C:/path/to/retail-discount-dependency-analysis/data/raw/campaign_table.csv'
INTO TABLE campaign_assignments
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    DESCRIPTION,
    household_key,
    CAMPAIGN
);
SELECT COUNT(*) AS total_campaign_assignments
FROM campaign_assignments;
LOAD DATA LOCAL INFILE
'C:/path/to/retail-discount-dependency-analysis/data/raw/coupon.csv'
INTO TABLE coupon_mappings
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    COUPON_UPC,
    PRODUCT_ID,
    CAMPAIGN
);
SELECT COUNT(*) AS total_coupon_mappings
FROM coupon_mappings;
LOAD DATA LOCAL INFILE
'C:/path/to/retail-discount-dependency-analysis/data/raw/coupon_redempt.csv'
INTO TABLE coupon_redemptions
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    household_key,
    DAY,
    COUPON_UPC,
    CAMPAIGN
);
SELECT COUNT(*) AS total_coupon_redemptions
FROM coupon_redemptions;
LOAD DATA LOCAL INFILE
'C:/path/to/retail-discount-dependency-analysis/data/raw/hh_demographic.csv'
INTO TABLE household_demographics
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    classification_1,
    classification_2,
    classification_3,
    HOMEOWNER_DESC,
    classification_5,
    classification_4,
    KID_CATEGORY_DESC,
    house
    hold_key
);
SELECT COUNT(*) AS total_households
FROM household_demographics;
LOAD DATA LOCAL INFILE
'C:/path/to/retail-discount-dependency-analysis/data/raw/causal_data.csv'
INTO TABLE promotion_exposure
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    PRODUCT_ID,
    STORE_ID,
    WEEK_NO,
    `display`,
    `mailer`
);
SELECT COUNT(*) AS total_promotion_records
FROM promotion_exposure;