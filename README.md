# 🏅 Olympics Data Analysis (1976–2008)

### 📘 Project Overview

This project provides a **comprehensive analysis of Summer Olympic Games (1976–2008)** using **PostgreSQL, Power Query, and Power BI**.
The goal is to explore medal distribution trends, gender participation, and country-wise performance across decades through an automated data pipeline and interactive dashboard.

---

### 🧰 Tools & Technologies

* **PostgreSQL** – Data cleaning, transformation, and SQL-based analytics
* **Power Query** – Data shaping and integration between PostgreSQL and Power BI
* **Power BI** – Interactive visualization and KPI dashboard creation
* **CSV Dataset** – Raw historical data (1976–2008)

---

### ⚙️ Data Processing Workflow

1. **Data Import** – CSV loaded into PostgreSQL using the `COPY` command.
2. **Data Cleaning** – Duplicate removal, trimming text fields, and standardizing gender/medal values.
3. **SQL Analysis** – Aggregations, top performers, gender distribution, and yearly medal counts.
4. **Power Query** – Connection setup and transformation for Power BI visualization.
5. **Power BI Dashboard** – KPI-based insights, slicers for year, sport, and gender filters.

---

### 📊 Key Insights (from Dashboard)

* **Top 7 Countries:** USA, Soviet Union, Australia, Germany, China, Russia, East Germany
* **Top Athletes:** Michael Phelps, Nikolay Andrianov, Birgit Fischer, Alexei Nemov, Jenny Thompson
* **Most Popular Sports:** Aquatics, Athletics, Rowing, Hockey
* **Gender Participation:** 9,387 Men vs 5,928 Women
* **Total:** 5,016 Medals | 127 Countries | 28 Sports | 11,337 Athletes

---

### 📈 Visual Dashboard Features

* Country and athlete leaderboard
* Medal trends over time
* Gender-based participation charts
* Event and city-level medal distribution
* Dynamic slicers for year, sport, country, and gender

---

### 📁 Repository Structure

```
📂 olympics_Data_Analysis
 ┣ 📄 olympics_raw_data.csv
 ┣ 📄 olympics_Data_Analysis SQL.sql
 ┣ 📄 olympics_Data_Analysis Dashboard.pdf
 ┣ 📄 powerquery_steps.pq
 ┗ 📄 README.md
```

---

### 👨‍💻 Author

**Nitish Kumar**
*Data Analyst | SQL & Power BI Developer*

---

Would you like me to make this **README.md downloadable** (formatted Markdown file ready to upload to GitHub)?
I can also include **badges (PostgreSQL | Power BI | Data Analytics)** and a **dashboard preview image section** to make it look like a portfolio project.
