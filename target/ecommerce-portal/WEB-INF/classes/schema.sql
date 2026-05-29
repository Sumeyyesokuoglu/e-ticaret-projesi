-- Drop tables if they exist to allow clean re-runs
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- Users Table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    role VARCHAR(20) DEFAULT 'customer', -- 'customer', 'admin'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Categories Table
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

-- Products Table
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock INTEGER NOT NULL DEFAULT 0,
    image_url VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Orders Table
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) DEFAULT 'Beklemede' -- 'Beklemede', 'Hazırlanıyor', 'Kargoya Verildi', 'Tamamlandı', 'İptal Edildi'
);

-- Order Items Table
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(id) ON DELETE SET NULL,
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL
);

-- Seed Data
-- Passwords hashed using BCrypt.
-- 'admin' is hashed to: $2a$10$tZ2i84F.vN79fE.O5Vsh6eKvxPzQzOspM.m9r2yRsh37T6D.r6E.C (password is "admin")
-- '123456' is hashed to: $2a$10$wE6C1o/uM7T8P7/1fX9Y/O8YmC1Fj77W2B.r2G73gW3C/wB5E2L1G (password is "123456")

INSERT INTO users (full_name, email, password, phone, address, role) VALUES
('Sistem Yöneticisi', 'admin@ecommerce.com', '$2a$10$tZ2i84F.vN79fE.O5Vsh6eKvxPzQzOspM.m9r2yRsh37T6D.r6E.C', '5551112233', 'Merkez Ofis, İstanbul', 'admin'),
('Ahmet Yılmaz', 'customer@ecommerce.com', '$2a$10$wE6C1o/uM7T8P7/1fX9Y/O8YmC1Fj77W2B.r2G73gW3C/wB5E2L1G', '5552223344', 'Kadıköy, İstanbul', 'customer');

INSERT INTO categories (name, description, is_active) VALUES
('Telefon', 'Akıllı telefonlar, tuşlu telefonlar ve aksesuarları', true),
('Bilgisayar', 'Dizüstü, masaüstü bilgisayarlar ve donanım parçaları', true),
('Aksesuar', 'Kulaklıklar, kılıflar, şarj aletleri ve giyilebilir teknoloji', true),
('Kitap', 'Romanlar, ders kitapları, bilimsel yayınlar ve çizgi romanlar', true),
('Giyim', 'Erkek, kadın ve çocuk giyim ürünleri, ayakkabılar', true);

INSERT INTO products (category_id, name, description, price, stock, image_url, is_active) VALUES
(1, 'iPhone 15 Pro Max', '256 GB, Titanyum Kasa, Muhteşem Kamera Performansı.', 65000.00, 10, 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=500', true),
(1, 'Samsung Galaxy S24 Ultra', '512 GB, Yapay Zeka Özellikleri, S-Pen Destekli Ekran.', 58000.00, 15, 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=500', true),
(2, 'MacBook Pro M3', '16 GB RAM, 512 GB SSD, 14 inç Uzay Grisi Tasarım.', 72000.00, 5, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500', true),
(2, 'Asus ROG Strix G16', 'Intel i7 13. Nesil, RTX 4060, 16 GB RAM Oyuncu Bilgisayarı.', 42000.00, 8, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=500', true),
(3, 'AirPods Pro 2. Nesil', 'Gelişmiş Gürültü Engelleme, Adaptif Ses ve Uzamsal Ses Deneyimi.', 7500.00, 30, 'https://images.unsplash.com/photo-1588449668365-d15e397f6787?w=500', true),
(3, 'Samsung Galaxy Watch 6', 'Akıllı Saat, Sağlık ve Uyku Takibi, Bluetooth Destekli.', 6000.00, 0, 'https://images.unsplash.com/photo-1508685096489-7aacd43bd3b1?w=500', true), -- Stock 0 for test
(4, 'Nutuk - Mustafa Kemal Atatürk', 'Türkiye Cumhuriyeti''nin kuruluş hikayesi, özel basım.', 250.00, 100, 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500', true),
(4, '1984 - George Orwell', 'Dystopian roman, modern edebiyatın en önemli eserlerinden biri.', 120.00, 120, 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500', true),
(5, 'Klasik Deri Ceket', 'Hakiki Deri, Siyah Renk, Şık ve Modern Tasarım.', 3500.00, 20, 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=500', true),
(5, 'Siyah Deri 3 Santim Topuklu Babet', 'Şık, Zarif ve Rahat Tasarım. Özel günler ve günlük kullanım için ideal.', 2200.00, 30, 'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=500', true);
