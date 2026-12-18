# Amsterdam Airbnb — From Data to Insight

### A SQL-driven analysis of Amsterdam's short-term rental market

![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-025E8C)
![SQLite](https://img.shields.io/badge/SQLite-003B57?logo=sqlite)
![Pandas](https://img.shields.io/badge/Pandas-150458?logo=pandas)
![Matplotlib](https://img.shields.io/badge/Matplotlib-Visualization-orange)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?logo=jupyter&logoColor=white)

## Project Overview

This project explores the Airbnb accommodation market in Amsterdam through a complete data pipeline, from raw data acquisition to relational database design, SQL analysis and data visualization.

The objective is to identify meaningful patterns in listing prices, host performance, historical review activity, seasonality and customer engagement.

The project was developed as part of Ironhack's Data Science & Machine Learning programme — Project 1: SQL, From Data to Insight.

## Dataset

The data was obtained from Inside Airbnb and includes a September 2026 snapshot of Airbnb listings in Amsterdam and their historical reviews.

| Dataset | Records | Description |
|---|---:|---|
| Listings | 10,612 | Property, host, pricing and rating information |
| Reviews | 571,927 | Historical customer review records |
| Unique hosts | 9,231 | Host information |
| Neighbourhoods | 22 | Geographical areas |

**Listing scrape date:** 17 September 2026

**Review period:** August 2010 – September 2026

### Data Source and Licence

Data from [Inside Airbnb](https://insideairbnb.com/get-the-data/),
licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

The original data was cleaned, transformed and reorganized into a relational database for analytical purposes.

Raw data and generated database files are not included in this repository. They can be reproduced using the provided download script and processing notebook.

## Research Questions

1. How do Airbnb listing prices vary across neighbourhoods, room types and accommodation capacities?
2. Do Superhost listings receive more reviews and higher customer ratings?
3. How has Airbnb review activity evolved over time?
4. Are there seasonal patterns in review activity?
5. Is review activity concentrated among a small proportion of listings?

## Project Workflow

```text
Data Acquisition
       |
Exploratory Data Analysis
       |
Data Cleaning and Transformation
       |
Relational Database Design
       |
SQLite Database
       |
SQL Analysis
       |
Data Visualization
       |
Insights and Conclusions
```

## Database Architecture

The relational database consists of four interconnected tables containing a total of 591,792 records.

| Table | Records | Primary Key |
|---|---:|---|
| hosts | 9,231 | host_id |
| neighbourhoods | 22 | neighbourhood_id |
| listings | 10,612 | id |
| reviews | 571,927 | id, listing_id |

### Entity Relationship Diagram

![Amsterdam Airbnb ERD](images/erd.png)

The database implements three one-to-many relationships:

- One host can manage multiple listings.
- One neighbourhood can contain multiple listings.
- One listing can receive multiple reviews.

A composite primary key is used in the reviews table to ensure the uniqueness of each review-listing combination.

Database validation confirmed that there were no foreign key violations or SQLite integrity errors.

## Key Findings

### Pricing Patterns

- De Pijp - Rivierenbuurt has the highest average listing price (394.82).
- Bijlmer-Centrum has the lowest average listing price (147.53).
- Entire homes and apartments are approximately 4.3 times as expensive as shared rooms on average.
- Larger properties generally have higher total prices, although prices per guest do not consistently decrease.

### Superhost Performance

- Superhost listings have an average customer rating of 4.87, compared with 4.84 for regular host listings.
- Superhost listings receive approximately 5.66 times as many lifetime reviews.
- During the last 12 months, Superhost listings received approximately 4.33 times as many reviews.

### Historical Review Activity

- Review activity declined by 63.39% in 2020, coinciding with the COVID-19 pandemic.
- Annual review activity surpassed pre-pandemic levels in 2022.
- In 2025, the dataset recorded 88,208 reviews, the highest annual total among complete calendar years.

### Seasonality

- August records the highest review activity, with 46,651 reviews.
- January records the lowest review activity, with 22,782 reviews.
- Review activity remains relatively high from spring through early autumn.

### Review Concentration

- The top 20% of listings account for 83.33% of total review activity.
- The top 40% account for approximately 93.83%.
- The bottom 20% account for only 0.29%.

The distribution closely follows the Pareto principle.

## Hypothesis Evaluation

| Research Question | Evaluation |
|---|---|
| Pricing patterns | Partially supported |
| Superhost performance | Supported |
| Historical review activity | Supported |
| Seasonality | Supported |
| Review concentration | Supported |

The evaluations are based on descriptive evidence rather than formal statistical hypothesis testing.

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data processing and visualization |
| Pandas | Data exploration and transformation |
| NumPy | Numerical operations |
| SQLite | Relational database |
| SQL | Analytical queries |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Jupyter Notebook | Analysis and reporting |
| DB Browser for SQLite | Database inspection |
| Git and GitHub | Version control |

### SQL Techniques

The analytical queries use relational joins, aggregations, grouping, conditional expressions, subqueries, common table expressions and window functions.

## Repository Structure

```text
project-AIRBNB/
|
├── data/
│   ├── raw/
│   ├── clean/
│   └── project.db
|
├── images/
│   └── erd.png
|
├── notebooks/
│   ├── 01a_eda_listings.ipynb
│   ├── 01b_eda_reviews.ipynb
│   ├── 02_processing.ipynb
│   └── 03_hypothesis_and_visualization.ipynb
|
├── sql/
│   ├── schema.sql
│   └── queries.sql
|
├── src/
│   └── functions.py
|
├── download_data.py
├── requirements.txt
├── .gitignore
├── RUBRIC.md
└── README.md
```

Raw data, cleaned datasets and the SQLite database are generated locally and excluded from version control.

## Installation and Reproducibility

### 1. Clone the repository

Clone this repository using its GitHub URL and open the project directory.

### 2. Install dependencies

Using a fresh Python virtual environment:

```bash
pip install -r requirements.txt
```

### 3. Download the datasets

```bash
python download_data.py
```

The datasets will be downloaded into `data/raw/`.

### 4. Launch JupyterLab

```bash
jupyter lab
```

### 5. Execute the notebooks

Run the notebooks in the following order:

1. `01a_eda_listings.ipynb`
2. `01b_eda_reviews.ipynb`
3. `02_processing.ipynb`
4. `03_hypothesis_and_visualization.ipynb`

The processing notebook generates the cleaned datasets and creates the SQLite database.

The final notebook contains the SQL analysis, visualizations, interpretations, conclusions and limitations.

## Final Analytical Report

[View the complete analytical report](notebooks/03_hypothesis_and_visualization.ipynb)

The report contains ten analytical visualizations covering all five research questions.

## Limitations

- Approximately 43.09% of listings have missing prices.
- Extreme price values may influence arithmetic means.
- Some accommodation categories contain relatively few observations.
- Historical reviews represent listings included in the current snapshot.
- The years 2010 and 2026 are incomplete.
- Review activity does not directly measure bookings, occupancy, revenue or profitability.
- Observed associations do not establish causation.

## Future Improvements

- Develop Machine Learning models for listing price prediction.
- Apply Natural Language Processing to customer reviews.
- Perform sentiment analysis and topic modelling.
- Cluster listings based on property characteristics.
- Develop an interactive Streamlit dashboard.
- Build an AI-powered natural-language-to-SQL assistant.
- Incorporate additional historical snapshots and geographical data.

## Project Presentation

The final presentation summarizes the research questions,
data preparation, relational database architecture,
SQL analysis, key findings and future work.

[View the final presentation (PDF)](presentation/Amsterdam-Airbnb-Beyond-the-Listings.pdf)

## Author

**Diana Paun**

Data Analyst | Data Science & Machine Learning | AI Engineering

## Acknowledgements

- Inside Airbnb — for providing publicly available data.
- Ironhack — for the project framework and learning resources.

