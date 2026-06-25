# TravClan Business Analyst Assessment

## Project Overview

This repository contains my submission for the TravClan Business Analyst Assessment.

The assessment focuses on:

- Exploratory Data Analysis (EDA)
- Business Insights
- SQL Problem Solving
- Weather API Integration
- Business Recommendations

---

## Project Structure

```
TravClan_Business_Analyst_Assessment
│
├── Dataset
│   └── hotel_bookings.csv
│
├── Images
│   ├── Cancellation_Heatmap.png
│   └── Weather_Analysis.png
│
├── Python
│   ├── Business_Analyst_Assessment.ipynb
│   └── Weather_Cancellation_Analyzer.ipynb
│
├── SQL
│   ├── schema.sql
│   └── analysis_queries.sql
│
├── README.md
└── Report.docx
```

---

## Section 1 – Exploratory Data Analysis

Performed exploratory analysis to identify booking trends, cancellation behaviour, seasonal effects, and booking channel performance.

Key analyses include:

- Cancellation rate by property city
- Cancellation rate by booking channel
- High-risk booking combinations
- Monthly cancellation trends
- Lead-time analysis

---

## Section 2 – Business Insights

Business observations include:

- OTA bookings contribute the highest cancellation volume.
- Goa records the highest cancellation rate among all cities.
- Longer booking lead times are associated with higher cancellations.
- Cancellation behaviour varies significantly across booking channels.

---

## Section 3 – SQL Challenge

Implemented SQL solutions using MySQL.

Included:

- Database schema design
- Normalized table creation
- Revenue analysis using Window Functions
- Customer booking gap analysis using LAG()

---

## Section 4 – Weather API Analysis

Integrated historical weather data using the Open-Meteo API.

Weather variables analysed:

- Maximum temperature
- Minimum temperature
- Rainfall

Business findings:

- Heavy rainfall days show higher booking cancellation rates.
- Extreme temperatures exhibit a slightly higher No-Show rate.

---

## Tools Used

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- MySQL
- Open-Meteo API
- Google Colab

---

## Author

Knu Priya Ajariwal