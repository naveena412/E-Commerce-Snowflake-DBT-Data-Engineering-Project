# E-Commerce End-to-End Data Engineering Pipeline (dbt + Snowflake + AWS)

An end-to-end analytics engineering pipeline that ingests raw marketplace/e-commerce data from AWS S3 into Snowflake and transforms it through a **Medallion Architecture** (`Bronze → Silver → Gold`) using **dbt Core**, complete with dynamic Jinja modeling, **SCD Type-2** historical snapshots, automated data quality tests, and lineage documentation.

---

## Architecture Overview

```text
AWS S3 (Raw CSV/Parquet)
        │
        ▼
┌───────────────────────────────┐
│   SNOWFLAKE: STAGING          │  Raw source tables: bookings, hosts, listings
└───────────────┬───────────────┘
                │
                ▼
┌───────────────────────────────┐
│   SNOWFLAKE: BRONZE           │  Incremental ingestion: bronze_bookings, bronze_hosts, bronze_listings
└───────────────┬───────────────┘
                │
                ▼
┌───────────────────────────────┐
│   SNOWFLAKE: SILVER           │  Cleaned & standardized merge upserts + custom Jinja macros
└───────────────┬───────────────┘
                │
                ▼
┌───────────────────────────────┐
│   SNOWFLAKE: GOLD             │  Ephemeral CTEs ──► Dynamic OBT (Jinja loop) ──► Fact Table
│                               │  SCD Type-2 Snapshots: dim_bookings, dim_hosts, dim_listings
└───────────────────────────────┘
```

---

## Repository Structure

```text
AWS_DBT_Snowflakes/
├── analyses/                     # Ad-hoc analytical SQL queries
├── macros/
│   ├── generate_schema_name.sql  # Custom target schema routing macro
│   ├── multiply.sql              # Reusable numeric calculation macro
│   └── tag.sql                   # Categorical tier classification macro
├── models/
│   ├── bronze/                   # Incremental raw ingestion models
│   ├── silver/                   # Cleaned incremental merge/upsert models
│   ├── gold/
│   │   ├── ephemeral/            # Ephemeral intermediate CTE models
│   │   ├── obt.sql               # Jinja-driven One Big Table
│   │   └── fact.sql              # Core transactional Fact table
│   └── sources/                  # Source definitions (sources.yml)
├── seeds/                        # Static reference data (if applicable)
├── snapshots/
│   ├── dim_bookings.sql          # SCD Type-2 snapshot for bookings
│   ├── dim_hosts.sql             # SCD Type-2 snapshot for hosts
│   └── dim_listings.sql          # SCD Type-2 snapshot for listings
├── tests/
│   └── source_tests.sql          # Singular data quality warning test
├── .gitignore                    # Excludes venv/, target/, dbt_packages/, logs/
├── dbt_project.yml               # Project configs, schemas, and materializations
└── README.md                     # Project documentation
```

---

## Execute Pipeline

```bash
# Verify Snowflake connection and project setup
dbt debug

# Build Bronze, Silver, and Gold models
dbt run --select bronze silver gold

# Build SCD Type-2 dimension snapshots
dbt snapshot

# Run data quality tests
dbt test

# Generate and serve interactive documentation & lineage graph
dbt docs generate
dbt docs serve
```