# Manufacturing Performance & Energy Analysis | SQL  Mini-Project

## Overview

This mini-project uses **MySQL** to explore production, machine reliability, maintenance events, product quality, and energy consumption in a small **synthetic manufacturing dataset**. It was created as a practical revision of beginner and intermediate SQL, with an emphasis on translating operational data into useful management questions.

## Business question

**Which machine should management investigate first to improve production quality and energy performance?**

The analysis also explores production history, operating temperatures, machine-level totals, and a combined production-and-maintenance event timeline.

## Dataset

The database `manufacturing_sql_data.sql` contains three tables:

| Table | Description | Rows |
| --- | --- | ---: |
| `machines` | Machine IDs, names, and production lines | 3 |
| `production_runs` | Production dates, shifts, output, defects, temperature, and energy | 12 |
| `maintenance_events` | Maintenance dates, types, and downtime hours | 4 |

**Data source:** A small synthetic dataset prepared for SQL practice, **not real factory measurements**.

## Tools and methods

- **MySQL Community Server** and **MySQL Workbench**
- Initial data exploration and basic data-quality checks
- `SELECT`, `DISTINCT`, `WHERE`, `ORDER BY`, `LIMIT`, and column aliases
- `JOIN`, `GROUP BY`, `HAVING`, and aggregation functions
- String functions and `CASE` statements
- Subqueries, `ROW_NUMBER()` window functions, and `UNION ALL`

## Key performance indicators

- **Overall defect rate (%)** = `SUM(defective_units) / SUM(units_produced) * 100`
- **Good units** = `SUM(units_produced) - SUM(defective_units)`
- **Energy per good unit (kWh/unit)** = `SUM(energy_kwh) / good_units`

Rates are calculated from machine-level totals rather than by averaging individual run percentages.

## Results

| Machine | Units produced | Defective units | Defect rate | Total energy (kWh) | Energy per good unit (kWh/unit) |
| --- | ---: | ---: | ---: | ---: | ---: |
| Press B | 398 | 34 | 8.54% | 1,210 | 3.32 |
| Cutter C | 558 | 16 | 2.87% | 1,051 | 1.94 |
| Press A | 470 | 12 | 2.55% | 964 | 2.10 |

**Main finding:** Press B has the highest observed defect rate and energy use per good unit in the sample. It is the strongest candidate for a **follow-up investigation** into operating conditions, maintenance, and quality performance.

**Important limitation:** These machines do not necessarily perform equivalent processes. The results are descriptive, based on only 12 synthetic production runs, and do not establish causal relationships or prove that one machine is intrinsically less energy-efficient.

## Repository files

- `README.md`- project context, methods, and findings (this file) 
- `manufacturing_sql_data.sql` - creates and populates the synthetic practice database; **rerunning resets this practice database**
- `manufacturing_analysis-SQL.sql` - my completed SQL revision exercises and final KPI query 

## How to run

1. Open `manufacturing_sql_data.sql` in MySQL Workbench and execute it to create the practice database. **Do not rerun it if you want to preserve changes to that database.**
2. Open `manufacturing_analysis-SQL.sql` in a new SQL editor tab.
3. Connect to MySQL and select the `manufacturing_sql_data.sql` schema, or add `USE manufacturing_sql_data;` at the beginning of the analysis script.
4. Execute the queries individually to explore the results.

## What I learned

This exercise helped me practise writing SQL queries independently, fix syntax and calculation errors, compare production performance using normalised KPIs, and turn query results into a concise operational recommendation.


