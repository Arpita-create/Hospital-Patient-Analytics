# Healthcare Data Analytics

A beginner-friendly data analytics project on a hospital patient dataset
(17,498 records). The project uses **SQL** for cleaning and business queries,
and **Python (Pandas, NumPy, Matplotlib, Seaborn)** for exploration and charts.

## Dataset

`healthcare_data.csv` has one row per patient visit with these columns:

`patient_id, first_name, last_name, age, gender, phone, email, department,
diagnosis, treatment, admission_date, discharge_date, status, bill_amount`

Source: Kaggle - "Healthcare Data CSV" by datarspectrum.

## Project structure

```
.
├── 01_setup_and_cleaning.sql   # create the database, load the CSV, clean it
├── 02_analysis_queries.sql     # business analysis queries
├── healthcare_analysis.py      # Pandas/NumPy analysis + charts
├── healthcare_data.csv         # the dataset
├── requirements.txt
├── charts/                     # charts saved by the Python script
└── README.md
```

## Tools

- MySQL 8 (for the SQL part)
- Python 3.9+ with pandas, numpy, matplotlib, seaborn, squarify

## How to run

**SQL part**

1. Open `01_setup_and_cleaning.sql` in MySQL (VS Code SQLTools, MySQL Workbench,
   or the command line) and run it. It creates the `healthcare` database, loads
   the CSV into a `patients` table, runs some data-quality checks, and adds two
   helper columns (`length_of_stay` and `age_group`).
2. Run `02_analysis_queries.sql` to get the business results.

**Python part**

```
pip install -r requirements.txt
python healthcare_analysis.py
```

This prints a short summary and saves the charts into the `charts/` folder.

## Cleaning steps

- Checked for missing values and duplicate patient IDs (none found).
- Found 4,382 records where the discharge date was before the admission date.
  These are kept but flagged - their length of stay is set to blank so they
  don't distort the stay analysis.
- Added `length_of_stay` (discharge minus admission, in days).
- Added `age_group` (Child under 18, Adult 18-59, Senior 60+).

## What the analysis covers

- Patients and revenue by department
- Most common diagnoses and their average bills
- Gender and age-group breakdown
- Patient status (admitted / under treatment / discharged)
- Treatment types and their average cost
- Average length of stay by department
- Admissions over time (by month)

## Key insights

- Patients are spread fairly evenly across the seven departments, so total
  revenue tracks patient volume - Orthopedics leads on both.
- Average bills are similar across diagnoses (roughly 99k-103k), with Cancer
  the highest and "Healthy" visits the lowest.
- Adults (18-59) are the largest age group, followed by seniors, then children;
  the average patient age is about 45.
- Length of stay is broadly similar across departments.

*Note: this is a synthetic practice dataset, so the figures are for skill
demonstration rather than real medical conclusions.*

## Charts

Running the Python script saves 8 charts to `charts/`. Each one matches a query
from `02_analysis_queries.sql`, and each uses a style that suits its data:

1. Patients by department - bar chart
2. Patients by diagnosis - lollipop chart
3. Gender split - pie chart
4. Patient status - donut chart
5. Age distribution - histogram
6. Bill amount distribution - density curve
7. Revenue share by department - treemap
8. Admissions by month - line chart
