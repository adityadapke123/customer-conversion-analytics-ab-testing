# Customer Conversion & Experimentation Analytics

### A/B Testing | Statistical Analysis | Business Growth Intelligence

## Project Overview

An end-to-end data analytics project designed to evaluate customer conversion performance using A/B testing, statistical hypothesis testing, SQL, Python and Power BI.

The project analyzes 290,584 unique users to determine whether a newly designed landing page improves customer conversion compared to the existing landing page.

## Business Problem

An online business wants to introduce a new landing page to improve customer conversion. However, launching a new design without validating its effectiveness could negatively impact business performance.

The objective is to evaluate both landing pages using statistical evidence and recommend whether the business should launch the new page or retain the existing version.

## Dashboard Preview

![Power BI Dashboard](Dashboard_Preview.png)

## Tools and Technologies

| Tool | Application |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas and NumPy | Data manipulation and transformation |
| Statsmodels | Hypothesis testing and confidence intervals |
| MySQL | Business analysis and KPI calculations |
| Power BI | Executive dashboard and visualization |
| DAX | Calculated measures and business KPIs |

## Dataset

Source: [Udacity A/B Testing Dataset](https://github.com/igorstojanovic91/udacity-a-b-test)

- Original experiment records: 294,478
- Cleaned unique users: 290,584
- Countries: United States, United Kingdom and Canada
- Control group: Existing landing page
- Treatment group: New landing page

This project uses a public educational dataset to demonstrate a real-world business experimentation workflow.

## Project Workflow

### 1. Python Data Cleaning and EDA

- Inspected missing values and duplicate records.
- Identified inconsistent experiment assignments.
- Removed invalid assignments and duplicate users.
- Converted timestamps into datetime format.
- Merged country information with experiment records.
- Exported the cleaned dataset for further analysis.

### 2. SQL Business Analysis

- Calculated overall conversion metrics.
- Compared control and treatment group performance.
- Calculated conversion differences and relative lift.
- Analyzed country-wise conversion performance.
- Evaluated daily conversion trends.

### 3. Statistical Hypothesis Testing

Conducted a two-proportion Z-test to evaluate whether the difference between landing page conversion rates was statistically significant.

- Null hypothesis: Both landing pages have equal conversion rates.
- Alternative hypothesis: Both landing pages have different conversion rates.
- Significance level: 0.05
- Confidence level: 95%
- P-value: Approximately 0.19

The null hypothesis was not rejected because the p-value exceeded the significance level.

### 4. Power BI Dashboard

Developed an executive dashboard featuring:

- Total users
- Total conversions
- Overall conversion rate
- Relative conversion lift
- P-value
- Landing page performance comparison
- Daily conversion trends
- Country-wise conversion analysis
- Statistical findings and business recommendations

## Key Findings

| Business Metric | Result |
|---|---:|
| Total Users | 290,584 |
| Total Conversions | 34,753 |
| Overall Conversion Rate | 11.96% |
| Existing Page Conversion | 12.04% |
| New Page Conversion | 11.88% |
| Relative Lift | -1.31% |
| Conversion Difference | -0.16 percentage points |
| P-value | Approximately 0.19 |
| Statistical Significance | Not significant |

## Business Recommendations

- Retain the existing landing page for now.
- Avoid launching the new page without sufficient evidence of improvement.
- Investigate customer experience and usability improvements.
- Refine the new landing page and conduct another controlled experiment.
- Continue monitoring conversion performance.

## Repository Structure

| File | Description |
|---|---|
| Customer_Conversion_AB_Testing.ipynb | Python analysis and statistical testing |
| Customer_Conversion_Analysis.sql | SQL business analysis queries |
| Customer_Conversion_Analytics.pbix | Power BI dashboard |
| Dashboard_Preview.png | Dashboard screenshot |
| README.md | Project documentation |

## How to Reproduce the Analysis

1. Obtain the original CSV files from the dataset source.
2. Open the Python notebook in Jupyter Notebook or Google Colab.
3. Update the dataset paths and execute the notebook.
4. Export the cleaned dataset and import it into MySQL.
5. Execute the SQL analysis queries.
6. Open the Power BI file and update the data source path if required.

The raw and cleaned CSV files are not included in this repository.

## Project Limitations

- The dataset is educational and does not represent a verified commercial deployment.
- Revenue, profitability and customer acquisition costs are unavailable.
- Country-level comparisons are exploratory.
- Statistical insignificance does not establish that both landing pages are equally effective.
- Experiment assignment inconsistencies require further investigation in a production environment.

## Skills Demonstrated

- Python Data Analysis
- Data Cleaning and Validation
- Exploratory Data Analysis
- SQL Business Analysis
- A/B Testing
- Statistical Hypothesis Testing
- KPI Development
- Power BI and DAX
- Data Storytelling
- Evidence-Based Decision Making

## Conclusion

This project demonstrates how data analytics, statistical experimentation and business intelligence can be combined to evaluate customer conversion strategies and support informed business decisions.

## Author

**Aditya Laxman **

Data Analyst | SQL | Python | Power BI | Excel | Statistical Analysis
