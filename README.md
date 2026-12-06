# Global Energy SQL Analysis

## Project Overview

A comprehensive SQL project analysing global energy consumption, electricity generation, renewable energy adoption, fossil fuel dependence and carbon emissions to support strategic energy planning and data-driven decision-making.

## Business Problems and Objectives

- Evaluate global energy demand and fossil fuel dependence.
- Identify renewable energy opportunities.
- Compare energy and environmental performance across countries.
- Identify historical trends and growth patterns.
- Improve data quality and reporting efficiency.

## Dataset and Tools

- **Source:** [Our World in Data – Energy](https://catalog.ourworldindata.org/energy/owid_energy/)
- **Records:** 19,494
- **Original columns:** 130
- **Geographical entities:** 260
- **Historical coverage:** 1700–2025
- **Primary analysis period:** 2000–2024
- **Tools:** SQL, SQLite, DB Browser for SQLite, Excel and GitHub.

## Methodology and Solutions

- Cleaned and transformed raw energy data.
- Identified missing values, duplicates and data quality issues.
- Developed business KPIs for electricity and energy performance.
- Applied joins, subqueries, CTEs and window functions.
- Analysed country performance, energy sources and historical trends.
- Designed advanced analysis using rolling averages, CAGR, ranking, views and indexing.

## Key Findings

### Global Electricity Performance (2024)

| Metric | Result |
|---|---:|
| Total electricity generation | 30,931.20 TWh |
| Fossil fuel generation | 18,275.50 TWh |
| Fossil fuel share | 59.09% |
| Renewable energy share | 31.94% |
| Nuclear energy share | 8.98% |
| Low-carbon electricity share | 40.91% |

- Fossil fuels remain the dominant source of global electricity.
- Renewable energy presents significant opportunities for further expansion.
- Approximately 56.59% of historical renewable electricity generation records were missing.
- Initial data validation identified no duplicate country-year records.

## Recommendations and Business Value

- Increase investment in renewable and low-carbon energy sources.
- Reduce fossil fuel dependence through energy diversification.
- Benchmark country performance to identify effective energy transition strategies.
- Improve data completeness and reporting reliability.
- Implement reusable SQL views to support efficient and consistent business reporting.

## Conclusion

This project demonstrates how SQL can transform complex energy datasets into actionable business insights, supporting sustainable energy planning, performance monitoring and informed decision-making.

## Author

**Olasunkanmi David Adisa**

MSc Big Data Analytics | Data Analyst

# Global Energy SQL Analysis

## Project Overview

A comprehensive SQL analytics project investigating global energy consumption, electricity generation, renewable energy adoption, fossil fuel dependence and carbon emissions.

The project transforms real-world energy data into actionable business insights to support strategic energy planning, sustainability initiatives and informed decision-making.

## Business Problems and Objectives

- Evaluate global energy demand and fossil fuel dependence.
- Identify renewable energy investment opportunities.
- Compare energy and environmental performance across countries.
- Identify historical trends and energy transition patterns.
- Improve data quality, reporting reliability and analytical efficiency.

## Dataset and Tools

| Description | Details |
|---|---|
| Data Source | [Our World in Data – Energy](https://catalog.ourworldindata.org/energy/owid_energy/) |
| Total Records | 19,494 |
| Original Columns | 130 |
| Geographical Entities | 260 |
| Historical Coverage | 1700–2025 |
| Primary Analysis Period | 2000–2024 |
| Tools | SQL, SQLite, DB Browser for SQLite, Excel and GitHub |

## Methodology and Solutions

- Cleaned and transformed raw energy data.
- Identified missing values, duplicates and data quality issues.
- Developed business KPIs for electricity and energy performance.
- Applied joins, subqueries, CTEs and window functions.
- Analysed country performance, energy sources and historical trends.
- Designed advanced analysis using rolling averages, CAGR, ranking, views and indexing.

## SQL Analysis

The project combines fundamental and advanced SQL techniques into eight structured analytical scripts.

| SQL Script | Purpose |
|---|---|
| [01. Data Preparation and Exploration](sql/01_Data_Preparation_and_Exploration.sql) | Data structure, missing values and duplicates |
| [02. Data Cleaning and Quality](sql/02_Data_Cleaning_and_Quality.sql) | Transformation and quality checks |
| [03. Business KPIs](sql/03_Business_KPIs.sql) | Global energy performance indicators |
| [04. Country and Energy Source Analysis](sql/04_Country_and_Energy_Source_Analysis.sql) | Country comparisons and energy mix |
| [05. Historical Trends and Rankings](sql/05_Historical_Trends_and_Rankings.sql) | Historical performance and rankings |
| [06. Advanced Energy Analysis](sql/06_Advanced_Energy_Analysis.sql) | Advanced CTEs, rolling averages and CAGR |
| [07. Views and Optimisation](sql/07_Views_and_Optimisation.sql) | Database views, indexes and efficiency |
| [08. Final Validation](sql/08_Final_Validation.sql) | Data integrity and analytical accuracy |

## Key Findings

### Global Electricity Performance — 2024

| Key Performance Indicator | Result |
|---|---:|
| Total Electricity Generation | 30,931.20 TWh |
| Fossil Fuel Generation | 18,275.50 TWh |
| Low-Carbon Electricity Generation | 12,654.72 TWh |
| Fossil Fuel Electricity Share | 59.09% |
| Renewable Electricity Share | 31.94% |
| Nuclear Electricity Share | 8.98% |
| Low-Carbon Electricity Share | 40.91% |

### Business Insights

- **Fossil Fuel Dependence:** Fossil fuels remain the dominant source of global electricity generation, accounting for approximately 59%.
- **Renewable Energy Opportunity:** Renewable sources contribute approximately 32% of global electricity, highlighting opportunities for further expansion.
- **Low-Carbon Transition:** Renewable and nuclear sources collectively account for approximately 41% of global electricity generation.
- **Data Availability:** Approximately 56.59% of renewable electricity generation records were missing across the full historical dataset.
- **Data Integrity:** Initial validation identified no duplicate country-year records.

## Recommendations

- Increase investment in renewable and low-carbon energy sources.
- Reduce fossil fuel dependence through energy diversification.
- Benchmark country performance to identify effective energy transition strategies.
- Monitor electricity carbon intensity alongside total emissions.
- Improve data completeness and reporting reliability.
- Implement reusable SQL views to support consistent and efficient business reporting.

## Repository Structure

- [Database](database/) — SQLite database containing raw and cleaned data.
- [Data](data/) — Raw dataset, cleaned dataset and source documentation.
- [SQL](sql/) — Selected fundamental and advanced SQL queries.
- `outputs/` — Planned analytical outputs and validation reports.

## How to Use

1. Download the [Global Energy SQLite Database](database/Global_Energy.db).
2. Open the database using DB Browser for SQLite.
3. Navigate to the SQL folder and select the relevant script.
4. Execute individual queries to reproduce the analytical results.

Use a backup database when executing data-changing statements.

## Conclusion

This project demonstrates how SQL can transform complex energy datasets into meaningful business intelligence, supporting sustainable energy planning, performance monitoring and evidence-based decision-making.

## Author

**Olasunkanmi David Adisa**

MSc Big Data Analytics | Data Analyst
