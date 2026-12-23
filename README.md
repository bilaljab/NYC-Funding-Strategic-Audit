# NYC Public Funding: Strategic Audit of a $4.99B Portfolio

## 🚀 Executive Impact
- **Audit Scope:** Conducted a comprehensive strategic audit of the NYC City Council’s discretionary funding portfolio (2009–2021), analyzing **$4.99 Billion** in public spending across **97,000 transactions** and **5,142 organizations**.  
- **End-to-End Engineering:** Engineered a robust data pipeline (**Python → MySQL → Power BI**), transforming raw financial data into a governance-ready oversight framework.  
- **🔎 Critical Finding:** Found that **82% ($4.10B of $4.99B)** of total funding had no program name recorded in the source data (labeled "General Program" during cleaning)—revealing a massive transparency blind spot that prevents granular social ROI measurement.  
- **Strategic Outcome:** Delivered data-backed governance recommendations to replace the "black box" with mandatory program-level visibility and standardized data entry protocols.  

![NYC Council Project Cover](Visuals/cover_slide.jpg)  
*Cover slide from the presentation deck*

---

## 🛠️ Technical Deep Dive (The "How")

### 1. Data Engineering (Python / Pandas)
- **Automated Cleaning:** Developed Python scripts using Pandas to handle missing values, standardize organization naming conventions, and filter transactions for high-impact records.  
- **Validation:** Reconciled record counts and funding totals across Python, SQL, and Power BI to ensure **100% data integrity**.

### 2. Relational Modeling (MySQL)
- **Normalization:** Designed and implemented a relational database schema to reduce redundancy.  
- **Star Schema Design:** Structured the data into a central Fact Table (`funding_transactions`) linked to four Dimension Tables (`Organizations`, `Agencies`, `Locations`, `Programs`).  

![Data Model Star Schema](Visuals/data_model.png)  
*Star Schema diagram*

### 3. Business Intelligence & Analytics (Power BI)
- **Analytical Optimization:** Established relational links via Unique IDs in Power BI to optimize filtering and DAX performance.  
- **Interactive Oversight:** Developed a dashboard featuring KPI cards for total funding, map-based geographic allocation, and funding lifecycle tracking.  

![Power BI Dashboard Overview](Visuals/dashboard_main.png)  
*Power BI dashboard overview. This screenshot is from an earlier version: its "Top 5 Funded Programs" table has a Borough column that showed BRONX on every row. The column is removed in `Dashboard.pbix`.*

---

## 💡 Strategic Recommendations
Based on the data evidence and following the Pyramid Principle:

1. **Mandate Granularity:** Enforce mandatory specific program names (e.g., "Youth Literacy") to close the **82% program-name gap**.  
2. **Standardize Entry:** Implement uniform naming conventions at the source system level to prevent data fragmentation.  
3. **Periodic Audits:** Establish semi-annual data quality audits to ensure long-term accountability and fiscal transparency.  

![Discovery Classification Gap](Visuals/program_name_gap.png)  
*Share of funding with no program name recorded*

---

## 📂 Repository Structure

### Data
- `City_Council_Discretionary_Funding_20260216.csv` — Original Council dataset
- `City_Council_Discretionary_Funding_20260216_cleanced.csv` — Dataset post-Python cleaning
- `final_transactions.csv` — Normalized fact table for SQL

### Scripts
- `Data-Cleaning.ipynb` — Pandas transformation logic
- `schema.sql` — Database & table definitions
- `nyc_funding_EDA.sql` — Exploratory queries

### Dashboard
- `Dashboard.pbix` — Consulting-style dashboard
- `NYC_SlideDeck.pptx` — Consulting-style presentation

### Visuals
- `dashboard_main.png` — Power BI interface screenshot
- `data_model.png` — Data model structure diagram


---

## 📁 Data Source
The dataset used in this project is sourced from NYC Open Data:  
- **Dataset Name:** City Council Discretionary Funding  
- **Description:** Contains comprehensive records of funding transactions and geographic distribution across NYC boroughs (2009–2021)  

---

## 👤 Author
**Bilal Jabasini**

*Data Analyst*  

📫 **Connect with me:** 

[GitHub Profile](https://github.com/bilaljab)  | [Email](mailto:bilal.jabasini@gmail.com) | [Linkedin](https://www.linkedin.com/in/bilal-jabasini)  

This project is part of my **Data Analytics Portfolio**.


