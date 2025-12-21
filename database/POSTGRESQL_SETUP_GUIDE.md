# 🐘 PostgreSQL Database Setup - Step-by-Step Guide

This guide shows how to set up PostgreSQL (Local or AWS RDS), import the provided schema, configure the Flask app, and verify everything is connected.

---

## 1) Choose your PostgreSQL target

You can use either:
- **Local PostgreSQL** (recommended for development)
- **AWS RDS PostgreSQL** (recommended for production)

---

## 2) Install / Access PostgreSQL

### Option A: Local PostgreSQL (Windows)
1. Install **PostgreSQL** (includes `psql`) and **pgAdmin 4**.
2. Make sure PostgreSQL service is running.

### Option B: AWS RDS PostgreSQL
1. Create an **RDS PostgreSQL** instance.
2. Allow inbound connections to port `5432` from your IP in the RDS Security Group.
3. Connect using **pgAdmin 4** (Register → Server):
   - Host name/address: your RDS endpoint
   - Port: `5432`
   - Maintenance DB: `postgres`
   - Username/Password: your RDS master credentials

---

## 3) Create the database

Database name used in this project guide: `crop_price_db`

### Using pgAdmin
1. Open **pgAdmin 4**
2. Connect to your server
3. Right-click **Databases** → **Create** → **Database**
4. Name: `crop_price_db`
5. Click **Save**

---

## 4) Import the schema (tables + constraints)

1. In pgAdmin, right-click `crop_price_db` → **Query Tool**
2. Open file: `database/postgresql_schema.sql`
3. **Select ALL** (Ctrl+A) → Copy
4. Paste into Query Tool
5. Execute (F5)

---

## 5) Verify database objects

Run:
```sql
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;
```

You should see the full list of tables (the schema file creates the full set).

---

## 6) Configure Flask to use PostgreSQL

### 6.1 Install the PostgreSQL driver
This repo uses SQLAlchemy; for PostgreSQL you need a driver:
```powershell
pip install psycopg2-binary
```

### 6.2 Create `.env` in project root
Create a `.env` file beside `run.py`:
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

For **AWS RDS**, use:
- `DB_HOST` = your RDS endpoint
- `DB_USERNAME` / `DB_PASS` = your RDS master credentials
- `DB_NAME` = the database you created

---

## 7) Run the app and confirm the connection

1. Install Python requirements (if not already):
```powershell
pip install -r requirements.txt
```

2. Start Flask:
```powershell
python run.py
```

3. Confirm it is using PostgreSQL:
- In non-debug mode the app uses the `Production` config which builds the PostgreSQL URI from `.env`.

---

## 8) Common troubleshooting

### Connection refused
- PostgreSQL not running (local)
- RDS security group not allowing your IP
- Wrong host/port

### Authentication failed
- Wrong `DB_USERNAME` / `DB_PASS`

### Database does not exist
- Create `crop_price_db` first in pgAdmin and rerun

---

## 🔗 Feature → PostgreSQL Table Mapping (How Each Page Connects)

This project currently renders templates and includes a PostgreSQL schema. When you connect backend queries, use the following table mapping:

### 1) Authentication (Login/Register)
- **Tables**:
  - `users`
- **Read/Write**:
  - Register: `INSERT INTO users (...)`
  - Login: `SELECT * FROM users WHERE username = ...`

### 2) Price Dashboard (`/price-dashboard`)
- **Tables**:
  - `prices`, `crops`, `districts`, `upazilas`, `divisions`
- **Read**:
  - Latest approved prices per crop + district

### 3) Price Prediction (`/price-prediction`)
- **Tables**:
  - `ml_predictions`, `prices`, `crops`, `districts`
- **Read**:
  - Historical prices + saved prediction rows (if you store forecasts)

### 4) Map (`/map`)
- **Tables**:
  - `districts`, `prices`, `crops`
- **Read**:
  - District list + latest price values used for markers

### 5) Crop Info (`/crop-info`)
- **Tables**:
  - `crops`, `prices`, `price_trends`
- **Read**:
  - Crop details + trend/price history by district

### 6) Marketplace (`/marketplace`)
- **Tables**:
  - `farmer_stock`, `buyer_requests`, `matches`, `users`, `crops`, `districts`
- **Read/Write**:
  - Farmers post stock: `INSERT INTO farmer_stock`
  - Buyers post demand: `INSERT INTO buyer_requests`
  - Matching: `INSERT INTO matches`

### 7) Admin Verification / Logs (dashboards templates)
- **Tables**:
  - `prices`, `agent_submissions`, `flagged_prices`, `admin_logs`, `notifications`
- **Read/Write**:
  - Approve/reject: update `prices.status`, write `admin_logs`
