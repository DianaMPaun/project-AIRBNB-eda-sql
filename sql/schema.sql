-- =========================================================================
-- schema.sql - the tables your database is made of
--
-- Project 1 | SQL: From Data to Insight
-- Written for SQLite.
-- =========================================================================

-- SQLite does not enforce foreign keys unless you ask it to, once per
-- connection. Without this line a broken key is accepted in silence.
PRAGMA foreign_keys = ON;

-- HOSTS TABLE

CREATE TABLE hosts (
    host_id INTEGER PRIMARY KEY,
    host_name TEXT,
    host_location TEXT,
    host_is_superhost INTEGER CHECK (host_is_superhost IN (0, 1)),
    host_identity_verified INTEGER CHECK (host_identity_verified IN (0, 1)),
    host_has_profile_pic INTEGER CHECK (host_has_profile_pic IN (0, 1)),
    hosts_time_as_host_years INTEGER,
    hosts_time_as_host_months INTEGER,
    calculated_host_listings_count INTEGER
);

-- NEIGHBOURHOODS TABLE

CREATE TABLE neighbourhoods (
    neighbourhood_id INTEGER PRIMARY KEY,
    neighbourhood_name TEXT NOT NULL UNIQUE
);

-- LISTINGS TABLE

CREATE TABLE listings (
    id INTEGER PRIMARY KEY,
    host_id INTEGER NOT NULL,
    neighbourhood_id INTEGER NOT NULL,
    name TEXT,
    listing_url TEXT,
    last_scraped TEXT,
    latitude REAL,
    longitude REAL,
    property_type TEXT,
    room_type TEXT,
    accommodates INTEGER,
    bathrooms_text TEXT,
    bedrooms REAL,
    beds REAL,
    price REAL,
    minimum_nights INTEGER,
    maximum_nights INTEGER,
    has_availability INTEGER CHECK (has_availability IN (0, 1)),
    availability_30 INTEGER,
    availability_60 INTEGER,
    availability_90 INTEGER,
    availability_365 INTEGER,
    number_of_reviews INTEGER,
    number_of_reviews_ltm INTEGER,
    number_of_reviews_l30d INTEGER,
    first_review TEXT,
    last_review TEXT,
    review_scores_rating REAL,
    review_scores_accuracy REAL,
    review_scores_cleanliness REAL,
    review_scores_checkin REAL,
    review_scores_communication REAL,
    review_scores_location REAL,
    review_scores_value REAL,
    reviews_per_month REAL,

    FOREIGN KEY (host_id)
        REFERENCES hosts(host_id),

    FOREIGN KEY (neighbourhood_id)
        REFERENCES neighbourhoods(neighbourhood_id)
);

-- REVIEWS TABLE

CREATE TABLE reviews (
    id INTEGER NOT NULL,
    listing_id INTEGER NOT NULL,
    date TEXT NOT NULL,
    reviewer_id INTEGER NOT NULL,
    reviewer_name TEXT,
    comments TEXT,

    PRIMARY KEY (id, listing_id),

    FOREIGN KEY (listing_id)
        REFERENCES listings(id)
);

-- CREATE INDEXES

CREATE INDEX idx_listings_host_id
ON listings(host_id);

CREATE INDEX idx_listings_neighbourhood_id
ON listings(neighbourhood_id);

CREATE INDEX idx_reviews_listing_id
ON reviews(listing_id);

CREATE INDEX idx_reviews_date
ON reviews(date);