# PAN Number Validation (SQL Project)

This project focuses on **data cleaning and validation** of Indian Permanent Account Numbers (PAN).  
The goal is to ensure all PAN numbers follow the official government format and to categorize them as **Valid** or **Invalid**.

---

## 📂 Project Structure
- **PAN Number Validation - Problem Statement.pdf** → Detailed project requirements  
- **postgres_pan_card.sql** → SQL script with data cleaning, validation functions, regex checks, and summary report  
- **PAN_Number_Validation_Dataset.csv** → Raw dataset of PAN numbers  
- **README.md** → Documentation of the project  

---

## 🏗️ Project Objective
- Clean and preprocess PAN data  
- Validate PAN format using **SQL regex and functions**  
- Categorize PANs as **Valid** or **Invalid**  
- Generate a **summary report**  

---

## 🔎 PAN Validation Rules
- PAN must be **10 characters long**  
- Format: `AAAAA1234A`  
  - First 5 characters → Alphabets (A–Z)  
  - Next 4 characters → Digits (0–9)  
  - Last character → Alphabet (A–Z)  
- Additional checks:  
  - No adjacent identical characters (both alphabets and digits)  
  - First 5 alphabets cannot form a sequence (ABCDE, BCDEF)  
  - Middle 4 digits cannot form a sequence (1234, 2345)  

---

## 🛠️ Implementation
- **Data Cleaning**  
  - Removed null values, duplicates, extra spaces  
  - Standardized all PANs to uppercase  

- **Data Validation**  
  - Used **PostgreSQL functions** to detect adjacent and sequential characters  
  - Applied **regex** to match PAN structure  
  - Categorized records as `Valid PAN` or `Invalid PAN`  

- **Summary Report**  
  - Total records processed  
  - Total valid PANs  
  - Total invalid PANs  
  - Total missing/incomplete PANs  

---

## 📊 Example Output (Summary Report)
| Total Records | Valid PANs | Invalid PANs | Missing PANs |
|---------------|------------|--------------|--------------|
| 1000          | 850        | 120          | 30           |

---

## 💡 Skills Demonstrated
- SQL Data Cleaning & Preprocessing  
- Regular Expressions in SQL  
- PostgreSQL Functions (PL/pgSQL)  
- Views & Reporting Queries  
- Data Validation & Categorization  

---