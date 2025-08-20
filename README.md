# ELEVATELABS_FINAL_PROJECT

🧠 ELEVATE LABS FINAL PROJECT – SQL PROGRAM 

🗂️ Database Setup

Code
CREATE DATABASE ELEVATELABS_FINAL_PROJECT;
USE ELEVATELABS_FINAL_PROJECT;

1️⃣ Household Income & Expense Analysis
---------------------------------------
📊 Table: inc_exp_data
✅ Added Member_ID using row numbers

🧾 Assigned Member_Name based on ID

📐 Reordered columns for clarity

💰 Income & Expense Overview
Monthly Income, Expense, and Annual Income by Member

Income grouped by Education Level

Total Income for larger households with multiple earners

💸 Financial Health Checks
🟢 Positive Balance (Rollover): Members with surplus after expenses

🔴 Borrow Zone: Members with deficits after expenses

📈 Monthly Status Classification: Profit vs. Loss

🧮 View Creation
Created BALANCE view to classify members by monthly financial status


2️⃣ Employee Data Analysis
-------------------------
📊 Table: EMPLOYEE_DATA
🧼 Cleaned and formatted StartDate, ExitDate, and DOB

🛠️ Fixed column encoding issue (EmpID)

🔍 Key Queries
🆕 Most recent joiner

🟢 Active employees with full names

🔴 Employees who have exited

👔 Full-time employee list

👨‍💼 Male employee count

👩‍💼 Female employee count

🌟 Top-rated employees (Rating = 5)

🛒 Active sales employees

📅 Employees who joined within a specific date range

🔄 Pivot View
First names grouped by PayZone using row numbers
