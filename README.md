# Rebecca Hawes - Data Analyst Portfolio

### About

Welcome, I'm Rebecca. I have an analytical background and Master's degree in Forensic Science (MSci) and am currently using those skills to transfer into the world of Data Analytics! Forensic Science trained me to approach complex problems in a methodical and analytical way, maintaining data integrity, and translating findings into clear, defined conclusions. I also built a strong foundation in structured problem-solving, quantitative analysis and relational databases. Using these skills, I want to uncover trends, answer complex questions and support evidence-based decisions from data!

I am currently completing the Google Data Analytics Professional course on Coursera, I have completed the fundamentals of dbt and I am also working on learning other languages such as R and Python. All certificates can be found below. I mainly specialise in SQL using PostgreSQL for data cleaning, schema design, and exploratory analysis.

Whether working independently or collaborating across teams, I enjoy investigating messy datasets to find the patterns that matter. I am currently seeking an Entry-Level Data Analyst role where I can bring strong analytical rigour and a keen eye for detail. 

Below will contain a repository to showcase the skills I have learnt and developed, share projects and gather feedback in Data Analytics.

---
## Table of Contents
- [Technical Skills](#Technical-Skills])
- [Portfolio Projects](#Portfolio-Projects)
    - [SQL](#SQL)
        - [UK Police Stop and Search Analysis (2025-2026)](#UK-Police-Stop-and-Search-Analysis-(2025–2026))
    - [Python](#Python)
    - [R](#R)
- [Education](#Education)
- [Contact/Links](#Contact/Links)


## Technical Skills

- **Databases & Transformations:** PostgreSQL, BigQuery, SQLite, dbt Fundamentals
- **Languages & Tools:** SQL, R *(in progress)*, Python *(in progress)*, Google Sheets and Excel, VS Code, Git & Github
- **Data Visulisations:** Tableau *(in progress)*, Power BI *(in progress)*
- **Certifications:**
    - [*dbt Fundamentals*](https://learn.getdbt.com/courses/dbt-fundamentals) - dbt Labs
    - [*Google Data Analytics Professional Certificate*](https://www.coursera.org/professional-certificates/google-data-analytics) - Coursera 
    - [*Essential Design Principles for Tableau*](https://www.coursera.org/learn/dataviz-design) - Coursera *(in progress)*
    - [*Expressway to Data Science: Python Programming Specialisation*](https://www.coursera.org/specializations/python-programming-data-science) - Coursera *(in progress)*
    - [*Databases and SQL for Data Science with Python*](https://www.coursera.org/learn/sql-data-science) - Coursera *(in progress)*


## Portfolio Projects

### *SQL*

## [UK Police Stop and Search Analysis (2025–2026)](https://github.com/BeccaH98/Data-Analyst-Portfolio/tree/main/UK_Police_Force_Stop_And_Search_25_26)

An end-to-end data analysis project examining **490,063** stop and search records across **41** UK police forces using **Python** for data consolidation and **PostgreSQL** for data cleaning, validation, and exploratory SQL analysis.

Data Source: UK Home Office / Police UK Open Data https://data.police.uk/data/, covering 12 months of Stop and Search records across all UK police forces (September 2025 - September 2026). Due to GitHub file size limits, the consolidated master CSV is excluded from version control; all SQL cleaning, transformation, and analysis scripts are provided in this repository


---

## Project Overview & Business Questions

The goal of this project is to evaluate operational patterns, disposal outcomes, legislative usage, and demographic distributions across UK stop and search records by answering six core analytical questions:

1. **Force Volume:** Which police forces conduct the highest and lowest volumes of stops and searches?
2. **Disposal Outcomes & Hit Rates:** What are the most common outcomes, and how often is an outcome directly linked to the original object of search?
3. **Search Reasons:** What are the primary reasons for searches, and which reasons yield the highest vs. lowest arrest and linked-object rates?
4. **Demographics:** How do search volumes and arrest rates break down across gender, age range, officer-defined ethnicity, and self-defined ethnicity?
5. **Monthly Trends:** How do search volumes fluctuate month over month, and when do seasonal peaks and troughs occur?
6. **Legislation:** Which statutory powers are most commonly used nationally, and how does primary legislation vary by police force?

## Methodology 
- Importation and cleaning: Merged multi-month (September 2025 - 2026) csv data files from data.police.uk; Standardised missing fields to 'Not Stated' using the COALESCE clause. Used CAST (::) clause in PostgreSQL to cast the dates to DATE.
- Analysis: Used COUNT(*), FILTER (WHERE..), OVER() and OVER(PARTITION BY..), HAVING, DATE_TRUNC, DISTINCT ON, GROUP BY and ORDER BY

## Outcomes
 - Metropolitan has the highest stop and search rate of 118,980 searches accounting for 24.28% of the data
 - 65.90% (322,960) resulted in no further action and 15.07% (73,850) in arrests
 - Nationally, 21.10% of searches linked to the reason the search was being done (object)
 - Controlled Drugs accounted for 56.17% (275,253) of searches
 - Stolen Goods accounted for the highest arrest rate of 24.32% (51,686 searches)
 - Males made up 78.19% (383,191) of searches with an arrest rate of 15.74%
 - Over 34 year olds had the highest volume of searchs with 27.88%
 - 59.76% of searched individuals were visually classified as White by officers
 - 48.99% of searched individuals were White - English/Welsh/Scottish/Northern Irish/British
 - April 2026 has the highest month of searches at 46,165 nationally
 - Misuse of Drugs Act 1971 (Section 23) was the most used legislation at 61.84% of all stop and searches with 39 out of 41 of the police forces. 

 Notes: Lower volumes in August–September 2026 reflect typical Home Office open-data publication delays rather than a true operational drop. Data 'not stated' or missing could be due to individual refusal due to PACE Code A, Vehicle-only searches, Schema differences or Privacy anonymisation but could not be determined with certainty. 

### *Python*
*Projects coming soon*

### *R*
*Projects coming soon*

## Interactive Dashboard

[![UK Police Stop & Search Dashboard](Tableau/Police-Dashboard-Preview.png)](https://public.tableau.com/shared/M9NR4Z4DT?:display_count=n&:origin=viz_share_link)


## Education

**University of Kent (2019 - 2024)**
- MSci, Forensic Science (First Class)
- BSc, Forensic Science (First Class)
- Foundation, Forensic Science (First Class)

**Open/Virtual Studies (2026)**
- Coursera
- dbt

## Contact/Links
- [*GitHub*](https://github.com/BeccaH98)
- [*LinkedIn*](https://www.linkedin.com/in/rebecca-hawes-2112b1231/)
- [*Tableau*](https://public.tableau.com/app/profile/rebecca.hawes/vizzes)


## Certificates and Badges

### Coursera
#### Google Data Analytics Professional Certificates:
 - **[Foundations: Data, Data, Everywhere](Certificates/Coursera%20MQHFGVZMCX7T.pdf)**
 - **[Ask Questions to Make Data-Driven Decisions](Certificates/Coursera%20FZCQT32XEF0O.pdf)**
 - **[Prepare Data for Exploration](Certificates/Coursera%20KHWEO1QG4LIF.pdf)**
 - **[Process Data from Dirty to Clean](Certificates/Coursera%20P0TMVURA63GO.pdf)**
 - **[Analyze Data to Answer Questions](Certificates/Coursera%20DVY1676U9TH4.pdf)**
 - **[Sharing Data Through the Art of Visualisation](Certificates/Coursera%20RA5GNV61CYH9.pdf)**
 - **[Introduction to Data Analysis Using Python](Certificates/Coursera%20KDFKBLU2HKLH.pdf)**
 - **[Google Data Analytics Capstone](Certificates/Coursera%20I0J252VKMX8U.pdf)**
 - **[Accelerating Your Job Search with AI](Certificates/Coursera%20EYUEXGYI079J.pdf)**

 - **[Google Data Analytics Professional Certificate](Certificates/GoogleDataAnalyticsProfessionalCertificatev.3_Badge20261218-20-zf5bm.pdf)**

### dbt
- **[dbt Fundamentals](Certificates/dbt%20Fundamentals%20Badge.png)**
