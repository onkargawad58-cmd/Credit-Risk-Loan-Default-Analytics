# Project Documentation

## 1. Business question

How do historical repayment patterns and customer segments relate to next-month credit-card default in the UCI dataset?

## 2. Objective

Summarise the dataset, calculate default rates, compare selected segments, and present the results in a Power BI dashboard.

## 3. Workflow

1. **Excel:** inspected the dataset, removed the extra header row, checked for missing values and duplicate IDs, and created PivotTables.
2. **PostgreSQL:** loaded 30,000 records into `public.credit_risk`, checked the row count, and created aggregate views.
3. **Power BI:** imported the summary views and built KPI cards, four charts, and two slicers.

## 4. KPI definitions

- **Total customers:** number of rows in the dataset.
- **Defaulted customers:** sum of the binary target field.
- **Non-defaulted customers:** total customers minus defaulted customers.
- **Default rate:** average of the binary target multiplied by 100.

Formula:

`Default rate (%) = (Defaulted customers / Total customers) × 100`

## 5. Verified findings

The overall SQL result was 30,000 customers, 6,636 defaulted customers, 23,364 non-defaulted customers, and a 22.12% default rate.

The Excel gender PivotTable showed a 24.17% default rate for male records and 20.78% for female records. This is a descriptive difference in the dataset, not evidence that gender causes default.

## 6. Dashboard visuals

- KPI cards: total customers, defaulted customers, default rate, non-defaulted customers.
- Column chart: default rate by gender.
- Column chart: default rate by age group.
- Column chart: default rate by `PAY_0` repayment status.
- Bar chart: default rate by credit-limit group.
- Slicers: gender and age group.

## 7. Limitations and responsible interpretation

This project uses a public, historical, anonymised dataset. It does not represent live customer accounts or a real financial institution. The dashboard is descriptive and is not a validated lending decision or predictive model. Avoid treating segment differences as causal conclusions.
