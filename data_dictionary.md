# Data Dictionary (selected fields)

The dataset contains customer demographic/credit fields, monthly bill and payment fields, repayment-status fields, and a next-month default target. See the original UCI dataset documentation for the complete authoritative definitions and code mappings.

| Field | Meaning in this project |
|---|---|
| `ID` / `id` | Dataset record identifier |
| `LIMIT_BAL` / `limit_bal` | Credit limit |
| `SEX` / `sex` | Encoded sex category |
| `EDUCATION` / `education` | Encoded education category |
| `MARRIAGE` / `marriage` | Encoded marital-status category |
| `AGE` / `age` | Age in years |
| `PAY_0` / `pay_0` | Most recent repayment-status field used in the dashboard |
| `PAY_2`–`PAY_6` | Other monthly repayment-status fields |
| `BILL_AMT1`–`BILL_AMT6` | Monthly bill statement amounts |
| `PAY_AMT1`–`PAY_AMT6` | Monthly payment amounts |
| `default_payment_next_month` | Target: 1 indicates default next month; 0 indicates no default |

## Repayment-status interpretation

The project uses the encoded repayment status values as supplied in the dataset. In the dashboard, `PAY_0` is shown as its numeric status code. Consult the UCI documentation before assigning business labels to individual codes.
