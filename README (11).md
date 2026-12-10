# Credit Risk Analysis | Python, MySQL & Power BI

## Project Overview

This project analyzes personal loan applicant data to explore the loan portfolio, borrower characteristics, and credit-risk patterns. It uses **Python** for data preparation and exploratory analysis, **MySQL** for business-focused SQL analysis, and **Power BI** for interactive reporting.

The Power BI report contains three pages:
1. **Loan Overview**
2. **Credit Risk Analysis**
3. **Applicants & Loan Analysis**

## Business Objectives

- Understand the overall loan application portfolio.
- Examine loan amounts and applicant distribution across states and city tiers.
- Compare applicant and default patterns across employment types.
- Explore how age groups and CIBIL score categories relate to credit risk.
- Analyze loan amounts and tenure across loan-purpose categories.
- Present portfolio metrics in an interactive dashboard.

## Tools & Technologies

| Tool | Usage |
|---|---|
| Python | Data preparation and exploratory data analysis |
| Pandas, NumPy | Data manipulation and analysis |
| Matplotlib, Seaborn | Exploratory data visualization |
| MySQL | SQL-based business analysis |
| Power BI | Interactive dashboard and reporting |
| DAX | Measures and KPI calculations |
| Git & GitHub | Version control and project documentation |

## Project Workflow

### 1. Python – Data Preparation & EDA

Python was used to inspect and prepare the dataset before analysis.

Typical activities in this stage include:
- Reviewing dataset structure, columns, and data types.
- Checking missing values and duplicate records.
- Examining numerical distributions and potential outliers.
- Cleaning and transforming fields where required.
- Exploring applicant, loan, and credit-related variables.

### 2. MySQL – Business Analysis

MySQL was used to query the loan data and investigate business questions, including:
- Applicant counts by employment type and geography.
- Loan amount analysis by state and loan purpose.
- Default-rate comparisons across applicant segments.
- Credit-score and applicant-segment analysis.
- Loan portfolio summaries for reporting.

### 3. Power BI – Interactive Dashboard

The Power BI report is organized into three analytical pages.

#### Page 1: Loan Overview

Provides a summary of the loan portfolio.

**KPI cards**
- Total Loan Applications
- Total Loan Amount
- Average Interest Rate
- Default Applicants
- Overall Default Rate
- Average CIBIL Score

**Visuals**
- Total applicants by employment type.
- Applicant distribution by default flag.
- Total loan amount by state.
- Total applicants by city tier.

**Available slicers:** State, Employment Type, Loan Purpose, City Tier, and Gender.

#### Page 2: Credit Risk Analysis

Explores default patterns across applicant segments.

**Visuals**
- Default rate by employment type.
- Total applicants by age group.
- Credit-score category and default-rate analysis.
- Total applicants by loan purpose.

**Analysis focus:** Compare credit-risk patterns across employment, age, credit-score, and loan-purpose segments.

#### Page 3: Applicants & Loan Analysis

Examines loan characteristics across different applicant segments.

**Visuals**
- Loan tenure by loan purpose.
- Average loan amount by city tier.
- Average loan amount by CIBIL score category.
- Total loan amount by loan purpose.

**Analysis focus:** Understand differences in loan size and tenure across loan-purpose, city-tier, and credit-score categories.

The report also includes page navigation and interactive slicers to support exploration across the report pages.

## Key Metrics

The Power BI report includes the following measures:
- Total Loan Applications
- Total Loan Amount
- Average Interest Rate
- Default Applicants
- Overall Default Rate
- Average CIBIL Score
- Total Applicants
- Default Rate
- Average Loan Amount

## Business Use Cases

The analysis can help a lending or financial-services team:
- Monitor the overall loan portfolio and default rate.
- Compare default patterns across employment categories.
- Review credit-score segments as part of borrower risk assessment.
- Understand loan demand by state, city tier, and loan purpose.
- Track loan amount and tenure patterns across applicant groups.

These are potential uses of the analysis; they should not be interpreted as proof of causation or as lending-policy recommendations without further validation.

## Repository Structure

Update the filenames below to match the files you upload to your repository.

```text
Credit-Risk-Analysis/
│
├── Dataset/
│   └── Personal_Loan_Risk.csv
│
├── Python/
│   └── Credit_Risk_Analysis.ipynb
│
├── SQL/
│   └── Credit_Risk_Analysis.sql
│
├── PowerBI/
│   └── Credit Risk Analysis.pbix
│
├── Screenshots/
│   ├── Loan_Overview.png
│   ├── Credit_Risk_Analysis.png
│   └── Applicants_Loan_Analysis.png
│
└── README.md
```

## Dashboard Preview

After adding screenshots to the `Screenshots` folder, you can display them here:


### Loan Overview

<img width="1197" height="679" alt="Page_1" src="https://github.com/user-attachments/assets/f7fac0c2-0364-46ac-a671-410d98759752" />

### Credit Risk Analysis

<img width="1203" height="676" alt="Page_2" src="https://github.com/user-attachments/assets/fc1903d1-14be-40b9-b47b-ca0fd113603e" />


### Applicants & Loan Analysis

<img width="1199" height="678" alt="Page_3" src="https://github.com/user-attachments/assets/0dddcd4f-6b1d-420b-9ee2-754270bfad23" />



## Skills Demonstrated

- Data cleaning and preprocessing
- Exploratory data analysis (EDA)
- Python data analysis
- SQL querying and business analysis
- KPI development and DAX
- Power BI dashboard development
- Data visualization and storytelling
- Translating business questions into analytical views

## Project Details

- **Project:** Credit Risk Analysis
- **Domain:** Banking, Financial Services & Insurance (BFSI)
- **Project Type:** End-to-End Data Analytics
- **Tools:** Python, MySQL, Power BI
- **Author:** Sarthak Gedam

---

If you find this project useful, feel free to explore the repository and share your feedback.
