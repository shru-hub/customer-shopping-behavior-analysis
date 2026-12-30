Customer Shopping Behavior Analysis

End-to-end data analytics project analyzing 3,900 customer purchase records across 18 attributes using Python (Pandas, NumPy), PostgreSQL, and Power BI.

Dashboard Preview


Project Files

• customer_shopping_behavior_analysis.ipynb — Data audit, cleaning, category-wise median imputation, feature engineering, and PostgreSQL export.
• customer_behavior_queries.sql — PostgreSQL queries verifying revenue, shipping spend, item ratings, customer segments, and subscription share.
• customer_behavior_dashboard.pbix — Interactive Power BI report connected to the customer table in PostgreSQL.
• dashboard_preview.png — Static preview image of the Power BI dashboard.
• shopping_trends.csv — Source dataset (3,900 purchase records).

Workflow Summary

1. Data Audit & Cleaning (Python / Pandas)
	• Standardized column names to lowercase snake_case and checked duplicate rows.
	• Imputed 37 missing review_rating values using category-wise median ratings.
2. Feature Engineering
	• Created quartile-based age_group labels (Young Adult, Adult, Middle-aged, Senior).
	• Mapped purchase cadence into numeric purchase_frequency_days and dropped redundant promo_code_used when identical to discount_applied.
3. Database Export & SQL Analysis (PostgreSQL)
	• Loaded the cleaned dataset into PostgreSQL (customer_behavior.public.customer) via SQLAlchemy and environment-variable credentials (DB_PASSWORD).
	• Executed analytical queries covering revenue splits, shipping tiers, ratings, segmentation, and subscription revenue share.
4. Interactive Visualization (Power BI)
	• Built KPI cards (3.9K customers, $59.76 average purchase amount, 3.75 average review rating), subscription donut chart, revenue and sales breakdowns by category and age group, and interactive slicers.

Verified SQL Insights


Metric	Result
Total Purchase Records
	3,900 ($233,081 total revenue; $59.76 average spend)
Revenue by Gender
	Male: $157,890 | Female: $75,191
Express vs. Standard Shipping (Avg Spend)
	Express: $60.48 | Standard: $58.46 (3.46% higher)
Top-Rated Items (Avg Review Rating)
	Gloves (3.86), Hat (3.80), Skirt (3.78)
Customer Segments
	Loyal: 79.90% | Returning: 17.97% | New: 2.13%
Subscription Revenue Share
	Subscribers (Yes): 26.88% | Non-subscribers (No): 73.12%

Verified SQL InsightsExport to Sheets

How to Run Locally

1. Install required Python packages:bash
pip install pandas numpy sqlalchemy psycopg2-binary
Use code with caution.
2. Create a PostgreSQL database named customer_behavior and set your database password in an environment variable:bash
set DB_PASSWORD=your_postgres_password
Use code with caution.
3. Run customer_shopping_behavior_analysis.ipynb to clean the data and populate the customer table.
4. Run customer_behavior_queries.sql in pgAdmin 4 to reproduce the metrics above.
5. Open customer_behavior_dashboard.pbix in Power BI Desktop and refresh against localhost / customer_behavior.
