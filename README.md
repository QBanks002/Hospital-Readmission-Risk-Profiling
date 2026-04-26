# Hospital Readmission Risk Profiling
**Tools:** PostgreSQL · Python · pandas · matplotlib · Jupyter  
**Data:** CMS Hospital Readmissions Reduction Program (2024) · UCI Diabetes 130-Hospitals Dataset  
**Records Analyzed:** 92,368 rows across two datasets (25,000 hospital-level + 67,368 patient-level)

---

## Business Question
Which hospitals, conditions, and states carry the highest 30-day readmission risk relative to national benchmarks — and what does patient-level data reveal about the conditions driving those outcomes?

---

## Project Summary
Queried and analyzed two public healthcare datasets using PostgreSQL to profile hospital readmission risk across the United States. Built a multi-layer analysis using CTEs, window functions, and RANK() to classify 25,000+ hospital-condition records into risk tiers relative to national benchmarks. Bridged hospital-level CMS data with patient-level encounter data to surface condition-specific readmission patterns. Visualized findings in Python using matplotlib.

---

## Repository Structure
```
readmission-risk-profiling/
├── data/
│   └── raw/                        # Source CSVs (CMS + patient encounters)
├── queries/
│   ├── query_01_baseline.sql       # Avg readmission rate by condition
│   ├── query_02_window.sql         # Hospital vs state average (window function)
│   ├── query_03_risk_tiers.sql     # CTE-based risk tier classification
│   ├── query_04_ranking.sql        # Top 10 highest-risk hospitals per condition
│   ├── query_05_patient_bridge.sql # Patient 30-day readmission by condition
│   └── query_06_state_risk.sql     # High Risk concentration by state
├── notebooks/
│   └── readmission_analysis.ipynb  # Python visualization notebook
├── outputs/
│   ├── chart1_condition_rates.png  # Avg readmission rate by condition
│   ├── chart2_state_risk.png       # High Risk hospital concentration by state
│   ├── chart3_patient_readmit.png  # Patient-level readmission rate by condition
│   └── readmission_summary.csv     # Final scored output table
└── README.md
```

---

## Data Sources
| Dataset | Source | Records | Granularity |
|---|---|---|---|
| CMS Unplanned Hospital Readmissions (2024) | [data.cms.gov](https://data.cms.gov) | 25,000 | Hospital × Condition |
| Diabetes 130-US Hospitals (1999–2008) | [Kaggle](https://www.kaggle.com) | 67,368 | Patient encounter |

---

## SQL Techniques Demonstrated
| Query | Technique |
|---|---|
| Baseline condition rates | `GROUP BY`, `AVG`, `ROUND`, `NULLIF`, `CAST` |
| Hospital vs state average | `AVG() OVER (PARTITION BY state, measure_name)` |
| Risk tier classification | Multi-CTE, `CASE WHEN`, benchmark variance |
| Top 10 per condition | `RANK() OVER (PARTITION BY measure_name)` |
| Patient bridge | `SUM(CASE WHEN)`, conditional aggregation |
| State risk concentration | `COUNT(*) FILTER (WHERE ...)`, percentage calculation |

---

## Key Findings

- **Heart failure carried the highest national 30-day readmission rate at 20.27%**, followed by COPD at 19.34% — both conditions nearly 6 points above the hospital-wide benchmark of 14.57%
- **New Jersey had the highest proportion of High Risk hospitals at 30.5%** of all reporting facilities, despite ranking 8th in total hospital count — suggesting systemic performance issues beyond volume
- **Safety-net and academic medical centers dominated the High Risk tier**, including Harlem Hospital Center (NY), Grady Memorial (GA), and Jackson Health System (FL), pointing to social determinants of health as a key readmission driver
- **Bergen New Bridge Medical Center (NJ) showed the largest single variance** from the national pneumonia benchmark at +154.78 days above average — the most extreme outlier in the dataset
- **Two South Carolina hospitals flagged High Risk**: McLeod Health Cheraw and Prisma Health Richland (both pneumonia), relevant context for SC-based healthcare employers
- **Surgical conditions showed far lower readmission risk**: Hip/knee replacement (4.27%) and CABG (11.04%) fell well below the system-wide average, suggesting stronger post-discharge protocols for planned procedures
- **Diabetes drove the highest patient-level readmission rate at 53.63%**, with all conditions in the patient dataset ranging between 39–54%, indicating a high-acuity patient population overall

---

## Visualizations

### Chart 1 — Average Readmission Rate by Condition (National)
![Chart 1](outputs/chart1_condition_rates.png)

Heart failure and COPD lead all conditions nationally. Surgical conditions (CABG, hip/knee) sit well below the hospital-wide benchmark, while chronic disease conditions cluster at the top.

---

### Chart 2 — High Risk Hospital Concentration by State (Top 15)
![Chart 2](outputs/chart2_state_risk.png)

NJ and MA (red) exceed the group average threshold at 30%+. FL, NY, CA, and IL follow. States are ranked by proportion of High Risk hospitals rather than raw count, controlling for hospital pool size.

---

### Chart 3 — Patient-Level Readmission Rate by Condition
![Chart 3](outputs/chart3_patient_readmit.png)

Diabetes patients show the highest readmission rate at 53.63%. The narrow spread across conditions (39–54%) suggests comorbidity and complexity — not condition type alone — drives readmission risk in this population.

---

## How to Reproduce

**1 — Set up the database**
```sql
CREATE DATABASE readmission_db;
```

**2 — Create tables and load CSVs**
```sql
-- Run CREATE TABLE statements from queries/ folder
-- Load with COPY command:
COPY cms_hospital_readmissions FROM 'path/to/cms.csv' DELIMITER ',' CSV HEADER;
COPY patient_encounters FROM 'path/to/patient.csv' DELIMITER ',' CSV HEADER;
```

**3 — Run queries**

Execute each `.sql` file in the `queries/` folder in order (01 through 06).

**4 — Run the notebook**
```bash
jupyter notebook notebooks/readmission_analysis.ipynb
```
Requires: `psycopg2-binary`, `pandas`, `matplotlib`

---

## Resume Bullet
*Queried CMS hospital readmission data across 25,000+ facility-condition records using PostgreSQL window functions and CTEs to classify hospitals into risk tiers, identifying NJ and MA as highest-concentration High Risk states and heart failure as the top readmission condition nationally at 20.27%.*

---

## Author
**Quinton Banks** | [GitHub: QBanks002](https://github.com/QBanks002)  
MS Data Analytics | Business Management
