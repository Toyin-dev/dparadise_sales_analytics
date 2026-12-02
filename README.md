# DParadise Sales Analysis

## Project overview
This project analyses sales transactions for DParadise Creations using Excel, Python (Pandas), and PostgreSQL. It covers data quality checks, cleaning, exploratory analysis, sales-channel and product performance, order behaviour, and SQL business questions.

> **Validation note:** The Python notebook and PostgreSQL table currently produce different record counts and some different KPI values. The notebook's saved outputs report 220 records/orders after its cleaning steps, while the PostgreSQL analysis reports 225 rows in `sales_raw`. For that reason, the findings below are labelled by analysis environment and should not be presented as one fully reconciled result set until both tools use the same cleaned dataset.

## Tools
- Microsoft Excel
- Python: Pandas, NumPy, Matplotlib, Seaborn
- PostgreSQL

## Project structure
```text
DParadise_Sales_Analysis/
├── data/
│   └── dparadise_ORIGINAL.xlsx
├── notebooks/
│   └── dparadise_eda.ipynb
├── sql/
│   ├── DParadise_Full_SQL_Portfolio.sql
│   ├── DParadise_Sales_Analysis_Clean.sql
│   └── original_uploaded_queries.sql
├── reports/
└── README.md
```

## Analysis completed

### Excel
The workbook contains the raw and working sales sheets, an EDA summary, pivot table, business questions, a cleaning log, and an answer key. The cleaning log documents issues including duplicate records, inconsistent and text-formatted dates, missing years, inconsistent category labels, and missing values.

### Python
The notebook includes:
- Initial data inspection and missing-value/duplicate checks
- Duplicate removal and text standardisation
- Numeric and date conversion, including recovery of yearless dates using 2026
- Handling missing `total_cost`, `channel`, and `payment_method` values
- Validation of revenue against quantity multiplied by unit price
- Product, channel, payment-method, monthly, order-size, and customer analysis
- Visualisations and business recommendations

Saved notebook outputs include:
- 220 orders/records after the notebook's cleaning workflow
- Total revenue: ₦549,200
- Average revenue per transaction: ₦2,496.36
- Product revenue: Zobo ₦321,600; Tigernut ₦116,600; Cakes ₦63,000
- Completed-order channel revenue: WhatsApp ₦247,600; Store ₦151,600; Physical Advert ₦77,200; Unknown ₦24,800
- Transfer was the leading payment method by completed revenue (₦289,900)
- September 2026 had the highest completed revenue (₦308,300); August had the lowest (₦38,800)
- Average completed order: about 3.05 units and ₦2,518.59

These are saved notebook outputs and should be rerun after confirming the final cleaned dataset.

### PostgreSQL
The SQL work covers data retrieval, filtering, aggregate functions, grouping, sorting, `HAVING`, and business-focused analysis.

Results reported from the PostgreSQL analysis:
- 225 rows in `sales_raw`
- Completed orders: 203 (90.22%)
- Cancelled orders: 11 (4.89%)
- Pending orders: 11 (4.89%)
- Average revenue per completed order: 2,545.32
- Highest completed-order revenue by channel: WhatsApp, ₦226,900
- Highest average revenue per completed order by product: Cakes, ₦5,727.27

## Business recommendations
- Maintain and further evaluate WhatsApp as an important sales channel.
- Investigate pending and cancelled orders to understand where sales are being lost.
- Review Cakes' high average completed-order revenue alongside total revenue and quantity before making stock or promotion decisions.
- Investigate unusually large orders and consider customer segmentation and loyalty incentives for repeat or bulk buyers.

## Important next validation step
Before publishing the project as a final, unified analysis, reconcile the Python and PostgreSQL datasets. In particular:
1. Confirm which rows are excluded as duplicates or summary rows.
2. Confirm the final row count and unique order count.
3. Apply the same rules for missing `channel` and `payment_method` values.
4. Rerun the notebook and SQL queries against the same cleaned records.
5. Update this README with one agreed set of KPIs.

## Notes
The Excel answer-key sheet describes the practice dataset as synthetic. Review the workbook and notebook outputs before publishing, and remove any information you do not want publicly visible.
