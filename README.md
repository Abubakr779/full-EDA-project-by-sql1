# World Layoffs Exploratory Data Analysis (EDA)

## Overview
This project features a comprehensive Exploratory Data Analysis (EDA) performed on a global company layoffs dataset using **MySQL**. The goal is to uncover critical industry trends, identify the most impacted companies and sectors, and analyze layoff patterns across years.

## Tools & Technologies
* **Database Management System:** MySQL
* **Techniques Used:** 
  * Data Preprocessing & Type Casting (`CAST`, `STR_TO_DATE`)
  * Aggregate Functions (`SUM`)
  * Grouping & Filtering
  * Common Table Expressions (CTEs)
  * Advanced Window Functions (`DENSE_RANK`)

## Key Highlights of the Script
* **Data Transformation:** Standardized date formats and converted text fields to proper numerical values.
* **Trend Analysis:** Grouped data by company and industry to pinpoint the highest total layoffs.
* **Ranking Analysis:** Utilized CTEs and `DENSE_RANK()` partitioned by year to determine the top 5 most affected companies per year post-2020.

## File Structure
* `full EDA project by sql 1.sql`: Contains the full SQL queries for data setup and EDA.
*
