# Housing Affordability Analysis

## Overview
This project analyzes global housing affordability trends by comparing house prices and income levels across multiple countries.

The goal is to understand how housing affordability has changed over time and identify potential housing bubble risks.

---

## Tools & Technologies
- PySpark (data processing & feature engineering)
- SQL (PostgreSQL via DBeaver)
- Power BI (data visualization)

---

## Data Pipeline
1. Raw housing affordability dataset collected
2. Data cleaned and processed using PySpark
3. New features engineered:
   - Price Growth (%)
   - Affordability Change
   - Previous Year Metrics
4. Housing bubble risk model developed

---

## Risk Model
A scoring system was created using:
- Price growth rate
- Changes in affordability
- Affordability ratio levels

Countries were classified into:
- Low Risk
- Medium Risk
- High Risk

---

## Key Insights
- Most countries fall under Low Risk, indicating stable housing markets
- Some countries show Medium Risk, suggesting rising affordability pressure
- A small number of countries are classified as High Risk, indicating potential housing bubbles

---

## Project Structure
- `/data` → raw and processed datasets
- `/notebook` → PySpark data pipeline
- `/sql` → SQL queries and outputs
- `/dashboard` → Power BI dashboard and visuals

---

## Dashboard
Power BI dashboard included in the `dashboard` folder.

---

## Conclusion
This project demonstrates how data engineering and analytical modeling can be used to identify early signs of housing market instability.

---

## Author
Mckenzie Makwela
