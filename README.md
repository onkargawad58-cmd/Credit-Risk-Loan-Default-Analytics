# Customer Shopping Behavior Analysis

An end-to-end analytics project: clean a customer shopping dataset with **Python (Pandas)**, load it into **MySQL**, answer business questions with **SQL**, and present the results in an interactive **Power BI** dashboard.

![Dashboard](images/dashboard.png)

**Full write-up:** [Project report (PDF)](docs/Customer_Shopping_Behavior_Analysis_Report.pdf)

## Business questions

1. Which product categories generate the most revenue?
2. Do subscribers spend more or rate products higher than non-subscribers?
3. How does spending differ across age groups and genders?
4. Which items lead each category?
5. Do discounts, shipping type or purchase history change spending?

## Dataset

- **3,900 customer records, 18 columns** (age, gender, category, item purchased, purchase amount in USD, season, review rating, subscription status, shipping type, discount applied, payment method, purchase frequency and more)
- **Data quality at the start:** 37 missing review ratings (about 1%), 0 duplicate rows, 0 duplicate customer IDs
- The dataset has no date column, so the project does not include analysis of trends over time

## Tools

| Area | Tools |
|---|---|
| Cleaning and feature engineering | Python, Pandas, Jupyter Notebook |
| Database | MySQL, SQLAlchemy, PyMySQL |
| Analysis | SQL: aggregations, GROUP BY, subqueries, CASE, DENSE_RANK window function |
| Visualization | Power BI, Power Query |

## Workflow

1. **Load and inspect** the raw CSV (shape, data types, nulls, duplicates)
2. **Clean:** filled 37 missing review ratings with the mean rating, standardized column names, dropped `promo_code_used` because it was identical to `discount_applied`
3. **Feature engineering:** `age_group` (four quartile groups: 18-31, 32-44, 45-57, 58-70) and `purchase_frequency_days` (frequency text converted to days)
4. **Load** the cleaned data into MySQL (`customer_behavior.customer_shopping_behavior`, 3,900 rows)
5. **Analyze** with SQL (`sql/analysis_queries.sql`, 10 business questions)
6. **Visualize** in Power BI

## Dashboard

A single-page Power BI report with:

- **4 KPI cards:** total customers, total revenue, average purchase amount, average review rating
- **3 charts:** revenue by category, revenue by age group, customers by subscription status
- **4 slicers:** category, gender, subscription status, shipping type

## Key findings

| Question | Result |
|---|---|
| Revenue by category | Clothing leads with **$104,264 (about 45%)** of the **$233,081** total, then Accessories ($74,200), Footwear ($36,093) and Outerwear ($18,524). Clothing and Accessories together are about **77%**. |
| Price vs volume | Average purchase is $57 to $60 in every category, so category revenue differences come from the number of orders, not price. |
| Subscribers | 1,053 subscribers (27% of customers) spend **$59.49** on average vs **$59.87** for non-subscribers, with the same average rating (3.75). Subscription is not linked to higher spend in this data. |
| Gender | Men are about 68% of customers and 68% of revenue ($157,890 vs $75,191), with similar average spend. |
| Age groups | Young Adult is highest at $62,143 and Senior lowest at $55,763, a gap of about 11%. |
| Discounts | 43% of orders used a discount. Their average purchase was $59.28 vs $60.13 without. 839 discount orders spent above the overall average. |
| Shipping | Average purchase ranges only from $58.46 (Standard) to $60.73 (2-Day Shipping). |
| Repeat buyers | About 28% of repeat buyers (more than 5 previous purchases) are subscribers. |

<p>
  <img src="images/revenue_by_category.png" width="48%" alt="Revenue by category">
  <img src="images/revenue_by_age_group.png" width="48%" alt="Revenue by age group">
</p>

## SQL questions answered

All queries are in [`sql/analysis_queries.sql`](sql/analysis_queries.sql): revenue by gender, discount users spending above average, top-rated products, average purchase by shipping type, subscribers vs non-subscribers, discount usage by product, customer segments by previous purchases, top items per category (window function), subscription status among repeat buyers, and revenue share by age group.

## Limitations

- No date or order-level time data, so seasonal totals are available but not trends over time
- The Power BI report uses a single table, and its visuals use standard column aggregations
- Missing ratings were filled with the overall mean, which can hide differences between categories

## Repository structure

```
customer-shopping-behavior-analysis/
├── README.md
├── LICENSE
├── requirements.txt
├── .env.example
├── .gitignore
├── data/                  # put the raw CSV here (not uploaded to GitHub)
├── notebooks/
│   └── 01_data_cleaning_and_mysql_load.ipynb
├── sql/
│   └── analysis_queries.sql
├── powerbi/
│   └── Customer_Shopping_Behavior_Analysis_BI.pbix
├── docs/
│   └── Customer_Shopping_Behavior_Analysis_Report.pdf
└── images/
```

## How to run

1. Install the requirements: `pip install -r requirements.txt`
2. Put `customer_shopping_behavior.csv` in the `data/` folder
3. Create a MySQL database named `customer_behavior`
4. Copy `.env.example` to `.env` and enter your MySQL password
5. Run the notebook in `notebooks/` from top to bottom
6. Run the queries in `sql/analysis_queries.sql` in MySQL Workbench (MySQL 8.0 or newer)
7. Open the `.pbix` file in Power BI Desktop

## Author

**Onkar Gawad** | B.Sc. Information Technology, University of Mumbai
[LinkedIn](https://www.linkedin.com/in/onkar-gawad-292833418/)
