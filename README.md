Customer Shopping Behavior Analysis: Revenue, Loyalty & Shipping Insights

An end-to-end customer analytics case study transforming 3,900 raw customer purchase records ($233,081 in total revenue) into a cleaned analytical database and interactive executive dashboard using Python (Pandas, NumPy), PostgreSQL, and Power BI.

Business Problem & Objectives

Teams often track total sales without knowing which customer tiers, shipping speeds, or product categories actually drive repeat revenue. This project answers five core business questions:
1. Revenue Distribution: How does total purchase revenue split across customer demographics (gender, age_group) and product categories?
2. Shipping Tier Value: Do customers who choose Express Shipping spend more per order than those using Standard Shipping?
3. Product Quality Signals: Which specific items earn the highest customer satisfaction based on average review_rating?
4. Retention & Loyalty Mix: What share of the customer base consists of New, Returning, and Loyal buyers based on previous_purchases?
5. Subscription Impact: How much of total revenue comes from active subscribers (Yes) compared to non-subscribers (No)?

Verified Key Findings

All figures below were validated directly against the cleaned public.customer table in PostgreSQL 19:

Analytical Dimension	Verified Metric	Business Interpretation
Dataset Scale
	3,900 orders | $233,081 revenue | $59.76 avg spend	Balanced transaction-level dataset with 3.75 overall average review rating.
Revenue by Gender
	Male: $157,890 (67.74%) | Female: $75,191 (32.26%)	Male shoppers account for over two-thirds of total recorded order value.
Shipping Tier Spend
	Express: $60.48 | Standard: $58.46 (+3.46%)	Express orders carry a modest basket uplift ($2.02 more per order).
Top-Rated Products
	Gloves (3.86), Hat (3.80), Skirt (3.78)	Cold-weather and core apparel items lead customer review satisfaction.
Customer Segments
	Loyal: 79.90% | Returning: 17.97% | New: 2.13%	Nearly four out of five orders come from repeat customers (>10 prior purchases).
Subscription Share
	Subscribers (Yes): 26.88% | Non-subscribers (No): 73.12%	High repeat loyalty exists outside the paid subscription program—a major conversion gap.

Verified Key FindingsExport to Sheets

Actionable Recommendations

• Convert Loyal Non-Subscribers: Because 79.90% of customers are already in the Loyal tier while subscribers contribute only 26.88% of revenue, target repeat non-subscribers with loyalty-to-subscription upgrade perks (such as bundled Express Shipping).
• Bundle High-Rated Entry Items: Highlight top-rated items (Gloves, Hat, Skirt) in cross-sell bundles and checkout recommendations to lift basket size on Standard orders.
• Test Free-Express Thresholds: Since Express Shipping averages $60.48 versus $58.46 for Standard, setting a free-Express threshold slightly above $60 (for example, $65–$70) can encourage incremental add-on items without eroding margin.

Technical Architecture & Workflow


1. Data Audit & Cleaning (Python — Pandas & NumPy)

• Built a custom schema audit summarizing data types, null counts, missing percentages, and unique values across all 18 columns.
• Standardized raw column headers into clean lowercase snake_case using regex normalization (standardize_columns()) and checked for exact duplicate records.
• Imputed 37 missing review_rating values using category-wise median ratings instead of a single global average so product-category rating distributions stay intact.

2. Feature Engineering & Redundancy Removal

• Segmented buyer ages into quartile-based age_group tiers (Young Adult, Adult, Middle-aged, Senior).
• Converted text-based frequency_of_purchases labels (such as Weekly, Fortnightly, Annually) into numeric purchase_frequency_days for quantitative filtering and aggregation.
• Verified column equivalence between promo_code_used and discount_applied, dropping promo_code_used when identical to eliminate redundant attributes.

3. Database Loading & SQL Analysis (PostgreSQL + SQLAlchemy)

• Consolidated connection logic into a dialect-agnostic build_db_url() helper reading credentials from environment variables (DB_USER, DB_PASSWORD, DB_HOST, DB_PORT, DB_NAME) with zero hardcoded passwords.
• Exported all 3,900 cleaned records to customer_behavior.public.customer.
• Authored analytical SQL queries using CTEs (WITH), CASE segmentation logic (previous_purchases = 1 as New, 2–10 as Returning, >10 as Loyal), and window functions (SUM(...) OVER ()) to compute exact percentage shares.

4. Interactive BI Reporting (Power BI Desktop)

• Connected directly to public.customer in PostgreSQL.
• Built executive KPI cards (3.9K customers, $59.76 average purchase amount, 3.75 average review rating), a subscription status donut chart (27% Yes vs. 73% No rounded), and category/age-group revenue and sales breakdowns.
• Added interactive slicers for Subscription Status, Gender, Category, and Shipping Type.

 Repository Structure

- `customer_shopping_behavior_analysis.ipynb` — Python audit, cleaning, feature engineering, and PostgreSQL load
- `customer_behavior_queries.sql` — PostgreSQL queries verifying all business KPIs
- `customer_behavior_dashboard.pbix` — Interactive Power BI report file
- `dashboard_preview.png` — Preview snapshot of the Power BI dashboard
- `shopping_trends.csv` — Source dataset (3,900 purchase records, 18 columns)
- `README.md` — Project documentation, insights, and reproduction guide


How to Reproduce Locally

1. Install Python dependencies:bash
pip install pandas numpy sqlalchemy psycopg2-binary
Use code with caution.
2. Create the PostgreSQL database:
In pgAdmin 4 (or psql), create a database named customer_behavior.
3. Set your database password as an environment variable (never hardcode it in the notebook):
	• Windows (Command Prompt):cmd
set DB_PASSWORD=your_postgres_password
Use code with caution.
	• Windows (PowerShell):powershell
$env:DB_PASSWORD="your_postgres_password"
Use code with caution.
4. Run the notebook:
Open customer_shopping_behavior_analysis.ipynb, confirm shopping_trends.csv is in the same folder, and run all cells to clean the data and populate the customer table.
5. Verify SQL metrics & refresh Power BI:
Execute customer_behavior_queries.sql inside pgAdmin 4 Query Tool, then open customer_behavior_dashboard.pbix in Power BI Desktop and click Refresh.


