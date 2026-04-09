Global Layoffs Data Analysis using SQL
Overview

This project focuses on cleaning and analyzing a global layoffs dataset using SQL. The goal is to transform raw, inconsistent data into a 
structured format and extract meaningful insights about layoffs across companies, industries, and time.

**Objectives**
Clean and preprocess raw layoffs data
Handle missing and inconsistent values
Remove duplicate records
Standardize data formats
Perform exploratory data analysis (EDA) using SQL
Generate insights on global layoff trends


**Tools & Technologies**
SQL (MySQL)
Window Functions (ROW_NUMBER)
Common Table Expressions (CTEs)
Data Cleaning Techniques


**Data Cleaning Steps**
1. Remove Duplicates
Used ROW_NUMBER() with partitioning to identify duplicate rows
Deleted duplicate records from staging table

3. Standardize Data
Trimmed whitespace from company names
Standardized industry values (e.g., Crypto variations)
Cleaned country names
Converted date column to proper DATE format

5. Handle Missing Values
Replaced blank values with NULL
Populated missing industry values using self-join logic

7. Data Transformation
Created staging tables for safe data processing
Ensured consistent data types across columns


**Key Insights**
Layoffs were concentrated in specific years, indicating economic or industry downturns
Certain industries experienced significantly higher layoffs compared to others
A small number of companies contributed to a large portion of total layoffs



