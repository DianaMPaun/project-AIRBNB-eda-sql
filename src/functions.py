"""Reusable functions for the Amsterdam Airbnb data pipeline."""

# Imports and configuration

import sqlite3
import pandas as pd

from pathlib import Path
from contextlib import closing


# Project paths
ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw"
CLEAN = ROOT / "data" / "clean"
DB = ROOT / "data" / "project.db"
SCHEMA = ROOT / "sql" / "schema.sql"

# Data asquisition

def load_data(filename, **kwargs):
    """
    Load a raw CSV dataset.

    Parameters
    ----------
    filename : str
        Name of the file inside data/raw/.
    **kwargs
        Additional arguments passed to pandas.read_csv.

    Returns
    -------
    pandas.DataFrame
        Loaded dataset.
    """
    filepath = RAW / filename

    if not filepath.exists():
        raise FileNotFoundError(f"Dataset not found: {filepath}")

    return pd.read_csv(filepath, **kwargs)

# Exploratory data analysis

def missing_values_summary(df, decimals=2):
    """
    Summarize missing values in a DataFrame.

    Parameters
    ----------
    df : pandas.DataFrame
        Dataset to analyse.
    decimals : int, default 2
        Number of decimal places used for rounding.

    Returns
    -------
    pandas.DataFrame
        Missing value counts and percentages, sorted
        by percentage in descending order.
    """
    summary = pd.DataFrame({
        "missing_values": df.isna().sum(),
        "missing_percentage": df.isna().mean() * 100
    })

    return (
        summary[summary["missing_values"] > 0]
        .sort_values("missing_percentage", ascending=False)
        .round(decimals)
    )

# Data cleaning

def clean_price(series):
    """
    Convert formatted Airbnb prices into numeric values.

    Currency symbols and thousands separators are removed.
    Missing values are preserved.

    Parameters
    ----------
    series : pandas.Series
        Original price column.

    Returns
    -------
    pandas.Series
        Numeric price values.
    """
    cleaned = (
        series.astype("string")
        .str.replace("$", "", regex=False)
        .str.replace(",", "", regex=False)
        .str.strip()
    )

    return pd.to_numeric(cleaned, errors="coerce")

# Convert Boolean values

def convert_boolean(series):
    """
    Convert Airbnb Boolean values into SQLite-compatible integers.

    Parameters
    ----------
    series : pandas.Series
        Column containing 't', 'f' or missing values.

    Returns
    -------
    pandas.Series
        Nullable integers: 1 for true and 0 for false.
    """
    return series.map({
        "t": 1,
        "f": 0
    }).astype("Int64")

# Data transformation

# Create lookup tables

def make_lookup(df, column, id_column, name_column):
    """
    Create a lookup table from a categorical column.

    Parameters
    ----------
    df : pandas.DataFrame
        Source dataset.
    column : str
        Original categorical column.
    id_column : str
        Name of the generated primary key.
    name_column : str
        Name of the descriptive column.

    Returns
    -------
    pandas.DataFrame
        Lookup table containing unique non-null categories
        and sequential identifiers starting at 1.
    """
    lookup = (
        df[[column]]
        .dropna()
        .drop_duplicates()
        .sort_values(column)
        .reset_index(drop=True)
        .rename(columns={column: name_column})
    )

    lookup.insert(
        0,
        id_column,
        range(1, len(lookup) + 1)
    )

    return lookup

# Export cleaned tables

def export_table(df, filename):
    """
    Export a cleaned DataFrame into data/clean/.

    Parameters
    ----------
    df : pandas.DataFrame
        Table to export.
    filename : str
        Output CSV filename.

    Returns
    -------
    pathlib.Path
        Path of the exported file.
    """
    CLEAN.mkdir(parents=True, exist_ok=True)

    filepath = CLEAN / filename

    df.to_csv(filepath, index=False)

    return filepath

# Database operations

# Connect to SQLite

def connect_database(db_path=DB):
    """
    Open a SQLite connection with foreign key enforcement.

    Parameters
    ----------
    db_path : str or pathlib.Path
        SQLite database location.

    Returns
    -------
    sqlite3.Connection
        Active database connection. The caller must close it.
    """
    conn = sqlite3.connect(db_path)

    conn.execute("PRAGMA foreign_keys = ON;")

    return conn

# Load a table

def load_table(df, table_name, conn, chunksize=5000):
    """
    Append records to an existing SQLite table.

    Parameters
    ----------
    df : pandas.DataFrame
        Records to insert.
    table_name : str
        Destination table name.
    conn : sqlite3.Connection
        Active database connection.
    chunksize : int, default 5000
        Number of records written per batch.

    Returns
    -------
    int
        Number of rows reported as inserted.
    """
    return df.to_sql(
        table_name,
        conn,
        if_exists="append",
        index=False,
        chunksize=chunksize
    )

# Execute SQL queries

def run_query(sql, db_path=DB, params=None):
    """
    Execute a SQL query and return its results.

    Parameters
    ----------
    sql : str
        SQL query.
    db_path : str or pathlib.Path
        Existing SQLite database location.
    params : tuple or dict, optional
        Parameters passed to the SQL query.

    Returns
    -------
    pandas.DataFrame
        Query results.
    """
    if not Path(db_path).exists():
        raise FileNotFoundError(f"Database not found: {db_path}")

    with closing(connect_database(db_path)) as conn:
        return pd.read_sql_query(sql, conn, params=params)

# Validate database integrity

def validate_database(conn):
    """
    Check SQLite database integrity and foreign key violations.

    Parameters
    ----------
    conn : sqlite3.Connection
        Active database connection.

    Returns
    -------
    dict
        Integrity status and foreign key violation records.
    """
    integrity = conn.execute(
        "PRAGMA integrity_check;"
    ).fetchall()

    violations = conn.execute(
        "PRAGMA foreign_key_check;"
    ).fetchall()

    return {
        "integrity_ok": integrity == [("ok",)],
        "foreign_key_violations": violations,
        "is_valid": integrity == [("ok",)] and not violations
    }

