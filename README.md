# DBT Iceberg POC

A dbt project demonstrating integration with Apache Iceberg table format on Google Cloud Platform using BigLake Metastore.

## Overview

This project showcases a medallion architecture (bronze, silver, gold) for data processing using dbt with BigQuery and Iceberg tables. It demonstrates how to:

- Leverage Apache Iceberg table format with BigQuery
- Use BigLake Metastore for catalog management
- Implement incremental models with Iceberg
- Organize data using the medallion architecture pattern

## Architecture

```
Bronze Layer (bronze schema)
  └─> External data sources and raw ingestion
  
Silver Layer (silver schema)
  └─> Cleaned and transformed data (incremental materialization)
  
Gold Layer (gold schema)
  └─> Business-ready aggregated views
```

## Prerequisites

- Python 3.x
- Google Cloud Platform account with:
  - BigQuery API enabled
  - Cloud Storage bucket for Iceberg tables
  - Service account with appropriate permissions
- dbt installed (managed via uv in this project)

### Required GCP Permissions

Your service account needs:
- `BigQuery Data Editor`
- `BigQuery Job User`
- `Storage Object Admin` (for the Iceberg GCS bucket)

## Setup Instructions

### 1. Set Up Python Environment

This project uses `uv` for dependency management:

```bash
# Install dependencies
uv sync
```

### 2. Configure Environment Variables

Create a `.env` file in the project root (use `.env.example` as template):

```bash
cp .env.example .env
```

Edit `.env` and set the following variables:

```bash
GCP_PROJECT_ID=your-gcp-project-id
GCP_KEYFILE_PATH=path/to/your/service-account-key.json
GCS_ICEBERG_BUCKET=gs://your-bucket-name-iceberg
```

### 3. Set Up GCP Service Account

1. Create a service account in your GCP project
2. Download the JSON key file
3. Place it in your project directory (e.g., `dbt_sa_key.json`)
4. Update the `GCP_KEYFILE_PATH` in your `.env` file

**Important**: Never commit the service account key file to git!

### 4. Create GCS Bucket for Iceberg

```bash
# Replace with your project ID and preferred location
gsutil mb -p your-gcp-project-id -l EU gs://your-bucket-name-iceberg
```

### 5. Export Environment Variables

Before running dbt commands, export the environment variables:

```bash
export GCP_PROJECT_ID="your-gcp-project-id"
export GCP_KEYFILE_PATH="dbt_sa_key.json"
export GCS_ICEBERG_BUCKET="gs://your-bucket-name-iceberg"
```

Or use a tool like `direnv` or `python-dotenv` to automatically load them.

## Running the Project

```bash
# Run all models
dbt run

# Run specific layer
dbt run --select bronze
dbt run --select silver
dbt run --select gold

# Run specific model
dbt run --select silver_transactions
```
## Configuration Files

### profiles.yml

Configures the connection to BigQuery. Uses environment variables for sensitive data:

- `GCP_PROJECT_ID`: Your GCP project ID
- `GCP_KEYFILE_PATH`: Path to service account JSON key file

### catalogs.yml

Configures the Iceberg catalog using BigLake Metastore:

- `GCS_ICEBERG_BUCKET`: GCS bucket path for Iceberg table storage

### dbt_project.yml

Project-level configuration including:
- Model materialization strategies
- Schema organization
- Model-specific configurations
- 
## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Resources

- [dbt Documentation](https://docs.getdbt.com/)
- [BigQuery Documentation](https://cloud.google.com/bigquery/docs)
- [Apache Iceberg Documentation](https://iceberg.apache.org/)
- [BigLake Metastore](https://cloud.google.com/bigquery/docs/biglake-intro)
