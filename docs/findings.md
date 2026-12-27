
# Business Analysis Findings
## The Discount Dependency Problem

### 1. Sales Trends

The transaction dataset covers 102 observed weeks.

- Week 92 recorded the highest weekly sales value: 113,192.87.
- Week 99 recorded an average basket value of 35.55, compared with 33.67 in Week 92 and 29.84 in Week 68.
- Sales activity generally increased across the observed period, although fluctuations occurred.

**Finding:** Weekly sales performance was influenced by both purchasing activity and average basket value. Higher total sales did not necessarily correspond to the highest average basket value.

### 2. Product and Brand Performance

The analysis compared National and Private brands, excluding KIOSK-GAS, MISC SALES TRAN and MISC. TRANS. departments.

| Metric | National | Private |
|---|---:|---:|
| Transaction lines | 1,847,043 | 718,229 |
| Shopping baskets | 238,186 | 170,011 |
| Households | 2,500 | 2,495 |
| Recorded sales | 5,803,938.85 | 1,578,663.22 |
| Average sales per line | 3.14 | 2.20 |

**Finding:** National brands contributed approximately 78.62% of combined recorded sales, while Private brands contributed 21.38%. Despite the difference in sales contribution, almost every household purchased private-label products.

### 3. Customer Purchasing Behaviour

The transaction dataset contained:

- 2,500 distinct households.
- 276,484 shopping baskets.
- 2,595,732 transaction lines.
- 8,057,463.08 in total recorded sales.

Households were divided into four purchasing-frequency quartiles.

| Segment | Households | Average baskets | Average spending |
|---|---:|---:|---:|
| Q1 | 625 | 21.82 | 696.65 |
| Q2 | 625 | 56.45 | 1,850.87 |
| Q3 | 625 | 107.47 | 3,491.69 |
| Q4 | 625 | 256.63 | 6,852.73 |

**Finding:** Higher purchasing frequency was associated with higher recorded household spending. Q4 households averaged approximately 11.8 times as many baskets as Q1 households.

### 4. Discount and Promotion Analysis

#### Discount activity

| Metric | Private | National |
|---|---:|---:|
| Discounted transaction lines | 410,891 | 885,212 |
| Discount incidence | 57.21% | 47.93% |

**Finding:** Private-label purchases had a 9.28 percentage-point higher discount incidence than National-brand purchases.

A transaction line was classified as discounted when at least one of the three recorded discount fields was negative.

#### Coupon redemptions

Total recorded coupon redemptions: 2,318.

| Campaign type | Redemptions |
|---|---:|
| TypeA | 1,791 |
| TypeB | 454 |
| TypeC | 73 |

The three leading campaigns were:

- Campaign 18: 653 redemptions.
- Campaign 13: 629 redemptions.
- Campaign 8: 372 redemptions.

Together, these campaigns accounted for approximately 71.35% of recorded redemptions.

**Finding:** Coupon redemption activity was concentrated in a small number of campaigns, particularly TypeA campaigns.

#### Promotional exposure

| Exposure combination | Records |
|---|---:|
| No display + Mailer | 21,038,745 |
| Display + No mailer | 11,534,183 |
| Display + Mailer | 4,213,596 |

**Finding:** Mailer-only exposure represented the largest share of promotional exposure records, followed by display-only exposure.

### 5. Overall Conclusion

The analysis revealed several patterns:

- National brands dominated recorded sales.
- Private-label purchases were widespread across households.
- Private-label transaction lines had higher discount incidence.
- Coupon redemptions were concentrated in a small number of campaigns.
- Purchasing frequency was positively associated with household spending.

These findings suggest useful relationships between brand choice, discounts and purchasing behaviour. However, the analysis is observational and does not establish that promotions cause changes in customer behaviour.

### 6. Limitations

- Demographic records covered only 801 of 2,500 households (32.04%).
- The coupon mapping dataset contained 5,164 excess duplicate rows across 1,824 repeated combinations.
- Unusual gasoline and miscellaneous transaction quantities require careful interpretation.
- Coupon redemption counts do not measure redemption rates because the total eligible coupon distribution was not established.
- Promotional exposure counts do not independently measure sales impact.
- Recorded sales values should not be interpreted as profit.
- Weekly periods are identified using sequential week numbers rather than calendar dates.

