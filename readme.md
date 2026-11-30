# **README – Ecommerce SQL Analysis**

## Overview

Using the original `ecommerce.csv` dataset stored in AWS, two SQL queries were developed and executed in Amazon Athena to generate separate analytical CSV files.

### 1\. Regional Leaders (`regional\_leaders.csv`)

Identifies the highest-revenue product category within each customer region.

**SQL techniques demonstrated:**

* Common Table Expressions (CTEs) to organize query logic.
* `GROUP BY`, `COUNT()`, and `SUM()` for data aggregation.
* `RANK()` to identify the highest-performing category in each region.
* Window functions to calculate total regional revenue.
* Percentage calculations to measure each leading category's contribution to regional revenue.

### 2\. Monthly Electronics Revenue (`monthly\_electronics\_revenue.csv`)

Analyzes monthly Electronics revenue and growth across customer regions.

**SQL techniques demonstrated:**

* CTEs to structure multi-step analysis.
* `WHERE` to filter specific product categories.
* `DATE\_TRUNC()` to aggregate transactions by month.
* `LAG()` to retrieve previous month's revenue.
* Calculations to determine revenue changes and month-over-month growth percentages.

## Output

Both queries were executed using Amazon Athena against the original `ecommerce` table. Their results were exported as separate CSV files, preserving the original dataset.

The project demonstrates practical SQL skills in data aggregation, filtering, ranking, CTEs, window functions, and analytical calculations.

