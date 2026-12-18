# Amsterdam Airbnb — From Data to Insight

![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-SQLite-003B57?logo=sqlite)
![Pandas](https://img.shields.io/badge/Pandas-150458?logo=pandas)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?logo=jupyter&logoColor=white)
![Airbnb](https://img.shields.io/badge/Dataset-Inside%20Airbnb-FF5A5F)

## 1. Project Overview

This project explores the Airbnb accommodation market in
Amsterdam through a complete data analytics pipeline,
from raw data acquisition to actionable insights.

The project combines Python, SQL, relational database
design, exploratory data analysis and data visualization
to investigate pricing patterns, host performance,
historical review activity, seasonality and market
concentration.

Developed as part of the Ironhack Data Science &
Machine Learning programme.

### Business Objective

The objective is to understand the factors associated
with Airbnb listing prices and review activity in
Amsterdam.

The findings may provide useful insights for:

- Property owners and Airbnb hosts.
- Tourism and hospitality analysts.
- Market researchers.
- Travellers comparing accommodation options.

---

## 2. Research Questions

| ID | Research Question |
|---|---|
| Q1 | How do Airbnb listing prices vary across Amsterdam? |
| Q2 | Do Superhosts receive more reviews and higher customer ratings? |
| Q3 | How has review activity evolved over time? |
| Q4 | Are there seasonal patterns in review activity? |
| Q5 | Is review activity concentrated among a small proportion of listings? |

---

## 3. Data Source and Licence

Data from [Inside Airbnb](https://insideairbnb.com/get-the-data/),
licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

The original data was cleaned, transformed and reorganized into a relational database for analytical purposes.

Raw data and generated database files are not included in this repository. They can be reproduced using the provided download script and processing notebook.

**Location:** Amsterdam, Netherlands

**Data snapshot:** September 2026

**Review period:** August 2010 – September 2026

### Original Datasets

| Dataset | Records | Columns |
|---|---:|---:|
| Listings | 10,612 | 90 |
| Reviews | 571,927 | 6 |

### Data Attribution

Data provided by [Inside Airbnb](https://insideairbnb.com/),
licensed under the
[Creative Commons Attribution 4.0 International Licence (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/).

The original datasets were cleaned, transformed and
reorganized into a relational database for analytical
and educational purposes.

---

## 4. Project Workflow

```mermaid
flowchart TD
    A[Inside Airbnb] --> B[Raw CSV datasets]
    B --> C[Exploratory Data Analysis]
    C --> D[Data Cleaning]
    D --> E[Data Transformation]
    E --> F[Relational Tables]
    F --> G[Clean CSV files]
    F --> H[SQLite Database]
    H --> I[SQL Analysis]
    I --> J[Data Visualization]
    J --> K[Business Insights]
```

### Extract

- Download the original datasets using Python.
- Preserve the original raw data.
- Explore dataset structure and data quality.

### Transform

- Identify missing values and duplicate records.
- Remove irrelevant and entirely empty columns.
- Standardize data types and date formats.
- Convert formatted prices into numeric values.
- Convert Boolean values into SQLite-compatible integers.
- Replace one missing reviewer name with "Unknown".
- Replace 33 missing comments with "No comment".
- Preserve missing prices and price outliers.
- Create relational tables.
- Validate primary and foreign keys.
- Export cleaned tables into CSV files.

### Load

- Create the SQLite database using a SQL schema.
- Load tables in dependency order.
- Enforce foreign key constraints.
- Create indexes.
- Validate database integrity.
- Cross-check review counts.

### Analyse and Visualize

- Execute analytical SQL queries.
- Evaluate business hypotheses.
- Create visualizations.
- Interpret findings and limitations.

---

## 5. Database Architecture

The relational database consists of four interconnected
tables.

| Table | Records | Description |
|---|---:|---|
| hosts | 9,231 | Host information and characteristics |
| neighbourhoods | 22 | Amsterdam neighbourhoods |
| listings | 10,612 | Accommodation characteristics and metrics |
| reviews | 571,927 | Historical customer review records |
| **Total** | **591,792** | |

### Entity Relationship Diagram

![Amsterdam Airbnb ERD](images/erd.png)

### Relationships

- One host can manage multiple listings.
- One neighbourhood can contain multiple listings.
- One listing can receive multiple reviews.

The reviews table uses a composite primary key
consisting of `id` and `listing_id`, since review IDs
are not globally unique in the original dataset.

### Database Integrity

The pipeline includes validation of:

- Primary key uniqueness.
- Foreign key relationships.
- Table row counts.
- Review count consistency.
- SQLite database integrity.

---

## 6. Key Findings

### 6.1 Pricing Patterns

The neighbourhoods with the highest average known
listing prices are:

| Neighbourhood | Average Price |
|---|---:|
| De Pijp - Rivierenbuurt | 394.82 |
| Zuid | 389.79 |
| Centrum-West | 389.48 |

The highest neighbourhood average is approximately
2.68 times the lowest.

These three neighbourhoods remain at the top after
applying a minimum threshold of 100 known price
observations.

Entire homes and apartments have the highest average
price among accommodation types.

| Room Type | Average Price |
|---|---:|
| Entire home/apt | 401.13 |
| Hotel room | 226.67 |
| Private room | 205.32 |
| Shared room | 93.22 |

Larger accommodations generally have higher total
prices, although the relationship between capacity
and price per guest is not consistent.

### 6.2 Superhost Performance

| Metric | Regular Hosts | Superhosts |
|---|---:|---:|
| Listings | 8,890 | 1,722 |
| Average rating | 4.84 | 4.87 |
| Average lifetime reviews | 30.70 | 173.64 |
| Average reviews in the last 12 months | 6.28 | 27.17 |

Superhost listings receive approximately 5.66 times
as many lifetime reviews as regular host listings.

However, the difference in average customer ratings
is relatively small.

These results indicate an association between
Superhost status and review activity, rather than
establishing a causal relationship.

### 6.3 Historical Review Activity

Review activity increased considerably before 2020,
followed by a sharp decline coinciding with the
COVID-19 pandemic.

| Year | Reviews |
|---|---:|
| 2019 | 46,430 |
| 2020 | 17,000 |
| 2021 | 23,470 |
| 2022 | 58,527 |
| 2023 | 73,946 |
| 2024 | 79,802 |
| 2025 | 88,208 |

Review activity exceeded pre-pandemic levels in 2022
and continued to increase through 2025.

### 6.4 Seasonality

Review activity demonstrates a clear seasonal pattern.

- August records the highest review activity.
- January records the lowest review activity.
- Review activity remains relatively high from
  spring through early autumn.
- Winter months generally receive fewer reviews.

August records approximately twice as many reviews
as January.

Incomplete calendar years and the pandemic years
2020 and 2021 were excluded from this analysis.

### 6.5 Review Concentration

Review activity is highly concentrated among a
relatively small proportion of listings.

| Listing Group | Share of Reviews |
|---|---:|
| Top 20% | 83.33% |
| Next 20% | 10.50% |
| Middle 20% | 4.14% |
| Next 20% | 1.74% |
| Bottom 20% | 0.29% |

The top 40% of listings account for approximately
93.83% of all reviews.

This distribution closely follows the Pareto principle.

---

## 7. Hypothesis Evaluation

| Hypothesis | Result |
|---|---|
| Central neighbourhoods tend to have higher prices | Descriptively supported |
| Entire homes have higher average prices | Supported |
| Larger accommodations have higher total prices | Generally supported |
| Larger accommodations have lower prices per guest | Partially supported |
| Superhosts receive more reviews and higher ratings | Supported |
| Review activity declined during the pandemic and subsequently recovered | Supported |
| Review activity demonstrates seasonal patterns | Supported |
| A small proportion of listings accounts for most reviews | Supported |

The hypotheses were evaluated using descriptive
analysis rather than statistical significance testing.

---

## 8. Technologies and Skills

| Technology | Purpose |
|---|---|
| Python | Data processing and automation |
| Pandas | Data exploration and transformation |
| NumPy | Numerical operations |
| SQLite | Relational database management |
| SQL | Data extraction and analytical queries |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Requests | Automated data acquisition |
| Jupyter Notebook | Analysis and reporting |
| DB Browser for SQLite | Database inspection |
| Git and GitHub | Version control |

### SQL Techniques

- JOIN
- GROUP BY
- HAVING
- ORDER BY
- CASE WHEN
- Aggregate functions
- Subqueries
- Common Table Expressions (CTEs)
- Window functions
- LAG()
- NTILE()
- Cumulative calculations
- Date functions
- Indexes
- Primary and foreign key constraints

### Python and Data Engineering Skills

- Exploratory data analysis.
- Missing value management.
- Data quality validation.
- Data transformation.
- Relational database modelling.
- ETL pipeline development.
- Reusable functions.
- Modular programming.
- Exception handling.
- Database connection management.
- Reproducible workflows.

---

## 9. Repository Structure

```text
project-AIRBNB/
│
├── data/
│   ├── raw/
│   ├── clean/
│   ├── README.md
│   └── project.db
│
├── images/
│   └── erd.png
│
├── notebooks/
│   ├── 01a_eda_listings.ipynb
│   ├── 01b_eda_reviews.ipynb
│   ├── 02_processing.ipynb
│   └── 03_hypothesis_and_visualization.ipynb
│
├── sql/
│   ├── schema.sql
│   └── queries.sql
│
├── src/
│   └── functions.py
│
├── .gitignore
├── download_data.py
├── README.md
└── requirements.txt
```

Raw datasets, generated CSV files, the SQLite database
and the local Python virtual environment (`.venv/`)
are excluded from version control.

All generated data files can be reproduced locally
by executing the data acquisition script and ETL pipeline.

## 10. Installation and Reproducibility

### Step 1 — Clone the repository

Clone this repository using its GitHub URL and
navigate to the project directory.

### Step 2 — Install dependencies

```bash
pip install -r requirements.txt
```

### Step 3 — Download the datasets

```bash
python download_data.py
```

The datasets will be downloaded into `data/raw/`.

### Step 4 — Launch Jupyter Lab

```bash
jupyter lab
```

### Step 5 — Execute the notebooks

Run the notebooks in the following order:

1. `01a_eda_listings.ipynb`
2. `01b_eda_reviews.ipynb`
3. `02_processing.ipynb`
4. `03_hypothesis_and_visualization.ipynb`

The processing notebook generates the cleaned
CSV files and the SQLite database.

Close any existing database connections before
rebuilding the database.

---

## 11. Analytical Report

The complete analytical report contains the
research questions, hypotheses, SQL queries,
visualizations, findings and conclusions.

[View the complete analytical notebook](notebooks/03_hypothesis_and_visualization.ipynb)

Additional project resources:

- [Listings EDA](notebooks/01a_eda_listings.ipynb)
- [Reviews EDA](notebooks/01b_eda_reviews.ipynb)
- [ETL Pipeline](notebooks/02_processing.ipynb)
- [SQL Schema](sql/schema.sql)
- [Analytical SQL Queries](sql/queries.sql)
- [Reusable Python Functions](src/functions.py)

---

## 12. Limitations

- Approximately 43.09% of listing prices are missing.
- Extreme price values may influence averages.
- Some accommodation categories have small sample sizes.
- The currency of the recorded prices was not independently
  verified.
- Review activity does not directly measure bookings,
  occupancy, revenue or profitability.
- Historical review records represent listings included
  in the current dataset rather than the entire
  historical Airbnb market.
- Review dates may differ from actual travel dates.
- Observed relationships do not establish causation.
- Statistical significance was not evaluated.
- Missing-comment placeholders should be excluded
  from future natural language processing applications.

---

## 13. Future Improvements

Potential extensions of this project include:

- Interactive dashboards using Streamlit or Tableau.
- Geographic analysis of listing prices.
- Price prediction using Machine Learning.
- Listing segmentation using clustering algorithms.
- Sentiment analysis of customer reviews.
- Topic modelling of customer feedback.
- Multilingual natural language processing.
- Integration of tourism and weather datasets.
- Historical Airbnb snapshot comparisons.
- Automated data pipeline updates.

---

## Project Presentation

The final presentation summarizes the research questions,
data preparation, relational database architecture,
SQL analysis, key findings and future work.

[View the final presentation (PDF)](presentation/Amsterdam-Airbnb-Beyond-the-Listings.pdf)

---

## 15. Author

**Diana Paun**

Data Analyst | Data Science & Machine Learning

Developed as part of the Ironhack Data Science &
Machine Learning programme.
