# Customer Conversion Analytics & A/B Testing

**Statistical Analysis | Customer Analytics | Business Intelligence**

An end-to-end data analytics project evaluating customer conversion performance and the effectiveness of a new landing page using Python, MySQL, statistical hypothesis testing and Power BI.

## Dashboard Preview

![Customer Conversion Analytics Dashboard](Dashboard_Preview.png)

## Business Problem

An online business wants to introduce a new landing page to improve customer conversion. However, launching a new design without validating its performance could negatively affect business outcomes.

The objective is to compare both landing pages using statistical evidence and recommend whether the business should launch the new page or retain the existing version.

## Business Objectives

- Measure overall customer conversion performance.
- Compare conversion rates between the control and treatment groups.
- Calculate conversion differences and relative lift.
- Evaluate whether the difference is statistically significant.
- Analyze conversion trends across countries and dates.
- Provide an evidence-based business recommendation.

## Dataset

**Source:** [Udacity A/B Testing Dataset](https://github.com/igorstojanovic91/udacity-a-b-test)

| Attribute | Details |
|---|---|
| Original Experiment Records | 294,478 |
| Cleaned Unique Users | 290,584 |
| Countries | United States, United Kingdom, Canada |
| Control Group | Existing landing page |
| Treatment Group | New landing page |

This project uses a public educational dataset to demonstrate a business experimentation and decision-making workflow.

## Tools and Technologies

| Tool | Application |
|---|---|
| Python | Data cleaning and exploratory analysis |
| Pandas and NumPy | Data manipulation and transformation |
| Statsmodels | Hypothesis testing and confidence intervals |
| MySQL | Business analysis and KPI calculations |
| Power BI | Dashboard development and visualization |
| DAX | Calculated measures and business KPIs |

## Analytical Workflow

### 1. Data Cleaning and Exploratory Analysis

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
- Evaluated daily conversion trends.

### 3. Statistical Hypothesis Testing

Conducted a two-proportion Z-test to determine whether the difference between landing page conversion rates was statistically significant.

- **Null Hypothesis (H0):** Both landing pages have equal conversion rates.
- **Alternative Hypothesis (H1):** Both landing pages have different conversion rates.
- **Significance Level:** 0.05
- **Confidence Level:** 95%
- **P-value:** 0.1899

Since the p-value exceeds 0.05, the null hypothesis was not rejected.

### 4. Power BI Dashboard

Developed a dashboard presenting:

- Total users and conversions
- Overall conversion rate
- Landing page performance comparison
- Relative conversion lift
- Daily conversion trends
- Country-wise conversion performance
- Statistical findings and business recommendations

## Key Findings

| Business Metric | Result |
|---|---:|
| Total Users | 290,584 |
| Total Conversions | 34,753 |
| Overall Conversion Rate | 11.96% |
| Existing Page Conversion Rate | 12.04% |
| New Page Conversion Rate | 11.88% |
| Relative Conversion Lift | -1.31% |
| Conversion Difference | -0.16 percentage points |
| P-value | 0.1899 |
| 95% Confidence Interval (New vs Old) | -0.3938 to +0.0781 percentage points |
| Statistical Significance | Not significant |

## KPI Definitions

- **Conversion Rate:** Converted users divided by total users.
- **Conversion Difference:** Treatment conversion rate minus control conversion rate.
- **Relative Lift:** Conversion difference divided by control conversion rate.
- **P-value:** Used to evaluate statistical evidence against the null hypothesis.
- **Confidence Interval:** A range of plausible values for the difference in conversion rates.

## Business Insights

### 1. Existing Page Performance

The existing landing page recorded a conversion rate of 12.04%, compared with 11.88% for the new page.

### 2. Negative Conversion Lift

The new page showed an observed relative conversion lift of -1.31%, indicating slightly lower conversion performance in the experiment.

### 3. Statistical Significance

The p-value of 0.1899 exceeds the significance level of 0.05. The 95% confidence interval also includes zero.

There is insufficient statistical evidence to conclude that the two landing pages have different conversion rates.

### 4. Business Decision

The experiment provides insufficient evidence to justify replacing the existing landing page with the new version.

## Business Recommendations

- Retain the existing landing page for now.
- Avoid launching the new page without sufficient evidence of improvement.
- Investigate potential customer experience and usability improvements.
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

1. Download the original CSV files from the dataset source.
2. Open the Python notebook in Google Colab.
3. Upload the required CSV files and execute the notebook.
4. Export the cleaned dataset and import it into MySQL.
5. Execute the SQL analysis queries.
6. Open the Power BI file and update the data source path if required.

The raw and cleaned CSV files are not included in this repository.

## Project Limitations

- The dataset is educational and does not represent a verified commercial deployment.
- Revenue, profitability and customer acquisition costs are unavailable.
- Country-level comparisons are exploratory.
- Statistical insignificance does not establish that both pages are equally effective.
- Experiment assignment inconsistencies require further investigation in a production environment.

## Skills Demonstrated

Python | SQL | Data Cleaning | Exploratory Data Analysis | A/B Testing | Hypothesis Testing | Confidence Intervals | KPI Development | Power BI | Business Analytics | Data Storytelling

## Author

**Aditya Laxman**
