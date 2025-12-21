-- ============================================================
-- Bangladesh Crop Price Dashboard - PostgreSQL Database Schema
-- ============================================================
-- Copy and paste this ENTIRE file into PostgreSQL (pgAdmin Query Tool)
-- ============================================================

-- Step 1: Create Database (Run this first if database doesn't exist)
-- CREATE DATABASE crop_price_db;
-- \c crop_price_db;

BEGIN;

DROP SCHEMA IF EXISTS public CASCADE;
CREATE SCHEMA public;
GRANT ALL ON SCHEMA public TO public;
SET search_path TO public;

-- ============================================================
-- 1. USERS TABLE (Farmer, Agent, Buyer, Admin)
-- ============================================================

CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(64) UNIQUE,
    phone VARCHAR(20),
    password BYTEA NOT NULL,
    user_type VARCHAR(20) NOT NULL DEFAULT 'farmer' CHECK (user_type IN ('farmer', 'agent', 'buyer', 'admin')),
    name VARCHAR(100),
    district VARCHAR(50),
    upazila VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_user_type ON users(user_type);
CREATE INDEX idx_users_district ON users(district);

-- ============================================================
-- 2. DIVISIONS TABLE
-- ============================================================

CREATE TABLE IF NOT EXISTS divisions (
    id SERIAL PRIMARY KEY,
    name_en VARCHAR(50) NOT NULL,
    name_bn VARCHAR(50) NOT NULL,
    code VARCHAR(10) UNIQUE
);

-- Insert 8 Divisions
INSERT INTO divisions (name_en, name_bn, code) VALUES
('Dhaka', 'ঢাকা', 'DHA'),
('Chattogram', 'চট্টগ্রাম', 'CTG'),
('Rajshahi', 'রাজশাহী', 'RAJ'),
('Khulna', 'খুলনা', 'KHU'),
('Barishal', 'বরিশাল', 'BAR'),
('Sylhet', 'সিলেট', 'SYL'),
('Rangpur', 'রংপুর', 'RAN'),
('Mymensingh', 'ময়মনসিংহ', 'MYM')
ON CONFLICT (code) DO NOTHING;

-- ============================================================
-- 3. DISTRICTS TABLE
-- ============================================================

CREATE TABLE IF NOT EXISTS districts (
    id SERIAL PRIMARY KEY,
    division_id INTEGER REFERENCES divisions(id),
    name_en VARCHAR(50) NOT NULL,
    name_bn VARCHAR(50) NOT NULL,
    code VARCHAR(10) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE INDEX idx_districts_division ON districts(division_id);

-- Insert 8 Districts (Phase 1)
INSERT INTO districts (division_id, name_en, name_bn, code) VALUES
((SELECT id FROM divisions WHERE code = 'DHA'), 'Dhaka', 'ঢাকা', 'DHA-01'),
((SELECT id FROM divisions WHERE code = 'CTG'), 'Chattogram', 'চট্টগ্রাম', 'CTG-01'),
((SELECT id FROM divisions WHERE code = 'RAJ'), 'Rajshahi', 'রাজশাহী', 'RAJ-01'),
((SELECT id FROM divisions WHERE code = 'KHU'), 'Khulna', 'খুলনা', 'KHU-01'),
((SELECT id FROM divisions WHERE code = 'BAR'), 'Barishal', 'বরিশাল', 'BAR-01'),
((SELECT id FROM divisions WHERE code = 'SYL'), 'Sylhet', 'সিলেট', 'SYL-01'),
((SELECT id FROM divisions WHERE code = 'RAN'), 'Rangpur', 'রংপুর', 'RAN-01'),
((SELECT id FROM divisions WHERE code = 'MYM'), 'Mymensingh', 'ময়মনসিংহ', 'MYM-01')
ON CONFLICT (code) DO NOTHING;

-- ============================================================
-- 4. UPAZILAS TABLE
-- ============================================================

CREATE TABLE IF NOT EXISTS upazilas (
    id SERIAL PRIMARY KEY,
    district_id INTEGER REFERENCES districts(id),
    name_en VARCHAR(50) NOT NULL,
    name_bn VARCHAR(50) NOT NULL,
    code VARCHAR(10) UNIQUE
);

CREATE INDEX idx_upazilas_district ON upazilas(district_id);

-- Sample Upazilas (Add more as needed)
INSERT INTO upazilas (district_id, name_en, name_bn, code) VALUES
((SELECT id FROM districts WHERE code = 'DHA-01'), 'Dhanmondi', 'ধানমন্ডি', 'DHA-DH'),
((SELECT id FROM districts WHERE code = 'DHA-01'), 'Gulshan', 'গুলশান', 'DHA-GU'),
((SELECT id FROM districts WHERE code = 'CTG-01'), 'Hathazari', 'হাটহাজারী', 'CTG-HA'),
((SELECT id FROM districts WHERE code = 'RAJ-01'), 'Paba', 'পবা', 'RAJ-PA')
ON CONFLICT DO NOTHING;

-- ============================================================
-- 5. CROPS TABLE
-- ============================================================

CREATE TABLE IF NOT EXISTS crops (
    id SERIAL PRIMARY KEY,
    name_en VARCHAR(50) NOT NULL,
    name_bn VARCHAR(50) NOT NULL,
    code VARCHAR(20) UNIQUE,
    season VARCHAR(100),
    production_cost DECIMAL(10, 2),
    storage_tips TEXT,
    cultivation_tips TEXT,
    image_url VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert 6 Crops (Phase 1)
INSERT INTO crops (name_en, name_bn, code, season, production_cost) VALUES
('Rice', 'চাল', 'RICE', 'বোরো, আমন, আউশ', 50000.00),
('Lentil', 'ডাল', 'LENTIL', 'রবি', 35000.00),
('Potato', 'আলু', 'POTATO', 'রবি', 40000.00),
('Onion', 'পেঁয়াজ', 'ONION', 'রবি', 45000.00),
('Wheat', 'গম', 'WHEAT', 'রবি', 38000.00),
('Green Chili', 'কাঁচা মরিচ', 'GREEN_CHILI', 'খরিফ, রবি', 42000.00)
ON CONFLICT (code) DO NOTHING;

-- ============================================================
-- 6. PRICES TABLE (Government + Agent Prices)
-- ============================================================

CREATE TABLE IF NOT EXISTS prices (
    id SERIAL PRIMARY KEY,
    crop_id INTEGER REFERENCES crops(id),
    district_id INTEGER REFERENCES districts(id),
    upazila_id INTEGER REFERENCES upazilas(id),
    price_type VARCHAR(20) NOT NULL CHECK (price_type IN ('government', 'agent')),
    min_price DECIMAL(10, 2) NOT NULL,
    max_price DECIMAL(10, 2) NOT NULL,
    avg_price DECIMAL(10, 2) NOT NULL,
    unit VARCHAR(20) DEFAULT 'kg',
    currency VARCHAR(10) DEFAULT 'BDT',
    submitted_by INTEGER REFERENCES users(id),
    photo_url VARCHAR(255),
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected', 'flagged')),
    flagged_reason TEXT,
    verified_by INTEGER REFERENCES users(id),
    verified_at TIMESTAMP,
    price_date DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_prices_crop ON prices(crop_id);
CREATE INDEX idx_prices_district ON prices(district_id);
CREATE INDEX idx_prices_upazila ON prices(upazila_id);
CREATE INDEX idx_prices_type ON prices(price_type);
CREATE INDEX idx_prices_status ON prices(status);
CREATE INDEX idx_prices_date ON prices(price_date);

-- ============================================================
-- 7. PRICE_TRENDS TABLE (For ML Prediction)
-- ============================================================

CREATE TABLE IF NOT EXISTS price_trends (
    id SERIAL PRIMARY KEY,
    price_id INTEGER REFERENCES prices(id),
    trend_direction VARCHAR(10) CHECK (trend_direction IN ('up', 'down', 'stable')),
    trend_percentage DECIMAL(5, 2),
    compared_to_previous DECIMAL(10, 2),
    compared_to_gov DECIMAL(10, 2),
    compared_to_nearby DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_price_trends_price ON price_trends(price_id);

-- ============================================================
-- 8. ML_PREDICTIONS TABLE (7-Day Forecast)
-- ============================================================

CREATE TABLE IF NOT EXISTS ml_predictions (
    id SERIAL PRIMARY KEY,
    crop_id INTEGER REFERENCES crops(id),
    district_id INTEGER REFERENCES districts(id),
    upazila_id INTEGER REFERENCES upazilas(id),
    model_type VARCHAR(50) DEFAULT 'linear_regression',
    prediction_date DATE NOT NULL,
    predicted_price DECIMAL(10, 2) NOT NULL,
    confidence_score DECIMAL(5, 2),
    historical_data_points INTEGER,
    model_accuracy DECIMAL(5, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_ml_predictions_crop ON ml_predictions(crop_id);
CREATE INDEX idx_ml_predictions_district ON ml_predictions(district_id);
CREATE INDEX idx_ml_predictions_date ON ml_predictions(prediction_date);

-- ============================================================
-- 9. FARMER_STOCK TABLE (Crops for Sale)
-- ============================================================

CREATE TABLE IF NOT EXISTS farmer_stock (
    id SERIAL PRIMARY KEY,
    farmer_id INTEGER REFERENCES users(id),
    crop_id INTEGER REFERENCES crops(id),
    quantity DECIMAL(10, 2) NOT NULL,
    unit VARCHAR(20) DEFAULT 'kg',
    expected_price DECIMAL(10, 2),
    district_id INTEGER REFERENCES districts(id),
    upazila_id INTEGER REFERENCES upazilas(id),
    location_details TEXT,
    photo_url VARCHAR(255),
    description TEXT,
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'sold', 'inactive')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_farmer_stock_farmer ON farmer_stock(farmer_id);
CREATE INDEX idx_farmer_stock_crop ON farmer_stock(crop_id);
CREATE INDEX idx_farmer_stock_district ON farmer_stock(district_id);
CREATE INDEX idx_farmer_stock_status ON farmer_stock(status);

-- ============================================================
-- 10. BUYER_REQUESTS TABLE (Crop Demands)
-- ============================================================

CREATE TABLE IF NOT EXISTS buyer_requests (
    id SERIAL PRIMARY KEY,
    buyer_id INTEGER REFERENCES users(id),
    crop_id INTEGER REFERENCES crops(id),
    quantity DECIMAL(10, 2) NOT NULL,
    unit VARCHAR(20) DEFAULT 'kg',
    expected_price DECIMAL(10, 2),
    district_id INTEGER REFERENCES districts(id),
    upazila_id INTEGER REFERENCES upazilas(id),
    contact_phone VARCHAR(20),
    contact_email VARCHAR(64),
    description TEXT,
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'fulfilled', 'cancelled')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_buyer_requests_buyer ON buyer_requests(buyer_id);
CREATE INDEX idx_buyer_requests_crop ON buyer_requests(crop_id);
CREATE INDEX idx_buyer_requests_district ON buyer_requests(district_id);
CREATE INDEX idx_buyer_requests_status ON buyer_requests(status);

-- ============================================================
-- 11. MATCHES TABLE (Buyer-Farmer Matching)
-- ============================================================

CREATE TABLE IF NOT EXISTS matches (
    id SERIAL PRIMARY KEY,
    buyer_request_id INTEGER REFERENCES buyer_requests(id),
    farmer_stock_id INTEGER REFERENCES farmer_stock(id),
    match_score DECIMAL(5, 2),
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'contacted', 'completed', 'rejected')),
    contacted_at TIMESTAMP,
    completed_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_matches_buyer_request ON matches(buyer_request_id);
CREATE INDEX idx_matches_farmer_stock ON matches(farmer_stock_id);
CREATE INDEX idx_matches_status ON matches(status);

-- ============================================================
-- 12. AGENT_SUBMISSIONS TABLE (Agent Price Submissions)
-- ============================================================

CREATE TABLE IF NOT EXISTS agent_submissions (
    id SERIAL PRIMARY KEY,
    agent_id INTEGER REFERENCES users(id),
    price_id INTEGER REFERENCES prices(id),
    submission_date DATE NOT NULL DEFAULT CURRENT_DATE,
    market_photo_url VARCHAR(255),
    comment TEXT,
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected', 'flagged')),
    reviewed_by INTEGER REFERENCES users(id),
    reviewed_at TIMESTAMP,
    rejection_reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_agent_submissions_agent ON agent_submissions(agent_id);
CREATE INDEX idx_agent_submissions_price ON agent_submissions(price_id);
CREATE INDEX idx_agent_submissions_status ON agent_submissions(status);

-- ============================================================
-- 13. FLAGGED_PRICES TABLE (AI Verification)
-- ============================================================

CREATE TABLE IF NOT EXISTS flagged_prices (
    id SERIAL PRIMARY KEY,
    price_id INTEGER REFERENCES prices(id),
    flag_reason TEXT NOT NULL,
    flag_type VARCHAR(50) CHECK (flag_type IN ('too_high', 'too_low', 'sudden_change', 'different_from_nearby', 'different_from_gov')),
    z_score DECIMAL(10, 4),
    iqr_outlier BOOLEAN,
    reviewed_by INTEGER REFERENCES users(id),
    reviewed_at TIMESTAMP,
    resolution VARCHAR(20) CHECK (resolution IN ('approved', 'rejected', 'pending')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_flagged_prices_price ON flagged_prices(price_id);
CREATE INDEX idx_flagged_prices_resolution ON flagged_prices(resolution);

-- ============================================================
-- 14. ADMIN_LOGS TABLE (System Activity)
-- ============================================================

CREATE TABLE IF NOT EXISTS admin_logs (
    id SERIAL PRIMARY KEY,
    admin_id INTEGER REFERENCES users(id),
    action_type VARCHAR(50) NOT NULL,
    target_type VARCHAR(50),
    target_id INTEGER,
    description TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_admin_logs_admin ON admin_logs(admin_id);
CREATE INDEX idx_admin_logs_action ON admin_logs(action_type);
CREATE INDEX idx_admin_logs_created ON admin_logs(created_at);

-- ============================================================
-- 15. NOTIFICATIONS TABLE
-- ============================================================

CREATE TABLE IF NOT EXISTS notifications (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    title VARCHAR(200),
    message TEXT,
    notification_type VARCHAR(50),
    is_read BOOLEAN DEFAULT FALSE,
    link_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_notifications_user ON notifications(user_id);
CREATE INDEX idx_notifications_read ON notifications(is_read);

-- ============================================================
-- VIEWS (For Easy Queries)
-- ============================================================

-- View: Latest Prices by District
CREATE OR REPLACE VIEW v_latest_prices AS
SELECT 
    p.id,
    c.name_bn as crop_name_bn,
    c.name_en as crop_name_en,
    d.name_bn as district_name_bn,
    u.name_bn as upazila_name_bn,
    p.price_type,
    p.min_price,
    p.max_price,
    p.avg_price,
    p.status,
    p.price_date,
    p.created_at
FROM prices p
JOIN crops c ON p.crop_id = c.id
JOIN districts d ON p.district_id = d.id
LEFT JOIN upazilas u ON p.upazila_id = u.id
WHERE p.status = 'approved'
ORDER BY p.price_date DESC, p.created_at DESC;

-- View: Active Matches
CREATE OR REPLACE VIEW v_active_matches AS
SELECT 
    m.id,
    br.buyer_id,
    fs.farmer_id,
    c.name_bn as crop_name_bn,
    m.match_score,
    m.status,
    m.created_at
FROM matches m
JOIN buyer_requests br ON m.buyer_request_id = br.id
JOIN farmer_stock fs ON m.farmer_stock_id = fs.id
JOIN crops c ON br.crop_id = c.id
WHERE m.status IN ('pending', 'contacted');

-- ============================================================
-- FUNCTIONS (For Auto-updates)
-- ============================================================

-- Function: Update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Triggers: Auto-update updated_at
DROP TRIGGER IF EXISTS update_users_updated_at ON users;
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_prices_updated_at ON prices;
CREATE TRIGGER update_prices_updated_at BEFORE UPDATE ON prices
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_farmer_stock_updated_at ON farmer_stock;
CREATE TRIGGER update_farmer_stock_updated_at BEFORE UPDATE ON farmer_stock
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_buyer_requests_updated_at ON buyer_requests;
CREATE TRIGGER update_buyer_requests_updated_at BEFORE UPDATE ON buyer_requests
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ============================================================
-- END OF SCHEMA
-- ============================================================

-- Verification Queries (Run after creating tables)
-- SELECT table_name FROM information_schema.tables WHERE table_schema = 'public' ORDER BY table_name;
-- SELECT COUNT(*) FROM divisions;
-- SELECT COUNT(*) FROM districts;
-- SELECT COUNT(*) FROM crops;

-- ============================================================
-- REQUIRED QUERIES (Copy-Paste Ready Examples)
-- ============================================================

-- 1) Get latest approved prices (uses the view)
-- SELECT * FROM v_latest_prices LIMIT 200;

-- 2) Price dashboard (latest approved prices per crop + district)
-- SELECT
--   c.code AS crop_code,
--   c.name_bn AS crop_name_bn,
--   d.code AS district_code,
--   d.name_bn AS district_name_bn,
--   p.price_type,
--   p.min_price,
--   p.max_price,
--   p.avg_price,
--   p.unit,
--   p.currency,
--   p.price_date
-- FROM prices p
-- JOIN crops c ON c.id = p.crop_id
-- JOIN districts d ON d.id = p.district_id
-- WHERE p.status = 'approved'
--   AND p.price_date = (SELECT MAX(p2.price_date) FROM prices p2 WHERE p2.crop_id = p.crop_id AND p2.district_id = p.district_id AND p2.price_type = p.price_type AND p2.status = 'approved')
-- ORDER BY p.price_date DESC, c.code, d.code;

-- 3) Insert an agent price submission (pending)
-- INSERT INTO prices (crop_id, district_id, upazila_id, price_type, min_price, max_price, avg_price, submitted_by, photo_url, status, price_date)
-- VALUES (
--   (SELECT id FROM crops WHERE code = 'RICE'),
--   (SELECT id FROM districts WHERE code = 'DHA-01'),
--   (SELECT id FROM upazilas WHERE code = 'DHA-DH'),
--   'agent',
--   55.00,
--   65.00,
--   60.00,
--   NULL,
--   NULL,
--   'pending',
--   CURRENT_DATE
-- );

-- 4) Admin approves a price
-- UPDATE prices
-- SET status = 'approved', verified_by = NULL, verified_at = CURRENT_TIMESTAMP
-- WHERE id = 1;

-- 5) Admin rejects a price (with reason)
-- UPDATE prices
-- SET status = 'rejected', flagged_reason = 'Invalid market photo / outlier', verified_by = NULL, verified_at = CURRENT_TIMESTAMP
-- WHERE id = 1;

-- 6) Marketplace: list active farmer stock
-- SELECT fs.id, u.username AS farmer_username, c.name_bn AS crop_name_bn, fs.quantity, fs.expected_price, d.name_bn AS district_name_bn
-- FROM farmer_stock fs
-- JOIN users u ON u.id = fs.farmer_id
-- JOIN crops c ON c.id = fs.crop_id
-- JOIN districts d ON d.id = fs.district_id
-- WHERE fs.status = 'active'
-- ORDER BY fs.created_at DESC;

-- 7) Marketplace: list active buyer requests
-- SELECT br.id, u.username AS buyer_username, c.name_bn AS crop_name_bn, br.quantity, br.expected_price, d.name_bn AS district_name_bn
-- FROM buyer_requests br
-- JOIN users u ON u.id = br.buyer_id
-- JOIN crops c ON c.id = br.crop_id
-- JOIN districts d ON d.id = br.district_id
-- WHERE br.status = 'active'
-- ORDER BY br.created_at DESC;

COMMIT;

