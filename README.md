# Azure Library Book Loan Data Pipeline

End-to-end data engineering project demonstrating:
- Normalized relational database design
- Document model in Azure Cosmos DB
- Azure Data Factory pipelines for ETL/ELT

## Overview
1. Designed a normalized relational database (4 tables) for library book loans.
2. Transformed it into JSON document model and manually loaded into Cosmos DB.
3. Built two ADF pipelines:
   - XLSX → Azure SQL Database
   - Azure SQL → Cosmos DB (with FOR JSON transformation)

## Architecture
![Library_diagram](https://github.com/user-attachments/assets/f6acdeb0-6159-4053-a58f-bfaec2bde541)


## Screenshots
- Cosmos DB manual load:

<img width="1259" height="613" alt="cosmos_manual_document" src="https://github.com/user-attachments/assets/0d276c02-6849-40ff-b1b1-e6517c05d53f" />
 
<img width="1917" height="873" alt="cosmos_manual_items" src="https://github.com/user-attachments/assets/c7bca250-72ff-4219-825a-220165e4fa3e" />

- ADF Pipeline 1 (XLSX to SQL):

<img width="1918" height="880" alt="adf_pipeline1_diagram" src="https://github.com/user-attachments/assets/aea89163-8c8a-4313-9a6b-c35b87eb70ef" />

- ADF Pipeline 2 (SQL to Cosmos DB): 
<img width="1919" height="912" alt="adf_pipeline2_diagram" src="https://github.com/user-attachments/assets/f2011b97-e7d1-4cf2-a2a4-ef31a09f4cc5" />

- Final Cosmos DB documents:

<img width="1919" height="861" alt="cosmos_pipeline_items" src="https://github.com/user-attachments/assets/ed6beb5a-f828-4aab-ab85-b7cb3c71ddfa" />


## Files
- `xlsx/Library_Loan_DB_JSON.xlsx(2)`: Source data
- `sql/`: Table creation and FOR JSON query
- `adf/`: Exported pipeline JSONs
- `report/`: Full project report

## Tech Stack
- Azure Blob Storage
- Azure SQL Database
- Azure Cosmos DB (NoSQL)
- Azure Data Factory

Built in January 2026.
