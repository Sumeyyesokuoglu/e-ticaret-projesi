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
-- 'admin' is hashed to: $2a$10$KJUvqK6zK3J8SmAEXPRp3.Hds/6SCJIkBrv3AGVeCrKaALPWnSgLG (password is "admin")
-- '123456' is hashed to: $2a$10$wE6C1o/uM7T8P7/1fX9Y/O8YmC1Fj77W2B.r2G73gW3C/wB5E2L1G (password is "123456")

INSERT INTO users (full_name, email, password, phone, address, role) VALUES
('Sistem Yöneticisi', 'admin@ecommerce.com', '$2a$10$y68u84pgzDx1Ma7ug1wCZuqh8wAOHCEqBjyzq/nS5//X4F.f9J.qS', '5551112233', 'Merkez Ofis, İstanbul', 'admin'),
('Ahmet Yılmaz', 'customer@ecommerce.com', '$2a$10$wE6C1o/uM7T8P7/1fX9Y/O8YmC1Fj77W2B.r2G73gW3C/wB5E2L1G', '5552223344', 'Kadıköy, İstanbul', 'customer');

INSERT INTO categories (name, description, is_active) VALUES
('Telefon', 'Akıllı telefonlar, tuşlu telefonlar ve aksesuarları', true),
('Bilgisayar', 'Dizüstü, masaüstü bilgisayarlar ve donanım parçaları', true),
('Aksesuar', 'Kulaklıklar, kılıflar, şarj aletleri ve giyilebilir teknoloji', true),
('Kitap', 'Romanlar, ders kitapları, bilimsel yayınlar ve çizgi romanlar', true),
('Giyim', 'Erkek, kadın ve çocuk giyim ürünleri, ayakkabılar', true);

INSERT INTO products (category_id, name, description, price, stock, image_url, is_active) VALUES
(1, 'iPhone 15 Pro Max', '256 GB, Titanyum Kasa, Muhteşem Kamera Performansı.', 65000.00, 10, 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=500', TRUE),
(1, 'Samsung Galaxy S24 Ultra', '512 GB, Yapay Zeka Özellikleri, S-Pen Destekli Ekran.', 58000.00, 15, 'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?w=500', TRUE),
(1, 'Xiaomi 14 Pro', '12 GB RAM, 256 GB, Leica Kameralı Üst Düzey Android.', 45000.00, 20, 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=500', TRUE),
(1, 'Google Pixel 8 Pro', 'Tensor G3 Çip, Mükemmel Yapay Zeka Kamerası.', 48000.00, 12, 'https://images.unsplash.com/photo-1598327105854-c9c05bd951da?w=500', TRUE),

(2, 'MacBook Pro M3', '16 GB RAM, 512 GB SSD, 14 inç Uzay Grisi Tasarım.', 72000.00, 5, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500', TRUE),
(2, 'Asus ROG Strix G16', 'Intel i7 13. Nesil, RTX 4060, 16 GB RAM Oyuncu Bilgisayarı.', 42000.00, 8, 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=500', TRUE),
(2, 'Dell XPS 15', 'OLED Ekran, i9 İşlemci, Profesyoneller İçin İnce Tasarım.', 65000.00, 7, 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=500', TRUE),
(2, 'iPad Pro 12.9 inç', 'M2 Çip, Mini-LED Ekran, Apple Pencil Destekli Tablet.', 38000.00, 15, 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=500', TRUE),

(3, 'AirPods Pro 2. Nesil', 'Gelişmiş Gürültü Engelleme, Adaptif Ses ve Uzamsal Ses Deneyimi.', 7500.00, 30, 'https://images.unsplash.com/photo-1588449668365-d15e397f6787?w=500', TRUE),
(3, 'Samsung Galaxy Watch 6', 'Akıllı Saat, Sağlık ve Uyku Takibi, Bluetooth Destekli.', 6000.00, 0, 'https://images.unsplash.com/photo-1508685096489-7aacd43bd3b1?w=500', TRUE),
(3, 'Sony WH-1000XM5', 'Endüstri Lideri Gürültü Engellemeli Kablosuz Kulak Üstü Kulaklık.', 12500.00, 25, 'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?w=500', TRUE),
(3, 'Apple Watch Series 9', 'Kan Oksijen Ölçümü, Çift Dokunuş ve Her Zaman Açık Retina Ekran.', 14000.00, 18, 'https://images.unsplash.com/photo-1434493789847-2f02dc6ca35d?w=500', TRUE),

(4, 'Nutuk - Mustafa Kemal Atatürk', 'Türkiye Cumhuriyeti''nin kuruluş hikayesi, özel basım.', 250.00, 100, 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500', TRUE),
(4, '1984 - George Orwell', 'Dystopian roman, modern edebiyatın en önemli eserlerinden biri.', 120.00, 120, 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500', TRUE),
(4, 'Suç ve Ceza - Dostoyevski', 'Rus edebiyatının başyapıtı, insan psikolojisinin derin analizi.', 150.00, 80, 'https://images.unsplash.com/photo-1589829085413-56de8ae18c73?w=500', TRUE),
(4, 'Sefiller - Victor Hugo', 'Fransız devrimi sonrasını anlatan, unutulmaz bir klasik eser.', 180.00, 50, 'https://images.unsplash.com/photo-1532012197267-da84d127e765?w=500', TRUE),

(5, 'Klasik Deri Ceket', 'Hakiki Deri, Siyah Renk, Şık ve Modern Tasarım.', 3500.00, 20, 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=500', TRUE),
(5, 'Spor Koşu Ayakkabısı', 'Hafif, Nefes Alabilir File Kumaş, Günlük Kullanıma Uygun.', 1800.00, 45, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500', TRUE),
(5, 'Mavi Kot Pantolon', 'Skinny Fit, Esnek Kumaş, Günlük Kullanıma Uygun Rahat Kot.', 850.00, 60, 'https://images.unsplash.com/photo-1542272604-780c8d52f5d3?w=500', TRUE),
(5, 'Kışlık Yün Kazak', 'El Örgüsü, Sıcak Tutan %100 Yün, Şık Boğazlı Kışlık Kazak.', 1200.00, 35, 'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?w=500', TRUE);

-- SEQUENCE FIXES: Ensure auto-increment sequences are set to the current max ID after data insertion
SELECT setval('users_id_seq', (SELECT COALESCE(MAX(id), 1) FROM users));
SELECT setval('categories_id_seq', (SELECT COALESCE(MAX(id), 1) FROM categories));
SELECT setval('products_id_seq', (SELECT COALESCE(MAX(id), 1) FROM products));
SELECT setval('orders_id_seq', (SELECT COALESCE(MAX(id), 1) FROM orders));
