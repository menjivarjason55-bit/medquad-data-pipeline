# MedQuAD Data Engineering Pipeline
# https://www.kaggle.com/datasets/jpmiller/layoutlm/data

## Project Overview

This project focuses on building an end-to-end automated data pipeline using Databricks and SQL. The project follows the Medallion Architecture to ingest, clean, and transform medical question-and-answer data into structured data for analysis.

## Technologies Used

- Databricks
- SQL
- Delta Lake
- Unity Catalog
- Databricks Jobs & Workflows
- Medallion Architecture

## Dataset

The MedQuAD dataset contains 16,412 medical question-and-answer records with the following columns:

- Question
- Answer
- Source
- Focus Area

## Bronze Layer

**Table:** `medquad_bronze`

- Automated CSV ingestion using the read_files() function.
- Inspected column data types.
- Checked for missing values and duplicate records.
- Validated the total record count.

## Challenges and Solutions

During automated ingestion, the CSV import returned 21,309 records instead of the expected 16,412 records.

The issue was resolved by adding the escape setting to properly handle quotation marks within the CSV. After correcting the import settings, the Bronze table returned the expected 16,412 records.

## Silver Layer

**Table:** `medquadmulti_silver`

-
