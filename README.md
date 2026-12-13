# Customer Shopping Behaviour Analysis

This project analyses customer shopping data using Python, PostgreSQL and Power BI. It cleans the data, answers business questions with SQL, segments customers, and presents the results in an interactive dashboard.

## Dataset

`data/shopping_trends.csv` has 3,900 customer purchase records with 19 columns, including age, gender, item and category, purchase amount (USD), location, season, review rating, subscription status, payment and shipping type, discount and promo code use, previous purchases and purchase frequency. It has no missing values and no duplicate rows.

## Tools

- **Python** (pandas, scikit-learn, matplotlib, seaborn) for cleaning, EDA and K-Means segmentation
- **PostgreSQL** for storage and SQL analysis
- **Power BI** for the dashboard

## Project structure

```
├── data/shopping_trends.csv               Raw dataset
├── notebooks/data_eda_modeling.ipynb      Cleaning, EDA, loading to PostgreSQL, segmentation
├── sql/
│   ├── analysis_queries.sql               13 business questions (revenue, discounts, shipping, segments)
│   ├── feature_engineering.sql            Builds frequency score, high-spender and high-frequency labels
│   └── segmentation_queries.sql           Rule-based customer segments
├── dashboard/
│   ├── customer_behavior_dashboard.pbix   Power BI report
│   └── customer_behavior_dashboard.pdf    Dashboard export
└── requirements.txt
```

## Workflow

1. **Clean and explore** (notebook): standardise column names, drop `promo_code_used` (identical to `discount_applied`), add an `age_group` column.
2. **Load to PostgreSQL** as the table `customer_shopping_behavior`.
3. **Feature engineering** (`feature_engineering.sql`): map purchase frequency to a yearly score (`freq_score`), then create the `customer_final` view with two flags: `high_spender` marks a single purchase of $81 or more (the 75th percentile of purchase amount, not lifetime spend), and `high_frequency` marks customers who buy at least fortnightly (score of 26 or more), about 42% of customers.
4. **SQL analysis** (`analysis_queries.sql`, `segmentation_queries.sql`). 
5. **Segmentation** (notebook): K-Means (k = 4) groups customers by purchase amount, frequency and previous purchases. Each cluster is named from its averages, so the names stay correct if cluster numbers change between runs.
6. **Dashboard** in Power BI, with slicers for subscription status, gender, category and shipping type.

## Key insights

- 3,900 customers, average purchase of **$59.76** and average review rating of **3.75**.
- **27%** of customers are subscribers and 73% are not.
- **Clothing** brings in the most revenue and sales of the four categories.
- Average spend is about **$60 in every age group**, so age does not drive how much customers spend.
- K-Means segments:
  - **Loyal Customers** (1,265): about 40 previous purchases
  - **Low-Value Customers** (1,060): lowest spend, about $37 per purchase
  - **VIP Customers** (1,036): highest spend, about $81 per purchase, buying roughly monthly
  - **Frequent Buyers** (539): all buy weekly
 
![Dashboard](dashboard/customer_behavior_dashboard.pdf)    

## How to use

1. Install the Python packages:
   ```bash
   pip install -r requirements.txt
   ```
2. Create a PostgreSQL database and update the connection details in the notebook.
3. Run `notebooks/data_eda_modeling.ipynb` up to the PostgreSQL load step.
4. Run `sql/feature_engineering.sql` to create the `customer_final` view, then finish the notebook.
5. Run the queries in `sql/analysis_queries.sql` and `sql/segmentation_queries.sql`.
6. Open `dashboard/customer_behavior_dashboard.pbix` in Power BI Desktop, or view the PDF export.
