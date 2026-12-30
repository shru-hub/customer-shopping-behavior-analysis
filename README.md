<h5 align="center"><b>CUSTOMER SHOPPING BEHAVIOR ANALYSIS</b></h5>


![Dashboard Preview](dashboard_preview.png)

An end-to-end customer analytics case study transforming **3,900 raw customer purchase records** (`$233,081` in total revenue) into a cleaned analytical database and interactive executive dashboard using **Python (Pandas, NumPy)**, **PostgreSQL**, and **Power BI**.

## Business Problem & Objectives

1. **Revenue Distribution:** How does total purchase revenue split across customer demographics (`gender`, `age_group`) and product categories?
2. **Shipping Tier Value:** Do customers who choose **Express Shipping** spend more per order than those using **Standard Shipping**?
3. **Product Quality Signals:** Which specific items earn the highest customer satisfaction based on average `review_rating`?
4. **Retention & Loyalty Mix:** What share of the customer base consists of `New`, `Returning`, and `Loyal` buyers based on `previous_purchases`?
5. **Subscription Impact:** How much of total revenue comes from active subscribers (`Yes`) compared to non-subscribers (`No`)?

## Verified Key Findings (PostgreSQL 19)

| Analytical Dimension | Verified Metric | Business Interpretation |
| :--- | :--- | :--- |
| **Dataset Scale** | `3,900` orders \| `$233,081` revenue \| `$59.76` avg spend | Balanced transaction-level dataset with `3.75` overall average review rating. |
| **Revenue by Gender** | Male: `$157,890` (`67.74%`) \| Female: `$75,191` (`32.26%`) | Male shoppers account for over two-thirds of total recorded order value. |
| **Shipping Tier Spend** | Express: `$60.48` \| Standard: `$58.46` (`+3.46%`) | Express orders carry a modest basket uplift (`$2.02` more per order). |
| **Top-Rated Products** | `Gloves` (`3.86`), `Hat` (`3.80`), `Skirt` (`3.78`) | Cold-weather and core apparel items lead customer review satisfaction. |
| **Customer Segments** | Loyal: `79.90%` \| Returning: `17.97%` \| New: `2.13%` | Nearly four out of five orders come from repeat customers (`>10` prior purchases). |
| **Subscription Share** | Subscribers (`Yes`): `26.88%` \| Non-subscribers (`No`): `73.12%` | High repeat loyalty exists outside the paid subscription program—a major conversion gap. |

## Actionable Recommendations

- **Convert Loyal Non-Subscribers:** Target repeat non-subscribers (`79.90%` Loyal base vs. `26.88%` subscriber revenue share) with loyalty-to-subscription upgrade perks such as bundled Express Shipping.
- **Bundle High-Rated Entry Items:** Highlight top-rated items (`Gloves`, `Hat`, `Skirt`) in cross-sell bundles to lift basket size on `Standard` orders.
- **Test Free-Express Thresholds:** Set a free-Express threshold slightly above `$60` (for example, `$65`–`$70`) to encourage add-on items without hurting margin.

## Repository Structure

- `customer_shopping_behavior_analysis.ipynb` — Python audit, cleaning, category-wise median imputation, feature engineering, and PostgreSQL load
- `customer_behavior_queries.sql` — PostgreSQL queries verifying all business KPIs
- `customer_behavior_dashboard.pbix` — Interactive Power BI report file connected to `public.customer`
- `dashboard_preview.png` — Preview screenshot of the Power BI dashboard
- `shopping_trends.csv` — Source dataset (`3,900` purchase records, `18` columns)
- `README.md` — Project documentation, verified insights, and setup guide



## How to Reproduce Locally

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


