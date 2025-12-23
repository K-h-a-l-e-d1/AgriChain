# 🪟 Windows Guide - How to Run the Application

## 📋 Prerequisites Check

### Step 1: Check Python Installation

Open **Command Prompt** or **PowerShell** and type:
```cmd
python --version
```

**Expected Output**: `Python 3.x.x`

**If not installed**:
- Download from: https://www.python.org/downloads/
- During installation, check ✅ "Add Python to PATH"
- Restart your computer after installation

### Step 2: Check pip Installation

```cmd
pip --version
```

**Expected Output**: `pip 23.x.x`

**If not working**:
```cmd
python -m ensurepip --upgrade
```

---

## 🚀 Step-by-Step: Running the Application

### Step 1: Open Command Prompt or PowerShell

1. Press `Windows Key + R`
2. Type `cmd` or `powershell`
3. Press Enter

### Step 2: Navigate to Project Folder

```cmd
cd E:\AgriChain
```

**Or if you're in a different location:**
```cmd
cd path\to\your\project
```

### Step 3: Create Virtual Environment (Recommended)

**Option A: Using venv (Recommended)**
```cmd
python -m venv venv
```

**Option B: If venv not available**
```cmd
python -m virtualenv venv
```

**Activate Virtual Environment:**
```cmd
# In Command Prompt (cmd)
venv\Scripts\activate

# In PowerShell
venv\Scripts\Activate.ps1
```

**If PowerShell gives error**, run this first:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

**You should see**: `(venv)` at the start of your command line

### Step 4: Install Dependencies

```cmd
pip install -r requirements.txt
```

**This will install:**
- Flask
- Flask-Login
- Flask-SQLAlchemy
- WTForms
- And other required packages

**Wait for installation to complete** (may take 2-5 minutes)

### Step 5: Set Environment Variables (Optional)

Create a file named `.env` in the project root folder:

**Using Notepad:**
```cmd
notepad .env
```

**Add these lines:**
```env
DEBUG=True
SECRET_KEY=your-secret-key-here-change-this

# PostgreSQL (set these to use PostgreSQL instead of SQLite)
DB_ENGINE=postgresql
DB_USERNAME=postgres
DB_PASS=your_postgres_password
DB_HOST=localhost
DB_PORT=5432
DB_NAME=crop_price_db

# Google Maps (for /map)
GOOGLE_MAPS_API_KEY=your_google_maps_key
```

**Save and close** (Ctrl+S, then close Notepad)

### Step 6: Run the Application

```cmd
python run.py
```

**You should see output like:**
```
 * Running on http://127.0.0.1:5000
 * Debug mode: on
```

### Step 7: Open in Browser

1. Open your web browser (Chrome, Firefox, Edge)
2. Go to: `http://localhost:5000`
3. Or: `http://127.0.0.1:5000`

**You should see**: The homepage with Bangla text and styled design

---

