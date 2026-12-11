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

![Overview](images/01_overview.png)

The report has 3 pages: an **Overview** page (KPI cards, payment mix, monthly revenue, review score by delivery status, top categories), **Delivery & Geography** and **Products & Customers**. A year slicer drives the cards and charts on each page.

Download the Power BI file: `Olist_Dashboard.pbix` is attached to the [Releases page](../../releases) of this repository. Open it with Power BI Desktop. It is in Import mode, so it works without a Snowflake connection.

## More pages

### Delivery & Geography
![Delivery & Geography](images/02_delivery_geography.png)

Late-delivery rate by state on a Brazil map next to the top 10 states by late %. The northeast is worst: AL 23.9% (413 orders), MA 19.7%, CE 15.3%. The review score chart shows 57K five-star and 11K one-star reviews.

### Products & Customers
![Products & Customers](images/03_products_customers.png)

Top 10 categories with orders, revenue and average review score (3.97 to 4.18), plus the top 10 states by order volume. SP leads with 42K orders, then RJ and MG.

## Files
- `olist_snowflake_queries.sql`: Snowflake SQL queries used for the analysis
- `olist_powerbi_dax.dax`: DAX measures and calculated columns
- `images/`: dashboard screenshots
- `Olist_Dashboard.pbix`: Power BI report, attached to the [Releases page](../../releases)

## Data
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
