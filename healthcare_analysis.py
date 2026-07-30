# Healthcare data analysis - basic cleaning, exploration and charts.
# Each chart below matches one of the queries in 02_analysis_queries.sql.

import os
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import squarify

sns.set_theme(style="whitegrid")
os.makedirs("charts", exist_ok=True)

df = pd.read_csv("healthcare_data.csv")

# dates -> datetime so we can work out length of stay and admission months
df["admission_date"] = pd.to_datetime(df["admission_date"])
df["discharge_date"] = pd.to_datetime(df["discharge_date"])

# some records have discharge before admission, so treat those stays as missing
df["length_of_stay"] = (df["discharge_date"] - df["admission_date"]).dt.days
df.loc[df["length_of_stay"] < 0, "length_of_stay"] = np.nan

# simple age bands
df["age_group"] = pd.cut(df["age"], bins=[0, 17, 59, 120],
                         labels=["Child", "Adult", "Senior"])

print("Patients:", len(df))
print("Average age:", round(df["age"].mean(), 1))
print("Average bill:", round(df["bill_amount"].mean(), 2))
print("Records with invalid stay:", int(df["length_of_stay"].isna().sum()))

def save(name):
    plt.tight_layout()
    plt.savefig(f"charts/{name}", dpi=120)
    plt.close()

# 1. Patients per department  ->  horizontal bar
dept = df["department"].value_counts()
plt.figure(figsize=(10, 6))
sns.barplot(x=dept.values, y=dept.index, hue=dept.index, legend=False, palette="Blues_r")
plt.title("Number of Patients by Department"); plt.xlabel("Patients"); plt.ylabel("")
save("01_patients_by_department.png")

# 2. Patients per diagnosis  ->  lollipop chart
diag = df["diagnosis"].value_counts().sort_values()
plt.figure(figsize=(10, 6))
plt.hlines(y=diag.index, xmin=0, xmax=diag.values, color="silver")
plt.plot(diag.values, diag.index, "o", color="darkgreen")
plt.title("Number of Patients by Diagnosis"); plt.xlabel("Patients"); plt.ylabel("")
save("02_patients_by_diagnosis.png")

# 3. Gender split  ->  pie
gender = df["gender"].value_counts()
plt.figure(figsize=(7, 7))
plt.pie(gender.values, labels=gender.index, autopct="%1.1f%%", startangle=90,
        colors=sns.color_palette("pastel"))
plt.title("Patient Gender Split")
save("03_gender_split.png")

# 4. Patient status  ->  donut
status = df["status"].value_counts()
plt.figure(figsize=(7, 7))
plt.pie(status.values, labels=status.index, autopct="%1.1f%%", startangle=90,
        colors=sns.color_palette("Set2"), wedgeprops=dict(width=0.45))
plt.title("Patient Status Breakdown")
save("04_patient_status.png")

# 5. Age distribution  ->  histogram
plt.figure(figsize=(10, 6))
sns.histplot(df["age"], bins=30, color="teal")
plt.title("Age Distribution of Patients"); plt.xlabel("Age"); plt.ylabel("Patients")
save("05_age_distribution.png")

# 6. Bill amount distribution  ->  density curve
plt.figure(figsize=(10, 6))
sns.kdeplot(df["bill_amount"], fill=True, color="indianred")
plt.title("Distribution of Bill Amount"); plt.xlabel("Bill amount"); plt.ylabel("Density")
save("06_bill_distribution.png")

# 7. Revenue share by department  ->  treemap
rev = df.groupby("department")["bill_amount"].sum().sort_values(ascending=False)
labels = [f"{d}\n{v/1e6:.0f}M" for d, v in rev.items()]
plt.figure(figsize=(11, 6))
squarify.plot(sizes=rev.values, label=labels,
              color=sns.color_palette("crest", len(rev)), alpha=0.85)
plt.title("Revenue Share by Department"); plt.axis("off")
save("07_revenue_by_department.png")

# 8. Admissions by month  ->  line chart
months = df.groupby(df["admission_date"].dt.to_period("M")).size()
months.index = months.index.astype(str)
plt.figure(figsize=(11, 6))
plt.plot(months.index, months.values, marker="o", color="purple")
plt.title("Admissions by Month"); plt.xlabel("Month"); plt.ylabel("Admissions")
plt.xticks(rotation=45)
save("08_admissions_by_month.png")

print("Saved", len(os.listdir("charts")), "charts to charts/")
