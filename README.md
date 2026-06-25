# 🏨 Hotel Booking Business Analytics

## 📖 Overview

This project presents an end-to-end business analytics solution for a hotel booking platform using **SQL, Python, and external weather data**. The objective was to analyze customer booking behaviour, identify revenue opportunities, investigate booking cancellations, and evaluate whether weather conditions influence cancellation rates.

The project combines **data cleaning, exploratory data analysis, SQL-based business problem solving, API integration, and business recommendations** to demonstrate practical analytics skills relevant to Business Analyst and Data Analyst roles.

---

## 🎯 Business Objectives

* Perform exploratory data analysis on hotel booking data.
* Assess data quality and identify inconsistencies.
* Analyze booking cancellations and identify key business drivers.
* Normalize the booking dataset into a relational database schema.
* Solve advanced business problems using SQL.
* Integrate historical weather data using the Open-Meteo API.
* Evaluate the relationship between weather conditions and booking cancellations.
* Provide actionable business recommendations based on analytical findings.

---

## 📊 Dataset

* **Source:** Hotel Booking Assessment Dataset
* **Total Records:** 12,000
* **Properties:** Multiple hotels across 10 Indian cities
* **Booking Channels:** OTA, Direct Website, Corporate Portal, Travel Agent

---

## 🛠️ Tech Stack

* Python
* Pandas
* NumPy
* Matplotlib
* Seaborn
* MySQL
* Open-Meteo API
* Google Colab

---

## 📌 Project Workflow

### 1. Data Exploration

* Performed data quality checks.
* Identified invalid stay durations.
* Analyzed customer review rating distributions.
* Estimated realized revenue from completed bookings.

### 2. Business Analysis

* Examined cancellation behaviour across booking channels.
* Identified high-risk cities and booking segments.
* Evaluated lead time and customer booking behaviour.
* Developed business recommendations to reduce cancellations.

### 3. SQL Analysis

* Designed a normalized relational database schema.
* Created Customers, Properties, and Bookings tables.
* Used joins, Common Table Expressions (CTEs), aggregation, and window functions.
* Identified the highest revenue-generating property in each city.
* Calculated repeat customer booking frequency using the `LAG()` window function.

### 4. Weather Impact Analysis

* Retrieved historical weather data using the Open-Meteo API.
* Merged booking and weather datasets.
* Evaluated cancellation behaviour during heavy rainfall and extreme temperature conditions.
* Visualized weather-related cancellation trends.

---

## 📈 Key Findings

* OTA bookings recorded the highest cancellation rate among all booking channels.
* Goa properties consistently experienced higher cancellation percentages compared to other cities.
* Heavy rainfall was associated with a higher booking cancellation rate than normal weather conditions.
* A total of **445 customers** had an average repeat booking interval of less than **30 days**, indicating a valuable repeat-customer segment.
* SQL analysis identified the highest revenue-generating property in every city using window functions.

---

## 💡 Business Recommendations

* Introduce flexible cancellation policies for high-risk booking segments.
* Improve pricing and promotional strategies for OTA bookings.
* Strengthen loyalty programs targeting frequent repeat customers.
* Incorporate weather forecasts into cancellation risk prediction models.
* Focus operational improvements on cities with consistently higher cancellation rates.

---

## 📷 Sample Visualizations

The repository includes:

* Cancellation Heatmap
* Weather Impact Analysis
* SQL Query Outputs
* Business Insight Visualizations

---

## 🚀 Skills Demonstrated

* Business Analytics
* Exploratory Data Analysis (EDA)
* SQL
* Database Design
* Window Functions
* Python
* API Integration
* Data Visualization
* Business Storytelling
* Problem Solving

---

## 👩‍💻 Author

**Knu Priya Ajariwal**
M.A. Economics | Delhi School of Economics
Aspiring Business Analyst | Data Analytics | SQL | Python | Power BI

