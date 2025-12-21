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

## 🐛 Troubleshooting

### Issue 1: "python is not recognized"

**Solution:**
1. Reinstall Python with "Add to PATH" checked
2. Or use full path: `C:\Python3x\python.exe run.py`

### Issue 2: "pip is not recognized"

**Solution:**
```cmd
python -m pip install -r requirements.txt
```

### Issue 3: "ModuleNotFoundError: No module named 'flask'"

**Solution:**
```cmd
# Make sure virtual environment is activated
# You should see (venv) in command prompt
pip install -r requirements.txt
```

### Issue 4: "Port 5000 already in use"

**Solution:**
```cmd
# Use different port
flask run --port=5001
```

Then access: `http://localhost:5001`

### Issue 5: CSS Not Loading (White Background)

**Solution:**
1. **Check Flask is running** - You should see "Running on http://..."
2. **Clear browser cache**: Press `Ctrl + F5`
3. **Check browser console**: Press `F12` → Network tab → Look for `agrichain.css`
4. **Try direct URL**: `http://localhost:5000/static/assets/css/agrichain.css`

### Issue 6: PowerShell Script Execution Error

**Solution:**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

Then try activating venv again.

---

## 📝 Quick Command Reference

```cmd
# Navigate to project
cd E:\AgriChain

# Create virtual environment
python -m venv venv

# Activate virtual environment (Command Prompt)
venv\Scripts\activate

# Activate virtual environment (PowerShell)
venv\Scripts\Activate.ps1

# Install dependencies
pip install -r requirements.txt

# Run application
python run.py

# Stop application
Press Ctrl+C
```

---

## ✅ Verification Checklist

After running, check:

- [ ] Flask server starts without errors
- [ ] Browser shows: `http://localhost:5000`
- [ ] Page loads (not blank white)
- [ ] CSS styles are visible (blue header, styled cards)
- [ ] Bangla text displays correctly
- [ ] No errors in browser console (F12)

---

## 🎯 What Happens When You Run

1. **Flask starts** on `http://localhost:5000`
2. By default it can use **SQLite** (`apps/db.sqlite3`)
3. If you set PostgreSQL env vars (`DB_ENGINE=postgresql` etc.), it will use **PostgreSQL**
3. **Static files** (CSS/JS) are served from `apps/static/`
4. **Templates** are rendered from `apps/templates/`

---

## 🐘 PostgreSQL Setup (Copy-Paste)

1. Create database in pgAdmin: `crop_price_db`
2. Import schema:
   - Open `database/postgresql_schema.sql`
   - Copy all
   - Paste into pgAdmin Query Tool for `crop_price_db`
   - Execute (F5)
3. Verify tables:
```sql
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;
```

Full guide: `database/POSTGRESQL_SETUP_GUIDE.md`

---

## 📊 Current Status

- ✅ **Frontend**: CSS, Bootstrap, JavaScript (working)
- ✅ **Backend**: Flask (working)
- ✅ **Database**: SQLite (default) or PostgreSQL (recommended when configured)

---

## 🚀 Next Steps (After Running Successfully)

1. **Test the pages**:
   - Homepage: `http://localhost:5000`
   - Login: `http://localhost:5000/login`
   - Register: `http://localhost:5000/register`

2. **Create database models** (when ready):
   - Users, Prices, Crops, Districts, etc.

3. **Configure PostgreSQL** (recommended):
   - Follow `database/POSTGRESQL_SETUP_GUIDE.md`
   - Add the PostgreSQL env vars in `.env`

---

**If you encounter any errors**, check the error message and refer to the Troubleshooting section above!

