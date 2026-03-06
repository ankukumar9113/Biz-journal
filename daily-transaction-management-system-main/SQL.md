# SQL Quick Reference Guide

## Setup: Add MySQL to PATH (PowerShell)

Run this command in PowerShell to add MySQL to your PATH temporarily:

```powershell
$env:Path += ";C:\Program Files\MySQL\MySQL Server 9.5\bin"
```

After running this, you can use `mysql` commands directly in your terminal.

---

## Connecting to Database

```bash
# Connect to bizjournal database
mysql -u root -p bizjournal
```

Or use full path:
```powershell
& "C:\Program Files\MySQL\MySQL Server 9.5\bin\mysql.exe" -u root -p bizjournal
```
pass: root
---

## View All Tables

```sql
-- Use the bizjournal database
USE bizjournal;

-- Show all tables in the database
SHOW TABLES;
```

**Expected Output:**
```
+---------------------+
| Tables_in_bizjournal|
+---------------------+
| credit_sales        |
| transactions        |
| users               |
+---------------------+
```

---

## View Table Details

### Show Table Structure (DESCRIBE)

```sql
-- Show structure of users table
DESCRIBE users;

-- Show structure of transactions table
DESCRIBE transactions;

-- Show structure of credit_sales table
DESCRIBE credit_sales;
```

---

### Show Complete Table Definition

```sql
-- Show CREATE TABLE statement for users
SHOW CREATE TABLE users;

-- Show CREATE TABLE statement for transactions
SHOW CREATE TABLE transactions;

-- Show CREATE TABLE statement for credit_sales
SHOW CREATE TABLE credit_sales;
```

---

## View All Data in Tables

```sql
-- View all users
SELECT * FROM users;

-- View all transactions
SELECT * FROM transactions;

-- View all credit sales
SELECT * FROM credit_sales;
```

---

## View Data with Formatting

```sql
-- View users with specific columns
SELECT id, username, role FROM users;

-- ViSELECT id, type, item_name, quantity, amount, date FROM transactions ORDER BY date DESC;
ew recent transactions (ordered by date)

-- View pending credit sales
SELECT customer_name, item_details, amount_due, due_date, status 
FROM credit_sales 
WHERE status = 'PENDING'
ORDER BY due_date ASC;
```

---

## Count Records in Tables

```sql
-- Count total users
SELECT COUNT(*) as total_users FROM users;

-- Count total transactions
SELECT COUNT(*) as total_transactions FROM transactions;

-- Count total credit sales
SELECT COUNT(*) as total_credit_sales FROM credit_sales;

-- Count pending credit sales
SELECT COUNT(*) as pending_credit_sales 
FROM credit_sales 
WHERE status = 'PENDING';
```

---

## View Table Information

```sql
-- Show indexes for users table
SHOW INDEX FROM users;

-- Show indexes for transactions table
SHOW INDEX FROM transactions;

-- Show indexes for credit_sales table
SHOW INDEX FROM credit_sales;

-- Show columns in users table
SHOW COLUMNS FROM users;

-- Show columns in transactions table
SHOW COLUMNS FROM transactions;

-- Show columns in credit_sales table
SHOW COLUMNS FROM credit_sales;
```

---

## Useful Admin Queries

```sql
-- Get current database name
SELECT DATABASE();

-- Show MySQL version
SELECT VERSION();

-- Show current user
SELECT USER();

-- Show current date and time
SELECT NOW();

-- Show all databases
SHOW DATABASES;
```

---

## Exit MySQL

```sql
-- Exit MySQL console
EXIT;
```

Or press `Ctrl + C`







```
electric
123456
```