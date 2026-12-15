# Credit Risk & Loan Default Analytics

A portfolio project analysing historical, anonymised credit-card customer data to understand repayment behaviour and next-month default patterns.

## Project overview
![Dashboard](docs/dashboard.png)
- **Dataset:** UCI Default of Credit Card Clients
- **Records analysed:** 30,000
- **Tools:** Excel, PostgreSQL, Power BI
- **Target field:** `default_payment_next_month`
- **Dashboard file:** [`power_bi/Credit_Risk_Analysis_BI_Dashboard.pbix`](power_bi/Credit_Risk_Analysis_BI_Dashboard.pbix) (open in Power BI Desktop)
- **Excel analysis:** [`excel/Credit_Risk_Analysis_excel.xls`](excel/Credit_Risk_Analysis_excel.xls) (raw data sheet plus pivot summaries)
- **Quick preview:** download [`docs/dashboard_preview.html`](docs/dashboard_preview.html) and open it in any browser

> **Important:** This is an educational portfolio analysis of a public historical dataset. It is not live banking data, a real bank engagement, or a production credit-scoring model.

## Key verified results

| Metric | Result |
|---|---:|
| Total customers | 30,000 |
| Defaulted customers | 6,636 |
| Non-defaulted customers | 23,364 |
| Overall default rate | 22.12% |
| Male default rate (Excel pivot analysis) | 24.17% |
| Female default rate (Excel pivot analysis) | 20.78% |

The gender difference is an observed association in this dataset; it does not establish causation.

## Dashboard contents

The Power BI report contains:
- KPI cards for total customers, defaulted customers, default rate, and non-defaulted customers
- Default rate by gender
- Default rate by age group
- Default rate by repayment status (`PAY_0`)
- Default rate by credit-limit group
- Gender and age-group slicers

**Model note:** The gender and age slicers were built from separate summary views. Unless relationships or shared dimensions are configured, they may not filter every visual on the page. Validate slicer interactions before presenting the report as fully interactive.

## Repository structure

```text
Credit_Risk_Analytics_GitHub_Starter/
├── README.md
├── .gitignore
├── sql/
│   └── credit_risk_views.sql
├── docs/
│   ├── project_documentation.md
│   ├── data_dictionary.md
│   ├── dashboard_preview.html
│   └── images/
├── power_bi/
│   ├── Credit_Risk_Analysis_BI_Dashboard.pbix
│   └── Credit_Risk_PowerBI_Theme.json
├── excel/
│   └── Credit_Risk_Analysis_excel.xls
└── data/
    └── ADD_DATASET_HERE.txt
```

## Dataset source

UCI Machine Learning Repository — Default of Credit Card Clients:
https://archive.ics.uci.edu/dataset/350/default+of+credit+card+clients

Download the dataset from the source and place your permitted local working copy in `data/`. Check the dataset's current licence/terms before redistributing the raw data. Do not commit personal, confidential, or restricted data.

## How to reproduce

1. Download the dataset from the UCI source above.
2. Import the cleaned CSV into PostgreSQL as `public.credit_risk`.
3. Run `sql/credit_risk_views.sql` in the `credit_risk_analysis` database.
4. In Power BI Desktop, connect to PostgreSQL and import the five views (and the base table only if you need row-level analysis).
5. Open `power_bi/Credit_Risk_Analysis_BI_Dashboard.pbix` (optional theme: View > Themes > Browse for themes > `Credit_Risk_PowerBI_Theme.json`).
6. Capture a dashboard screenshot and add it to this README or a `docs/images/` folder.

## Resume-ready summary

**Credit Risk & Loan Default Analytics | Excel, PostgreSQL, Power BI**
- Analysed 30,000 historical customer records to examine repayment behaviour and next-month default patterns.
- Used PostgreSQL queries and summary views to compare default rates across customer and repayment segments.
- Built a Power BI dashboard with KPI cards, charts, and slicers.
- Reported an overall default rate of 22.12% in the analysed dataset.

## Limitations

- The data is historical and anonymised.
- Results describe this dataset and should not be generalized to all banks or current borrowers.
- The project is descriptive analysis, not a validated predictive model.
- Category codes should be interpreted using the original UCI documentation.
