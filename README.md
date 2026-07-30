

## Project Overview

This project presents an end-to-end analysis of a synthetic hospital patient dataset containing **17,498 records**.

The project uses:

* **SQL** for database creation, data-quality checks, cleaning, transformation, and business queries
* **Pandas and NumPy** for exploratory data analysis
* **Matplotlib and Seaborn** for data visualization


The analysis focuses on patient demographics, hospital departments, diagnoses, treatments, billing, admission status, and length of stay.

> The dataset is synthetic and intended for learning and portfolio demonstration. The results should not be interpreted as real medical findings.

---

## Dataset

The project uses the **Healthcare Data CSV** dataset published by **datarspectrum** on Kaggle.

Each row represents a patient visit.

### Available Columns

```text
patient_id
first_name
last_name
age
gender
phone
email
department
diagnosis
treatment
admission_date
discharge_date
status
bill_amount
```

---

## Project Structure

```text
Health Data Analytics/
│
├── 01_setup_and_cleaning.sql
├── 02_analysis_queries.sql
├── healthcare_analysis.py
├── healthcare_data.csv
├── requirements.txt
├── README.md
│
└── charts/
    ├── 01_patients_by_department.png
    ├── 02_patients_by_diagnosis.png
    ├── 03_gender_split.png
    ├── 04_patient_status.png
    ├── 05_age_distribution.png
    ├── 06_bill_distribution.png
    ├── 07_revenue_by_department.png
    └── 08_monthly_admissions.png
```

---

## Tools and Technologies



| Tool        | Purpose                                 |
| ----------- | --------------------------------------- |
| MySQL 8     | Data cleaning and analysis queries      |
| Python 3.9+ | Data analysis and visualization         |
| Pandas      | Data loading, cleaning, and aggregation |
| NumPy       | Numerical operations                    |
| Matplotlib  | Core chart creation                     |
| Seaborn     | Statistical visualization               |                |
| VS Code     | Project development                     |

---

## Data-Cleaning Process

The dataset was examined and prepared using both SQL and Python.

### Cleaning Steps

* Checked for missing values
* Checked for duplicate patient IDs
* Converted admission and discharge fields into valid date formats
* Identified records with invalid date sequences
* Calculated patient length of stay
* Created patient age groups
* Verified billing values
* Standardized the dataset for analysis

### Date-Quality Finding

A total of **4,382 records** had a discharge date earlier than the admission date.

These records were retained because this is a practice dataset. However, their calculated length of stay was set to blank so that invalid values would not distort the analysis.

### Engineered Columns

#### Length of Stay

```text
discharge_date - admission_date
```

#### Age Groups

| Age          | Group  |
| ------------ | ------ |
| Below 18     | Child  |
| 18–59        | Adult  |
| 60 and above | Senior |

---

## SQL Analysis

The SQL section contains straightforward queries without window functions.

The analysis includes:

* Total patient records
* Patients by department
* Revenue by department
* Patients by diagnosis
* Average bill by diagnosis
* Gender distribution
* Age-group distribution
* Patient status distribution
* Treatments and average treatment cost
* Average length of stay by department
* Monthly admission trends

### Example Query

```sql
SELECT
    department,
    COUNT(*) AS total_patients,
    ROUND(SUM(bill_amount), 2) AS total_revenue
FROM patients
GROUP BY department
ORDER BY total_revenue DESC;
```

---

## Python Analysis

The Python script performs the following tasks:

1. Loads the healthcare dataset
2. Reviews the dataset structure
3. Handles date columns
4. Calculates length of stay
5. Creates patient age groups
6. Produces summary statistics
7. Generates and saves eight visualizations

Run the script using:

```bash
python healthcare_analysis.py
```

The generated images are saved automatically inside the `charts` folder.

---

## Visualizations

### 1. Patients by Department

A bar chart comparing patient volume across hospital departments.

![Patients by Department](charts/01_patients_by_department.png)

---

### 2. Patients by Diagnosis

A lollipop chart showing the most common diagnoses in the dataset.

![Patients by Diagnosis](charts/02_patients_by_diagnosis.png)

---

### 3. Gender Distribution

A pie chart showing the proportion of patients by gender.

![Gender Distribution](charts/03_gender_split.png)

---

### 4. Patient Status

A donut chart comparing admitted, discharged, and under-treatment patients.

![Patient Status](charts/04_patient_status.png)

---

### 5. Age Distribution

A histogram showing the distribution of patient ages.

![Age Distribution](charts/05_age_distribution.png)

---

### 6. Bill Amount Distribution

A density chart illustrating the spread of hospital bill amounts.

![Bill Amount Distribution](charts/06_bill_distribution.png)

---

### 7. Revenue Share by Department

A treemap comparing each department's contribution to total hospital revenue.

![Revenue by Department](charts/07_revenue_by_department.png)

---

### 8. Monthly Admissions

A line chart showing patient admission trends over time.

![Monthly Admissions](charts/08_monthly_admissions.png)

---

## Key Insights

### Department Performance

Patients are distributed relatively evenly across the seven hospital departments. Therefore, departments with higher patient volumes also tend to generate more revenue.

**Orthopedics records the highest patient volume and total revenue.**

### Diagnosis and Billing

Average bill amounts are relatively similar across diagnoses, generally ranging from approximately **99,000 to 103,000**.

* Cancer records the highest average bill
* Healthy visits record the lowest average bill

### Patient Demographics

* Adults aged 18–59 form the largest patient group
* Seniors are the second-largest group
* Children represent the smallest group
* The average patient age is approximately 45 years

### Length of Stay

Average length of stay is broadly similar across hospital departments after excluding records with invalid date sequences.

### Revenue Pattern

Departmental revenue is mainly influenced by patient volume because average bill values do not vary substantially between departments and diagnoses.

---

## How to Run the Project

### 1. Download the Dataset

Download `healthcare_data.csv` from the Kaggle dataset page and place it inside the project folder.

### 2. Install Python Libraries

```bash
pip install -r requirements.txt
```

### 3. Run the SQL Cleaning Script

Open the following file in MySQL Workbench, VS Code SQLTools, or the MySQL command line:

```text
01_setup_and_cleaning.sql
```

The script will:

* Create the `healthcare` database
* Create the `patients` table
* Load the CSV file
* Run data-quality checks
* Add `length_of_stay`
* Add `age_group`

### 4. Run the SQL Analysis

```text
02_analysis_queries.sql
```

### 5. Run the Python Analysis

```bash
python healthcare_analysis.py
```

---

## Requirements

```text
pandas
numpy
matplotlib
seaborn
squarify
```

---

## Skills Demonstrated

* SQL data cleaning
* SQL aggregate queries
* Database creation and CSV loading
* Exploratory data analysis
* Pandas data manipulation
* NumPy numerical operations
* Data-quality assessment
* Feature engineering
* Data visualization
* Healthcare business analysis
* Insight generation
* Project documentation

---


---

## Disclaimer

This project uses a synthetic practice dataset. Patient names, diagnoses, treatments, billing figures, and hospital records do not represent actual individuals or healthcare institutions.

The project is intended only for data-analysis learning and portfolio demonstration.



### Developed as a Healthcare Data Analytics Portfolio Project

<img src="https://capsule-render.vercel.app/api?type=waving&height=120&section=footer&color=gradient" width="100%"/>

</div>
