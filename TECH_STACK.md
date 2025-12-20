# 🛠️ AgriChainBd - Technology Stack

## 📋 Overview

This document describes all technologies, frameworks, and libraries used in the AgriChainBd project.

---

## 🎨 Frontend Technologies

### **Core Technologies**
- **HTML5** - Markup language for web pages
- **CSS3** - Styling and layout
- **JavaScript (ES6+)** - Client-side scripting and interactivity

### **CSS Framework & Design System**
- **Bootstrap 4** - Responsive CSS framework
  - Grid system for responsive layouts
  - Utility classes for styling
  - Components (buttons, cards, forms, modals, etc.)
- **Custom Design System** (Previously based on Argon Dashboard)
  - File: `assets/css/argon.css` - Custom Bootstrap-based design system
  - File: `assets/js/argon.js` - Custom JavaScript components
  - Note: These files are renamed from Argon Dashboard but contain Bootstrap 4-based components

### **Typography & Fonts**
- **Noto Sans Bengali** - Google Fonts for Bangla language support
  - URL: `https://fonts.googleapis.com/css2?family=Noto+Sans+Bengali`
  - Used for all Bangla text content
- **Open Sans** - Google Fonts for English text
  - URL: `https://fonts.googleapis.com/css?family=Open+Sans:300,400,600,700`

### **Icons**
- **Nucleo Icons** - Custom icon font
  - File: `assets/vendor/nucleo/css/nucleo.css`
- **FontAwesome 5** - Icon library
  - File: `assets/vendor/@fortawesome/fontawesome-free/css/all.min.css`

### **Charts & Data Visualization**
- **Chart.js** - JavaScript charting library
  - File: `assets/vendor/chart.js/dist/Chart.min.js`
  - Used for: Price trend charts, prediction graphs, district comparisons

### **Maps**
- **Google Maps JavaScript API** - Interactive maps
  - Library: `maps.googleapis.com/maps/api/js`
  - Features: Bangladesh map view, district markers, info windows
  - Libraries used: `places` (for location services)

### **Template Engine**
- **Jinja2** - Server-side templating engine (Flask's default)
  - Syntax: `{% %}` for logic, `{{ }}` for variables
  - Features: Template inheritance, includes, filters, loops
  - Files: All `.html` files in `apps/templates/`

---

## ⚙️ Backend Technologies

### **Core Framework**
- **Python 3.x** - Programming language
- **Flask** - Lightweight web framework
  - Version: Latest stable
  - Features: Routing, templating, request handling, session management

### **Flask Extensions**
- **Flask-Login** - User session management
  - Used for: Authentication, login/logout, user sessions
- **Flask-SQLAlchemy** - ORM (Object-Relational Mapping)
  - Used for: Database models, queries, relationships
  - Status: To be implemented
- **Flask-Migrate** - Database migration tool
  - Used for: Managing database schema changes
  - Status: To be implemented
- **python-decouple** - Configuration management
  - Used for: Environment variables, secrets management

### **Project Structure (Flask)**
```
apps/
├── __init__.py          # Flask app factory
├── home/                # Home blueprint (public pages)
│   ├── routes.py        # Routes for home, prices, marketplace, etc.
│   └── templates/       # Home page templates
├── authentication/      # Authentication blueprint
│   ├── routes.py        # Login, register, logout routes
│   └── templates/       # Login/register templates
└── templates/           # Shared templates
    ├── layouts/         # Base templates
    └── includes/        # Reusable components
```

---

## 🗄️ Database

### **Primary Database**
- **PostgreSQL** - Relational database management system
  - Schema file: `database/agrichainbd_postgresql.sql`
  - Status: Schema ready, models to be implemented

### **Development Database** (Current)
- **SQLite** - Lightweight file-based database
  - File: `instance/db.sqlite3` (if created)
  - Status: Used for development, will migrate to PostgreSQL

### **Database Schema** (PostgreSQL)
- 15 tables:
  1. `users` - User accounts (Farmer, Agent, Buyer, Admin)
  2. `divisions` - Administrative divisions (8 divisions)
  3. `districts` - Districts (8 districts in Phase-1)
  4. `upazilas` - Sub-districts
  5. `crops` - Crop information (6 crops in Phase-1)
  6. `prices` - Price data (Government + Agent)
  7. `price_trends` - Price trend analysis
  8. `ml_predictions` - ML model predictions
  9. `farmer_stock` - Farmer crop listings
  10. `buyer_requests` - Buyer crop demands
  11. `matches` - Buyer-Farmer matching
  12. `agent_submissions` - Agent price submissions
  13. `flagged_prices` - AI-flagged suspicious prices
  14. `admin_logs` - System activity logs
  15. `notifications` - User notifications

---

## 🤖 Machine Learning & AI

### **ML Framework** (To be implemented)
- **scikit-learn** - Python ML library
  - Model: Linear Regression (for 7-day price prediction)
  - Status: To be implemented

### **AI Features** (To be implemented)
- **Statistical Anomaly Detection** - Price verification
  - Methods: Z-score, IQR (Interquartile Range)
  - Purpose: Flag suspicious prices

---

## 📦 Package Management

### **Python Dependencies**
- **pip** - Python package installer
- **requirements.txt** - Dependency list
  - Contains: Flask, Flask-Login, Flask-SQLAlchemy, etc.

### **Package Manager** (If needed)
- **npm** - Node.js package manager (for frontend assets if using build tools)
  - Status: Not currently used (static assets included)

---

## 🚀 Deployment (Future)

### **Cloud Platform**
- **AWS (Amazon Web Services)** - Cloud hosting
  - Services to be used:
    - EC2 (Elastic Compute Cloud) - Server hosting
    - RDS (Relational Database Service) - PostgreSQL database
    - S3 (Simple Storage Service) - Static file storage
    - CloudFront - CDN for faster loading

---

## 📱 Mobile Support

### **Responsive Design**
- **Mobile-First Approach** - Designed for mobile devices first
- **Bootstrap 4 Grid System** - Responsive breakpoints
  - Extra Small (xs): < 576px
  - Small (sm): ≥ 576px
  - Medium (md): ≥ 768px
  - Large (lg): ≥ 992px
  - Extra Large (xl): ≥ 1200px

### **Mobile Features**
- Touch-friendly buttons
- Large fonts for readability
- High contrast colors
- Minimal animations (fast loading on slow networks)

---

## 🌐 APIs & External Services

### **Google Services**
- **Google Maps JavaScript API** - Interactive maps
  - Requires: API key from Google Cloud Console
  - Features: Maps, markers, info windows, geocoding (future)

### **Future APIs** (To be implemented)
- **SMS Gateway API** - For SMS price alerts
- **Voice API** - For voice-based chatbot (future)

---

## 🔧 Development Tools

### **Version Control**
- **Git** - Version control system

### **Code Editor**
- Any code editor (VS Code, PyCharm, etc.)

### **Browser Tools**
- Chrome DevTools / Firefox DevTools - For debugging

---

## 📝 Summary

### **Frontend Stack:**
- HTML5 + CSS3 + JavaScript
- Bootstrap 4 (Custom Design System)
- Jinja2 Templates
- Chart.js (for charts)
- Google Maps API (for maps)
- Noto Sans Bengali + Open Sans (fonts)

### **Backend Stack:**
- Python 3.x
- Flask (web framework)
- Flask-Login (authentication)
- Flask-SQLAlchemy (ORM - to be implemented)
- PostgreSQL (database - to be implemented)

### **Design System:**
- Previously: Argon Dashboard (Bootstrap 4 based)
- Now: AgriChainBd Custom Design (based on Bootstrap 4)
- Files: `argon.css` and `argon.js` (renamed, but contain Bootstrap 4 components)

---

## 🔄 Current Status

- ✅ **Frontend**: 100% Complete (Templates, Design, UI)
- ⚠️ **Backend**: ~15% Complete (Structure only, no business logic)
- ⚠️ **Database**: Schema ready, models not created
- ❌ **ML/AI**: Not implemented yet
- ❌ **APIs**: Basic structure only

---

**Last Updated**: 2025
**Project**: AgriChainBd - Bangladesh Crop Price Dashboard

