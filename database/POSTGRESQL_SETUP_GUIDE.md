# 🐘 PostgreSQL Database Setup - Copy-Paste Guide

## 📋 Quick Steps

### Step 1: Open PostgreSQL (pgAdmin)

1. Open **pgAdmin 4**
2. Connect to your PostgreSQL server
3. Right-click on **Databases** → **Create** → **Database**
4. Name: `crop_price_db`
5. Click **Save**

### Step 2: Open Query Tool

1. Right-click on `crop_price_db` database
2. Click **Query Tool**

### Step 3: Copy-Paste SQL

1. Open file: `database/postgresql_schema.sql`
2. **Select ALL** (Ctrl+A)
3. **Copy** (Ctrl+C)
4. **Paste** into pgAdmin Query Tool (Ctrl+V)
5. Click **Execute** (F5) or press **F5**

### Step 4: Verify

Run this query to check tables:
```sql
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
ORDER BY table_name;
```

**Should show 15 tables!**

---

## 🔧 Configure Flask

### Step 1: Install PostgreSQL Driver

```powershell
pip install psycopg2-binary
```

### Step 2: Create `.env` File

Create `.env` in project root:

```env
DEBUG=False
SECRET_KEY=your-secret-key-change-this

DB_ENGINE=postgresql
DB_USERNAME=postgres
DB_PASS=your_postgres_password
DB_HOST=localhost
DB_PORT=5432
DB_NAME=crop_price_db
```

**Replace `your_postgres_password` with your actual PostgreSQL password!**

### Step 3: Restart Flask

```powershell
python run.py
```

---

## ✅ Done!

Your PostgreSQL database is ready with all 15 tables!
