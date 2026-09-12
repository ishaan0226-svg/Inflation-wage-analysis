# Inflation, Wage Growth, and Purchasing Power Analysis

## Project Overview

This project analyzes U.S. economic data to understand the relationship between inflation, wage growth, and purchasing power over time. The goal is to determine whether wages have kept up with inflation and how changes in prices, wages, unemployment, and interest rates affect real purchasing power.

The project uses Python, SQL, and Tableau to clean economic time-series data, analyze trends, calculate inflation-adjusted wage measures, and present insights through a dashboard.

## Business/Economic Question

Have wages kept up with inflation, and how has purchasing power changed over time?

## Tools Used

- Python
- pandas
- Jupyter notebooks
- VS Code
- MySQL
- Tableau
- matplotlib
- seaborn
- scikit-learn
- statsmodels

## Data Sources

The project uses public economic data from FRED, including:

- Consumer Price Index
- Average Hourly Earnings
- Unemployment Rate
- Federal Funds Rate

## Project Structure

```text
inflation-wage-analysis/
│
├── data/
│   ├── raw/
│   └── cleaned/
├── notebooks/
├── sql/
├── tableau/
├── images/
├── README.md
└── requirements.txt
```

## Data Cleaning Summary

The raw economic datasets were downloaded from FRED and loaded into Python. Each dataset originally came as a separate time series, so the data was cleaned and merged into one monthly dataset using the `Date` column.

The cleaning process included:

- Renaming columns for readability
- Converting date fields to datetime format
- Merging CPI, wage, unemployment, and federal funds rate data
- Sorting the dataset by date
- Creating year and month columns
- Calculating year-over-year inflation rate
- Calculating year-over-year wage growth rate
- Creating a wage-inflation gap measure
- Creating a real wage index to estimate purchasing power over time
- Removing rows with missing calculated values

The final cleaned dataset was saved as:

`Data/Cleaned/inflation_wage_cleaned.csv`



## Inflation Trend Analysis Summary

After cleaning and merging the economic datasets, the next stage of the project focused on analyzing inflation trends over time. Inflation was measured using the year-over-year percent change in the Consumer Price Index.

The analysis included:

* summary statistics for inflation rate
* CPI trend over time
* year-over-year inflation rate over time
* average inflation rate by year
* highest inflation months
* lowest inflation months
* highest inflation years

### Key Findings

The average inflation rate in the cleaned dataset was about 2.54%. This shows that inflation generally stayed close to the 2–3% range across the full time period, but there were several major spikes and drops.

The highest inflation rate reached about 8.98%, showing a period of unusually strong price increases. The lowest inflation rate was about -1.96%, which suggests a brief period where prices declined compared to the previous year.

The inflation trend chart showed that inflation dropped sharply around 2009, which aligns with the financial crisis period. Inflation then stayed relatively moderate for much of the 2010s before rising sharply in 2021 and 2022.

The highest average inflation year in the dataset was 2022, with an average inflation rate of about 8.00%. Other high-inflation years included 2021, 2023, and 2008.

All this new data was saved as:

`Data/Cleaned/yearly_inflation_summary.csv`


### Why This Matters

This inflation analysis creates the foundation for the rest of the project. Understanding when inflation was high or low is important because the next stage compares inflation against wage growth. This will help determine whether workers’ wages kept up with rising prices or whether purchasing power weakened during high-inflation periods.



## Wage Growth Analysis Summary

After analyzing inflation trends, the next stage of the project focused on wage growth using average hourly earnings data. Wage growth was measured using the year-over-year percent change in average hourly earnings.

The analysis included:

* summary statistics for wage growth
* average hourly earnings over time
* year-over-year wage growth over time
* average wage growth by year
* highest wage growth months
* lowest wage growth months
* highest and lowest wage growth years
* an early comparison of wage growth and inflation

### Key Findings

The average wage growth rate in the cleaned dataset was about 3.15%. The highest wage growth rate reached about 8.10%, while the lowest wage growth rate was about 0.60%.

Average hourly earnings generally increased over time, showing that nominal wages rose across the time period. However, nominal wage growth alone does not show whether workers became better off, because wages must be compared against inflation.

The wage growth trend showed a major spike around 2020. This may reflect labor market disruption during that period rather than normal wage growth patterns.

When wage growth was compared against inflation, the chart showed that wages grew faster than inflation during some periods, but inflation rose much faster than wage growth during 2021 and 2022. This suggests that purchasing power may have weakened during high-inflation periods.

The highest wage growth years included 2022, 2020, 2023, and 2021. However, even though wage growth was strong in 2022, inflation was even higher during that year. This makes the wage-inflation gap an important measure for understanding whether wages actually kept up with prices.

### Why This Matters

This wage growth analysis builds on the inflation analysis by showing that rising wages do not always mean improved purchasing power. The next stage of the project will focus directly on real wages and the wage-inflation gap to determine when wages outpaced inflation and when inflation outpaced wage growth.



## Real Wage and Purchasing Power Analysis Summary

The next stage of the project focused on real wages and purchasing power. While wage growth shows how much average hourly earnings increased, it does not show whether workers were actually better off after accounting for inflation. To analyze this, the project used two key measures: the wage-inflation gap and the real wage index.

The wage-inflation gap was calculated as:

`Wage Growth Rate - Inflation Rate`

A positive gap means wages grew faster than prices, while a negative gap means prices grew faster than wages.

### Key Findings

The average wage-inflation gap in the cleaned dataset was about 0.61 percentage points. This suggests that wage growth was slightly higher than inflation on average across the full time period. However, the gap varied significantly across different years.

The best purchasing power years included 2020, 2009, 2015, 2019, and 2016. These were years when wage growth outpaced inflation by the largest margins.

The worst purchasing power year was 2022, with an average wage-inflation gap of about -2.62 percentage points. Other weak years included 2011, 2008, 2021, and 2012. These were periods when inflation rose faster than wages.

The real wage index showed that inflation-adjusted wages generally improved over time compared to the starting period. However, the index declined after the 2020 spike as inflation accelerated in 2021 and 2022. This suggests that purchasing power weakened during the high-inflation period, even though nominal wages continued to increase.

### Why This Matters

This analysis directly answers the main project question. Wages did increase over time, but they did not always keep up with inflation. During high-inflation periods, especially 2021 and 2022, prices rose faster than wages, which reduced real purchasing power.

This shows why inflation-adjusted analysis is important. Looking only at nominal wages can make workers appear better off, but comparing wages to inflation gives a more accurate picture of purchasing power.



## Correlation and Regression Analysis Summary

The next stage of the project explored relationships between inflation, wage growth, unemployment, interest rates, and purchasing power using correlation and regression analysis.

The analysis included:

* correlation matrix
* correlation heatmap
* inflation vs wage growth scatter plot
* unemployment vs wage growth scatter plot
* federal funds rate vs inflation scatter plot
* regression model for wage growth
* regression model for the wage-inflation gap

### Key Findings

The correlation analysis showed a moderate positive relationship between inflation and wage growth. This suggests that wage growth often increased when inflation increased, but the relationship was not strong enough to show that wages consistently kept up with prices.

The strongest relationship was between inflation and the wage-inflation gap. Inflation had a strong negative relationship with the wage-inflation gap, meaning that higher inflation was associated with weaker purchasing power.

The wage growth regression model had an R-squared value of about 0.319. This means that inflation, unemployment, and the federal funds rate explained about 31.9% of the variation in wage growth.

The wage-inflation gap regression model had an R-squared value of about 0.689. This means that the model explained about 68.9% of the variation in the wage-inflation gap. Inflation was the most important variable in this model and had a strong negative relationship with the wage-inflation gap.

### Why This Matters

This analysis adds statistical support to the main project finding. Wage growth and inflation are related, but wages do not always keep up with rising prices. The regression results show that high inflation is strongly associated with a weaker wage-inflation gap, which means purchasing power can decline even when nominal wages are increasing.

## SQL Analysis Summary

As part of the project, the cleaned economic dataset was imported into MySQL to perform SQL-based analysis. This step was used to show how SQL can be applied to public economic data, not just business transaction data.

The SQL analysis included:

- total record count and dataset date range
- average inflation rate, wage growth rate, and wage-inflation gap
- highest and lowest inflation years
- highest and lowest wage growth years
- years where inflation outpaced wage growth
- years where wage growth outpaced inflation
- best and worst purchasing power years
- real wage index trends by year
- unemployment and federal funds rate trends by year
- high-inflation months
- months where inflation was higher than wage growth

### Why This Matters

The SQL portion of the project reinforces the same findings from the Python analysis using database queries. It shows that the cleaned dataset can be queried to identify key economic patterns, including periods of high inflation, weak wage growth, and negative purchasing power pressure.

This also demonstrates that SQL can be used across different types of analysis, including both business transaction data and macroeconomic time-series data.

## Tableau Dashboard Summary

An interactive Tableau dashboard was created to summarize the main findings from the inflation, wage growth, and purchasing power analysis. The dashboard brings together the key economic indicators and trend charts into one final view.

The dashboard includes:

* Latest inflation rate
* Latest wage growth rate
* Latest wage-inflation gap
* Latest unemployment rate
* Wage growth vs inflation over time
* Wage-inflation gap over time
* Real wage index over time
* Year-over-year inflation rate over time
* Federal funds rate vs inflation over time

### Dashboard Insights

The dashboard shows that wage growth and inflation moved together during some periods, but inflation increased much faster than wages during 2021 and 2022. This caused the wage-inflation gap to become negative, suggesting that purchasing power weakened during the high-inflation period.

The real wage index shows that inflation-adjusted wages generally improved over the full time period, but there were noticeable declines after the 2020 spike as inflation accelerated. This reinforces the idea that nominal wage growth does not always mean workers are better off in real terms.

The federal funds rate chart provides additional economic context by showing how interest rates changed during high-inflation periods. This helps connect inflation trends to broader economic conditions.

### Dashboard Preview

![Inflation, Wage Growth, and Purchasing Power Dashboard](Tableau/inflation_wage_dashboard.png)

## Executive Summary

This project analyzed U.S. inflation, wage growth, and purchasing power trends using public economic data. The goal was to understand whether wages kept up with inflation and how real purchasing power changed over time.

The analysis found that average hourly earnings generally increased across the dataset, but wage growth did not always keep up with inflation. During certain periods, especially 2021 and 2022, inflation rose faster than wages, causing the wage-inflation gap to become negative. This suggests that workers experienced weaker purchasing power during high-inflation periods, even though nominal wages were still increasing.

The real wage index showed that inflation-adjusted wages improved over the full time period compared to the starting baseline, but the index declined after the 2020 spike as inflation accelerated. This reinforces the idea that nominal wage growth alone does not fully explain whether workers are better off.

Correlation and regression analysis provided additional support for this finding. Inflation had a strong negative relationship with the wage-inflation gap, meaning higher inflation was associated with weaker purchasing power. Overall, the project shows how Python, SQL, and Tableau can be used to analyze economic time-series data and communicate real-world business and economic insights.

## Key Economic Insights

### 1. Inflation varied significantly over time

Inflation was not constant across the dataset. The average inflation rate was about 2.54%, but inflation reached much higher levels during certain periods. The highest inflation period occurred around 2021 and 2022, with 2022 showing the highest average inflation rate in the dataset.

### 2. Wage growth was generally positive but not always enough

Average hourly earnings increased over time, and the average wage growth rate was about 3.15%. This shows that nominal wages generally rose across the dataset. However, rising wages do not automatically mean that workers gained purchasing power, because prices were also rising.

### 3. Purchasing power weakened during high-inflation periods

The wage-inflation gap showed that wages did not always keep up with inflation. The worst purchasing power year was 2022, when inflation rose faster than wage growth. This means that even though wages increased, prices increased more quickly, reducing real purchasing power.

### 4. Real wages improved over time but declined after the 2020 spike

The real wage index showed that inflation-adjusted wages generally improved compared to the starting period. However, the index declined after 2020 as inflation accelerated. This shows that real wages can fall even when nominal wages continue to rise.

### 5. Inflation had a strong negative relationship with the wage-inflation gap

The correlation and regression analysis showed that higher inflation was strongly associated with a lower wage-inflation gap. This supports the main finding that high inflation periods can weaken purchasing power when wage growth does not fully keep up with price increases.

### 6. Interest rates provided broader economic context

The federal funds rate helped provide context for how monetary policy changed during inflationary periods. Including interest rates made the analysis more complete by showing how inflation, wages, and broader economic conditions moved over time.


## Business Implications

### 1. Consumer purchasing power affects demand

When inflation rises faster than wages, consumers may have less real spending power. This can affect businesses because customers may reduce discretionary spending, become more price-sensitive, or shift toward lower-cost alternatives.

### 2. Wage pressure can affect business costs

High inflation can create pressure for businesses to raise wages so employees can keep up with rising living costs. This can increase labor costs, especially for companies in industries with large workforces or lower-wage roles.

### 3. Pricing decisions become harder during inflationary periods

When inflation is high, businesses may need to raise prices to cover higher costs. However, if wages are not keeping up, customers may be less able or willing to absorb those price increases. This creates a challenge between protecting profit margins and maintaining demand.

### 4. Inflation-adjusted analysis gives a clearer economic picture

Looking only at nominal wage growth can make it seem like workers are improving financially. However, comparing wage growth to inflation gives a more accurate view of real purchasing power. Businesses, policymakers, and analysts should use inflation-adjusted measures when evaluating economic conditions.

### 5. Economic dashboards can support better planning

A dashboard that tracks inflation, wage growth, real wages, unemployment, and interest rates can help businesses better understand the economic environment. This type of analysis can support decisions related to pricing, compensation, budgeting, and demand forecasting.


## Limitations

* The dataset is based on national-level economic indicators, so it does not show differences by state, city, industry, occupation, or income group.
* Average hourly earnings may not represent all workers equally because wage trends can differ across industries and job types.
* The real wage index is based on CPI and average hourly earnings, but it does not include taxes, benefits, household size, debt, or regional cost-of-living differences.
* The analysis uses historical economic data, so it cannot perfectly predict future inflation, wage growth, or purchasing power.
* The regression models show relationships between variables, but they do not prove direct causation.
* Some recent years may be based on incomplete data depending on the latest available observations.


## Future Improvements

Future improvements could include:

* comparing wage growth and inflation by industry
* analyzing regional differences in purchasing power
* adding median wage data to compare against average wage trends
* including household income data for a broader view of financial well-being
* testing additional economic variables such as labor force participation, consumer spending, or productivity
* building more advanced forecasting models for inflation and wage growth
* creating a more interactive Tableau dashboard with filters by time period
* comparing pre-pandemic and post-pandemic economic trends in more detail
* analyzing whether wage growth responds to inflation with a time lag
* expanding the regression analysis with additional variables and model diagnostics
