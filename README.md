# AgriChain

This repo is a Flask web application (`run.py`) using SQLAlchemy + PostgreSQL.

This README is a **single, beginner-friendly AWS deployment guide** for hosting the project with:

- **Frontend EC2 (Public)**: Nginx reverse proxy (users open this IP)
- **Backend EC2 (Private)**: Flask app running with Gunicorn on port `5000`
- **Database (Private)**: AWS **RDS PostgreSQL** (recommended)

If you follow the steps in order, you will finish with:

- A working URL: `http://<FRONTEND_PUBLIC_IP>/`
- Backend not publicly accessible
- PostgreSQL running on RDS and connected to Flask via `.env`

---

## 0) What you are deploying (important)

- **Backend code**: same as local (Flask) → deployed on backend EC2
- **Frontend UI**: your UI is served by Flask templates → in this architecture it is exposed via Nginx on frontend EC2
- **Database**: PostgreSQL → hosted on AWS RDS

You are **not redesigning** the project. You are only hosting it.

---

## 1) AWS architecture (simple + safe)

Traffic flow:

```
User Browser
   |
   |  HTTP :80
   v
Frontend EC2 (Public) - Nginx
   |
   |  Private VPC traffic
   v
Backend EC2 (Private) - Gunicorn/Flask :5000
   |
   |  Private VPC traffic
   v
RDS PostgreSQL (Private) :5432
```

---

## 2) Create VPC + Subnets (AWS Console)

### 2.1 Create VPC
AWS Console → **VPC** → **Create VPC** → *VPC only*

- Name: `agrichain-vpc`
- IPv4 CIDR: `10.0.0.0/16`

### 2.2 Create Subnets
VPC → **Subnets** → **Create subnet**

Create **at least these 3** (recommended 4):

- **Public subnet (Frontend)**
  - Name: `agrichain-public-subnet-a`
  - CIDR: `10.0.1.0/24`
  - AZ: choose one (example: `ap-south-1a`)
  - After creation: enable **Auto-assign public IPv4**

- **Private subnet A (Backend)**
  - Name: `agrichain-private-subnet-a`
  - CIDR: `10.0.2.0/24`
  - AZ: same as public subnet A

- **Private subnet B (RDS needs 2 subnets/AZs)**
  - Name: `agrichain-private-subnet-b`
  - CIDR: `10.0.3.0/24`
  - AZ: different from subnet A (example: `ap-south-1b`)

Optional (recommended): add a second public subnet in another AZ.

---

## 3) Internet Gateway + Route Tables (AWS Console)

### 3.1 Internet Gateway
VPC → **Internet Gateways** → **Create**

- Name: `agrichain-igw`
- Attach it to: `agrichain-vpc`

### 3.2 Public Route Table
VPC → **Route tables** → **Create route table**

- Name: `public-rt`
- VPC: `agrichain-vpc`

Routes:

- Add route: `0.0.0.0/0` → `agrichain-igw`

Subnet associations:

- Associate `agrichain-public-subnet-a`

### 3.3 Private Route Table
Create another route table:

- Name: `private-rt`
- VPC: `agrichain-vpc`

Routes:

- Keep default local route only (no internet route)

Subnet associations:

- Associate `agrichain-private-subnet-a`
- Associate `agrichain-private-subnet-b`

Note: Without NAT, instances in private subnets **cannot** access the internet.
For beginners, it’s okay to assign a **temporary public IP** during setup.

---

## 4) Security Groups (AWS Console)

### 4.1 Frontend SG: `agrichain-frontend-sg`
Inbound:

- SSH `22` from **Your IP only**
- HTTP `80` from `0.0.0.0/0`
- (Optional) HTTPS `443` from `0.0.0.0/0`

### 4.2 Backend SG: `agrichain-backend-sg`
Inbound:

- SSH `22` from **Frontend SG** (recommended)
- Custom TCP `5000` from **Frontend SG**

During initial setup only, you may temporarily allow SSH `22` from **your IP**, then remove it.

### 4.3 RDS SG: `agrichain-rds-sg`
Inbound:

- PostgreSQL `5432` from **Backend SG**

---

## 5) Launch EC2 instances (AWS Console)

### 5.1 Frontend EC2 (Public)
EC2 → **Launch instance**:

- Ubuntu 22.04
- t2.micro
- VPC: `agrichain-vpc`
- Subnet: `agrichain-public-subnet-a`
- Auto-assign public IP: **Enable**
- Security Group: `agrichain-frontend-sg`
- Key pair: create and download

### 5.2 Backend EC2 (Private)

- Ubuntu 22.04
- t2.micro
- VPC: `agrichain-vpc`
- Subnet: `agrichain-private-subnet-a`
- Security Group: `agrichain-backend-sg`

Setup-friendly option (beginner):

- Temporarily assign a public IP to install packages and clone repo.
- After setup: remove public IP (backend becomes private).

---

## 6) Create RDS PostgreSQL (AWS Console)

RDS → **Create database**:

- Engine: PostgreSQL
- Public access: **No**
- VPC: `agrichain-vpc`
- Subnet group: include `agrichain-private-subnet-a` + `agrichain-private-subnet-b`
- Security group: `agrichain-rds-sg`
- DB name (example): `crop_price_db`
- Username/password: set and save

After RDS is ready, copy:

- **RDS endpoint** (host)
- DB name, username, password

---

## 7) Backend setup (Ubuntu) — Flask via Gunicorn

SSH to backend EC2 and run:

```bash
sudo apt update
sudo apt install -y python3-venv python3-pip git postgresql-client

git clone https://github.com/<YOUR_USERNAME>/<YOUR_REPO>.git
cd <YOUR_REPO>

python3 -m venv venv
source venv/bin/activate

pip install -r requirements.txt
```

### 7.1 Create `.env` on backend
Create `.env` in the repo root (same folder as `run.py`):

```env
DEBUG=False
SECRET_KEY=change-this-to-a-long-random-string

DB_ENGINE=postgresql
DB_USERNAME=<RDS_USERNAME>
DB_PASS=<RDS_PASSWORD>
DB_HOST=<RDS_ENDPOINT>
DB_PORT=5432
DB_NAME=crop_price_db

# optional
GOOGLE_MAPS_API_KEY=
```

Important:

- When `DEBUG=False`, `run.py` uses **Production config**.
- With `DB_ENGINE=postgresql`, the app uses PostgreSQL (not SQLite).

### 7.2 Import database schema into RDS (run once)
This repo includes schema at `database/postgresql_schema.sql`.

Run from backend EC2:

```bash
psql "host=<RDS_ENDPOINT> port=5432 dbname=crop_price_db user=<RDS_USERNAME> password=<RDS_PASSWORD>" \
  -f database/postgresql_schema.sql
```

Warning:

- The schema file contains destructive statements (DROP/CREATE). Use on a fresh DB or when you are okay resetting data.

### 7.3 Start the backend with Gunicorn
Your Flask app object is created in `run.py` as `app`, so use:

```bash
./venv/bin/gunicorn -w 2 -b 0.0.0.0:5000 run:app
```

---

## 8) Keep backend running (systemd service)

Create a service file on backend EC2:

```bash
sudo nano /etc/systemd/system/agrichain.service
```

Paste (update paths if your repo folder name differs):

```ini
[Unit]
Description=AgriChain Flask (Gunicorn)
After=network.target

[Service]
User=ubuntu
WorkingDirectory=/home/ubuntu/<YOUR_REPO>
EnvironmentFile=/home/ubuntu/<YOUR_REPO>/.env
ExecStart=/home/ubuntu/<YOUR_REPO>/venv/bin/gunicorn -w 2 -b 0.0.0.0:5000 run:app
Restart=always

[Install]
WantedBy=multi-user.target
```

Enable + start:

```bash
sudo systemctl daemon-reload
sudo systemctl enable agrichain
sudo systemctl start agrichain
sudo systemctl status agrichain
```

---

## 9) Frontend setup (Nginx reverse proxy)

SSH to frontend EC2 and run:

```bash
sudo apt update
sudo apt install -y nginx
```

Create Nginx config:

```bash
sudo nano /etc/nginx/sites-available/agrichain
```

Paste (replace backend private IP):

```nginx
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://10.0.2.X:5000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
```

Enable + restart:

```bash
sudo ln -s /etc/nginx/sites-available/agrichain /etc/nginx/sites-enabled/agrichain
sudo nginx -t
sudo systemctl restart nginx
```

Now open in browser:

- `http://<FRONTEND_PUBLIC_IP>/`

---

## 10) Final lock-down (recommended)

- Remove backend public IP (make it fully private)
- Ensure backend SG allows:
  - `5000` only from frontend SG
  - SSH only from frontend SG

---

## 11) Quick verification checklist

- From frontend EC2:
  - `curl http://10.0.2.X:5000/` should return HTML
- From your laptop:
  - `http://<FRONTEND_PUBLIC_IP>/` loads the site
- Backend logs:
  - `sudo journalctl -u agrichain -n 100 --no-pager`

---

## 12) Common problems (fast fixes)

### App uses SQLite on AWS
- Ensure `.env` exists beside `run.py` on backend
- Ensure `.env` has `DB_ENGINE=postgresql`
- Restart service: `sudo systemctl restart agrichain`

### Frontend shows 502 Bad Gateway
- Backend service down: `sudo systemctl status agrichain`
- Wrong backend private IP in Nginx config
- Backend SG not allowing port `5000` from frontend SG

### RDS connection error
- RDS SG must allow `5432` from backend SG
- DB name/username/password incorrect in `.env`
- Schema not imported

---

## 13) Optional: PostgreSQL setup notes

There is also a PostgreSQL guide at:

- `database/POSTGRESQL_SETUP_GUIDE.md`

But **this README already contains the full AWS steps**.
