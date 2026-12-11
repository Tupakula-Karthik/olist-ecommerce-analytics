# Olist E-Commerce Analytics

SQL (Snowflake) + Power BI analysis of 100K Brazilian e-commerce orders (2017-2018).

## Questions
1. Do late deliveries hurt customer reviews?
2. Which states have the most late deliveries?
3. Which product categories drive revenue?
4. How did sales change over time?

## Tools
Snowflake (SQL), Power BI (DAX, import mode), Olist dataset from Kaggle.

## Key findings
- Late deliveries (about 8% of orders) average 2.57 stars vs 4.29 for on-time orders.
- Late rates are highest in northeast states: AL (23.9%, 413 orders), MA (19.7%) and CE (15.3%).
- Revenue grew about 9x during 2017, then flattened in 2018.
- Health & beauty (1.26M), watches & gifts (1.21M) and bed, bath & table (1.04M) lead revenue.
- Credit cards account for about 78% of payment value.

## Dashboard
Page 1: Overview | Page 2: Delivery & Geography | Page 3: Products & Customers
(add screenshots here)

## Files
- `sql/` : queries used for the analysis
- `Olist_Dashboard.pbix` : Power BI report (data is imported, so it opens without Snowflake)
- `images/` : dashboard screenshots

## Data
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
