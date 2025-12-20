# ⚡ Quick Start - Windows (Before Database)

## 🎯 Fastest Way to Run

### Option 1: Using Batch File (Easiest)

1. **Double-click** `run-windows.bat`
2. Wait for installation (first time only)
3. Browser will open automatically (or go to `http://localhost:5000`)

### Option 2: Manual Steps

#### Step 1: Open PowerShell in Project Folder

1. Navigate to: `E:\argon-dashboard-flask-master`
2. Right-click in folder → **"Open in Terminal"** or **"Open PowerShell window here"**

#### Step 2: Create Virtual Environment (First Time Only)

```powershell
python -m venv venv
```

#### Step 3: Activate Virtual Environment

```powershell
venv\Scripts\Activate.ps1
```

**If you get an error**, run this first:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

#### Step 4: Install Dependencies

```powershell
pip install -r requirements.txt
```

#### Step 5: Run Application

```powershell
python run.py
```

#### Step 6: Open Browser

Go to: `http://localhost:5000`

---

## ✅ What You Should See

1. **Command Prompt/PowerShell shows:**
   ```
   * Running on http://127.0.0.1:5000
   * Debug mode: on
   ```

2. **Browser shows:**
   - Homepage with Bangla text
   - Blue header/navigation
   - Styled cards and buttons
   - Sidebar navigation

---

## 🐛 Common Windows Issues

### Issue: "Execution Policy" Error in PowerShell

**Fix:**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Issue: Python Not Found

**Fix:**
- Reinstall Python from https://www.python.org/downloads/
- Check ✅ "Add Python to PATH" during installation

### Issue: Port Already in Use

**Fix:**
```powershell
# Stop other Flask instances or use different port
flask run --port=5001
```

---

## 📋 One-Time Setup (First Run)

1. ✅ Python installed (you have Python 3.12.2 ✅)
2. ✅ pip installed (you have pip 24.0 ✅)
3. ⬜ Create virtual environment: `python -m venv venv`
4. ⬜ Install packages: `pip install -r requirements.txt`

**After first setup**, just run: `python run.py`

---

## 🎯 No Database Setup Needed!

- SQLite database is **automatically created** on first run
- No configuration needed
- Database file: `apps/db.sqlite3` (created automatically)

**You can run the app immediately** - database setup comes later!

---

## 🚀 Ready to Run?

**Just execute:**
```powershell
python run.py
```

**Then open:** `http://localhost:5000`

That's it! 🎉

