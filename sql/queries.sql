-- =========================================================================

-- Project 1 | SQL: From Data to Insight

-- =========================================================================

-- =========================================================================
-- Q1 | How do Airbnb listing prices vary across Amsterdam?
-- =========================================================================
-- Hypothesis: Centrally located neighbourhoods, entire homes
-- and larger properties tend to have higher prices.

SELECT
    n.neighbourhood_name,
    COUNT(l.id) AS total_listings,
    COUNT(l.price) AS listings_with_price,
    ROUND(AVG(l.price), 2) AS avg_price,
    ROUND(MIN(l.price), 2) AS min_price,
    ROUND(MAX(l.price), 2) AS max_price,
    ROUND(
        COUNT(l.price) * 100.0 / COUNT(l.id), 2
    ) AS price_coverage_pct
FROM listings AS l
JOIN neighbourhoods AS n
    ON l.neighbourhood_id = n.neighbourhood_id
GROUP BY n.neighbourhood_name
ORDER BY avg_price DESC;

-- Finding Q1.1:
-- De Pijp - Rivierenbuurt has the highest average listing price
-- (394.82), followed by Zuid (389.79) and Centrum-West (389.48).
--
-- Bijlmer-Centrum has the lowest average price (147.53),
-- followed by Gaasperdam - Driemond (170.71) and Osdorp (192.99).
--
-- The highest average price is approximately 2.68 times
-- the lowest average price.
--
-- These findings support the geographical component of
-- the initial hypothesis.
--
-- Limitations:
-- Missing prices, unequal sample sizes and extreme price
-- values may influence neighbourhood comparisons.

-- =========================================================================
-- Q1.2 — Average price by room type
-- =========================================================================
-- Hypothesis: Entire homes and apartments have higher
-- average prices than private and shared rooms.

SELECT
    room_type,
    COUNT(*) AS total_listings,
    COUNT(price) AS listings_with_price,
    ROUND(AVG(price), 2) AS avg_price,
    ROUND(MIN(price), 2) AS min_price,
    ROUND(MAX(price), 2) AS max_price,
    ROUND(
        COUNT(price) * 100.0 / COUNT(*), 2
    ) AS price_coverage_pct
FROM listings
GROUP BY room_type
ORDER BY avg_price DESC;

-- Finding Q1.2:
-- Entire homes and apartments have the highest average price
-- (401.13), followed by hotel rooms (226.67) and private
-- rooms (205.32).
--
-- Shared rooms have the lowest average price (93.22).
-- Entire homes and apartments are approximately 4.3 times
-- more expensive than shared rooms.
--
-- Entire homes and apartments dominate the dataset,
-- representing 80.84% of all listings.
--
-- The results support the initial hypothesis.
--
-- Limitations:
-- Unequal sample sizes and differences in price coverage
-- may affect the reliability of the comparisons.
--
-- Only 50.36% of entire homes and apartments have known
-- prices, introducing potential selection bias.
--
-- Hotel rooms and shared rooms have relatively small
-- sample sizes.

-- =========================================================================
-- Q1.3 — Average price by accommodation capacity
-- =========================================================================
-- Hypothesis: Properties accommodating more guests
-- tend to have higher total prices but lower prices
-- per guest.

SELECT
    accommodates,
    COUNT(*) AS total_listings,
    COUNT(price) AS listings_with_price,
    ROUND(AVG(price), 2) AS avg_price,
    ROUND(AVG(price * 1.0 / accommodates), 2)
        AS avg_price_per_guest,
    ROUND(
        COUNT(price) * 100.0 / COUNT(*), 2
    ) AS price_coverage_pct
FROM listings
GROUP BY accommodates
ORDER BY accommodates;

-- Finding Q1.3:
-- Properties accommodating two guests are the most common,
-- with 5,571 listings (52.50% of the dataset).
--
-- Average listing prices generally increase with
-- accommodation capacity, although exceptions exist.
--
-- Properties accommodating 16 guests have the highest
-- average price (2453.97).
--
-- The lowest average price per guest is observed for
-- a capacity of 14 guests (26.64), while the highest
-- is observed for a capacity of 16 guests (153.37).
--
-- Larger accommodations often offer lower prices per
-- guest, but this relationship is not consistent.
--
-- The hypothesis is partially supported.
--
-- Limitations:
-- Properties accommodating 11 and 14 guests have only
-- one observation each, despite 100% price coverage.
-- Small sample sizes limit the generalizability of results.
-- Missing prices may introduce selection bias.
-- Price per guest assumes maximum property occupancy.

-- =========================================================================
-- Q1.4 | Neighbourhood prices with sufficient price observations
-- =========================================================================
-- Hypothesis: The most expensive neighbourhoods remain
-- among the highest-priced when small samples are excluded.

SELECT
    n.neighbourhood_name,
    COUNT(l.price) AS listings_with_price,
    ROUND(AVG(l.price), 2) AS avg_price
FROM listings AS l
JOIN neighbourhoods AS n
    ON l.neighbourhood_id = n.neighbourhood_id
GROUP BY n.neighbourhood_name
HAVING COUNT(l.price) >= 100
ORDER BY avg_price DESC;

-- Finding Q1.4:
-- Applying a minimum threshold of 100 listings with
-- known prices reduces the number of neighbourhoods
-- included in the comparison from 22 to 15.
--
-- De Pijp - Rivierenbuurt (394.82), Zuid (389.79)
-- and Centrum-West (389.48) remain the three
-- highest-priced neighbourhoods.
--
-- The results support the robustness of the original
-- neighbourhood price ranking under this threshold.
--
-- Limitations:
-- The threshold of 100 observations is an exploratory
-- analytical decision, not a statistically validated
-- minimum sample size.
--
-- Missing prices, extreme values and differences in
-- property characteristics may still influence results.

-- =========================================================================
-- Q2 | Do Superhosts receive more reviews and higher customer ratings?
-- =========================================================================
-- Hypothesis: Listings managed by Superhosts receive higher
-- customer ratings and greater review activity.

SELECT
    CASE
        WHEN h.host_is_superhost = 1 THEN 'Superhost'
        WHEN h.host_is_superhost = 0 THEN 'Regular host'
        ELSE 'Unknown'
    END AS host_type,
    COUNT(l.id) AS total_listings,
    COUNT(DISTINCT h.host_id) AS total_hosts,
    COUNT(l.review_scores_rating) AS rated_listings,
    ROUND(AVG(l.review_scores_rating), 2) AS avg_rating,
    ROUND(AVG(l.number_of_reviews), 2) AS avg_reviews,
    ROUND(AVG(l.number_of_reviews_ltm), 2) AS avg_reviews_last_year,
    ROUND(AVG(l.reviews_per_month), 2) AS avg_reviews_per_month
FROM listings AS l
JOIN hosts AS h
    ON l.host_id = h.host_id
GROUP BY host_type;

-- Finding Q2:
-- Regular hosts manage 8,890 listings, compared with
-- 1,722 listings managed by Superhosts.
--
-- Superhosts achieve a slightly higher average customer
-- rating (4.87) than regular hosts (4.84).
--
-- However, the difference in review activity is substantial.
-- Superhost listings receive an average of 173.64 reviews,
-- compared with 30.70 for regular host listings.
--
-- During the last 12 months, Superhost listings received
-- an average of 27.17 reviews, compared with 6.28 for
-- regular host listings.
--
-- The results support the initial hypothesis, although
-- the difference in average customer ratings is small.
--
-- Limitations:
-- Unequal group sizes and differences in property
-- characteristics may influence the comparison.
-- Review activity does not directly measure bookings.
-- The observed association does not establish causation.
-- Statistical significance has not been evaluated.

-- =========================================================================
-- Q3 | How has review activity evolved over time?
-- =========================================================================
-- Hypothesis: Review activity has generally increased over
-- time, with a decline during the COVID-19 pandemic.

SELECT
    STRFTIME('%Y', date) AS year,
    COUNT(*) AS total_reviews,
    COUNT(DISTINCT listing_id) AS reviewed_listings,
    COUNT(DISTINCT reviewer_id) AS unique_reviewers,
    ROUND(
        COUNT(*) * 1.0 / COUNT(DISTINCT listing_id), 2
    ) AS avg_reviews_per_listing
FROM reviews
GROUP BY year
ORDER BY year;

-- Finding Q3.1:
-- Review activity increased continuously between 2010
-- and 2019, reaching 46,430 annual review records.
--
-- In 2020, review activity declined sharply to 17,000
-- records, coinciding with the COVID-19 pandemic.
--
-- A partial recovery occurred in 2021, followed by
-- a strong recovery in 2022 with 58,527 reviews,
-- exceeding pre-pandemic levels.
--
-- In 2025, review activity reached 88,208 records.
--
-- Since 2022, total review activity has increased,
-- while average reviews per reviewed listing have
-- decreased from 17.27 to 14.56 in 2025.

-- The observed results support the initial hypothesis.

-- Limitations:
-- 2010 and 2026 are incomplete calendar years.
-- Review activity does not directly measure bookings.
-- Historical records represent listings included in
-- the current dataset, not the entire historical market.
-- The pandemic coincides with the decline, but this
-- analysis does not independently establish causation.

-- =========================================================================
-- Q3.2 | Year-over-year review growth
-- =========================================================================
-- Hypothesis: Review activity experienced negative
-- annual growth during the pandemic, followed by
-- a strong recovery and moderating growth rates.

WITH annual_reviews AS (
    SELECT
        STRFTIME('%Y', date) AS year,
        COUNT(*) AS total_reviews
    FROM reviews
    GROUP BY year
),

previous_year AS (
    SELECT
        year,
        total_reviews,
        LAG(total_reviews) OVER (
            ORDER BY year
        ) AS previous_year_reviews
    FROM annual_reviews
)

SELECT
    year,
    CASE
        WHEN year IN ('2010', '2026') THEN 'Partial year'
        WHEN year = '2011' THEN 'Partial comparison year'
        ELSE 'Full year comparison'
    END AS comparison_status,
    total_reviews,
    previous_year_reviews,
    total_reviews - previous_year_reviews AS review_difference,
    ROUND(
        (total_reviews - previous_year_reviews) * 100.0
        / NULLIF(previous_year_reviews, 0), 2
    ) AS yoy_growth_pct
FROM previous_year
ORDER BY year;

-- Finding Q3.2:
-- Review activity declined by 63.39% in 2020,
-- coinciding with the COVID-19 pandemic.
--
-- A gradual recovery began in 2021, with growth
-- of 38.06%, followed by substantial growth of
-- 149.37% in 2022.
--
-- Growth rates moderated after 2022:
-- 2023: 26.35%
-- 2024: 7.92%
-- 2025: 10.53%
--
-- Review activity continues to increase, although
-- at a slower pace than during the post-pandemic
-- recovery.
--
-- The results support the initial hypothesis.
--
-- Limitations:
-- 2010 has no previous year for comparison.
-- 2010 and 2026 are incomplete calendar years.
-- Growth in review activity does not necessarily
-- represent equivalent growth in bookings.

-- =========================================================================
-- Q4 | Are there seasonal patterns in review activity?
-- =========================================================================
-- Hypothesis: Review activity is higher during spring
-- and summer and lower during winter.

SELECT
    STRFTIME('%m', date) AS month_number,
    CASE STRFTIME('%m', date)
        WHEN '01' THEN 'January'
        WHEN '02' THEN 'February'
        WHEN '03' THEN 'March'
        WHEN '04' THEN 'April'
        WHEN '05' THEN 'May'
        WHEN '06' THEN 'June'
        WHEN '07' THEN 'July'
        WHEN '08' THEN 'August'
        WHEN '09' THEN 'September'
        WHEN '10' THEN 'October'
        WHEN '11' THEN 'November'
        WHEN '12' THEN 'December'
    END AS month_name,
    COUNT(*) AS total_reviews,
    COUNT(DISTINCT listing_id) AS reviewed_listings
FROM reviews
WHERE STRFTIME('%Y', date) NOT IN (
    '2010', '2020', '2021', '2026'
)
GROUP BY month_number
ORDER BY month_number;

-- Finding Q4:
-- August records the highest review activity (46,651),
-- followed by May (45,842) and October (44,685).
--
-- January records the lowest review activity (22,782).
-- August has approximately 2.05 times as many reviews
-- as January.
--
-- Review activity increases during spring and remains
-- relatively high throughout summer and early autumn.
--
-- December, January and February record the lowest
-- levels of review activity.
--
-- The results support the initial hypothesis and
-- demonstrate a clear seasonal pattern.
--
-- Limitations:
-- Incomplete calendar years (2010 and 2026) and
-- pandemic years (2020 and 2021) were excluded.
-- Months have different numbers of days.
-- Review dates may differ from actual travel dates.
-- Review activity does not directly measure bookings.

-- =========================================================================
-- Q5 | Is review activity concentrated among a small
-- proportion of listings?
-- =========================================================================
-- Hypothesis: A small proportion of listings accounts
-- for a disproportionately large share of review activity.

WITH ranked_listings AS (
    SELECT
        id,
        number_of_reviews,
        NTILE(5) OVER (
            ORDER BY number_of_reviews DESC, id
        ) AS review_group
    FROM listings
)

SELECT
    review_group,
    COUNT(*) AS total_listings,
    SUM(number_of_reviews) AS total_reviews,
    ROUND(AVG(number_of_reviews), 2) AS avg_reviews,
    MIN(number_of_reviews) AS min_reviews,
    MAX(number_of_reviews) AS max_reviews,
    ROUND(
        SUM(number_of_reviews) * 100.0 /
        (SELECT SUM(number_of_reviews) FROM listings),
        2
    ) AS review_share_pct
FROM ranked_listings
GROUP BY review_group
ORDER BY review_group;

-- Finding Q5:
-- The top 20% of listings account for 476,599 reviews,
-- representing 83.33% of total review activity.
--
-- The bottom 20% account for only 1,638 reviews (0.29%).
--
-- The top 40% of listings account for approximately
-- 93.83% of all review activity.
--
-- The highest-ranked group receives an average of
-- 224.49 reviews per listing, compared with 0.77
-- in the lowest-ranked group.
--
-- The difference between these averages is 223.72.
--
-- The results closely follow the Pareto principle
-- and support the initial hypothesis.
--
-- Limitations:
-- Lifetime review counts may be influenced by listing age.
-- NTILE can separate listings with identical review counts.
-- Review activity does not directly measure bookings,
-- revenue or profitability.

-- =========================================================================
-- Q5.2 | Pareto analysis of review concentration
-- =========================================================================
-- Purpose: Calculate the cumulative percentage of reviews
-- across five equally sized groups of listings.
--
-- Hypothesis: Approximately 20% of listings account
-- for approximately 80% of total review activity.

WITH ranked_listings AS (
    SELECT
        id,
        number_of_reviews,
        NTILE(5) OVER (
            ORDER BY number_of_reviews DESC, id
        ) AS review_group
    FROM listings
),

grouped_reviews AS (
    SELECT
        review_group,
        COUNT(*) AS total_listings,
        SUM(number_of_reviews) AS total_reviews
    FROM ranked_listings
    GROUP BY review_group
)

SELECT
    review_group,
    total_listings,
    total_reviews,
    ROUND(
        total_reviews * 100.0 /
        SUM(total_reviews) OVER (), 2
    ) AS review_share_pct,
    ROUND(
        SUM(total_reviews) OVER (
            ORDER BY review_group
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) * 100.0 /
        SUM(total_reviews) OVER (), 2
    ) AS cumulative_share_pct
FROM grouped_reviews
ORDER BY review_group;

-- Finding Q5.2:
-- The top 20% of listings account for approximately
-- 83.33% of all reviews.
--
-- The top 40% account for approximately 93.83%
-- of total review activity.
--
-- The results closely follow the Pareto principle
-- and support the concentration hypothesis.
--
-- Limitations:
-- Lifetime review counts may be influenced by listing age.
-- NTILE may separate listings with identical review counts.
-- Review concentration does not necessarily imply
-- equivalent revenue or booking concentration.