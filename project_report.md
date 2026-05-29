# Proje Raporu: Java MVC ve JSTL ile Temel E-Ticaret Portalı

## 1. Projenin Amacı
Bu projenin amacı, Java Servlet ve JSP teknolojilerini kullanarak MVC (Model-View-Controller) mimarisine uygun, dinamik ve güvenli bir temel e-ticaret portalı geliştirmektir. Proje kapsamında müşteriler ürünleri inceleyip sepete ekleyebilir ve sipariş oluşturabilir; yöneticiler ise yönetim paneli üzerinden ürünleri, kategorileri, siparişleri ve kullanıcı listelerini yönetebilir.

---

## 2. Kullanılan Teknolojiler
Projede aşağıdaki teknolojiler ve kütüphaneler kullanılmıştır:
- **Java (JDK 17+)**: Uygulama mantığının geliştirilmesinde.
- **Java Servlet (v4.0.1)**: Controller katmanı olarak HTTP isteklerini işlemek ve yönlendirmek için.
- **JSP (JavaServer Pages v2.3.3)**: Arayüz şablonlarını oluşturmak için.
- **JSTL (JSP Standard Tag Library v1.2)**: Sayfalarda dinamik döngüler (`<c:forEach>`), koşul kontrolleri (`<c:if>`, `<c:choose>`) ve veri biçimlendirme (`<fmt:formatNumber>`, `<fmt:formatDate>`) işlemleri için.
- **JDBC (Java Database Connectivity)**: Java uygulamasından PostgreSQL veritabanına erişim sağlamak için.
- **PostgreSQL 18**: Verilerin ilişkisel bir veritabanında güvenli bir şekilde saklanması için.
- **jBCrypt (v0.4)**: Kullanıcı şifrelerinin hash'lenerek (BCrypt algoritmasıyla) güvenli bir şekilde veritabanında saklanması için (Ek Özellik).
- **HTML5 & CSS3 (Custom Vanilla CSS)**: Modern, şık ve responsive (uyumlu) bir kullanıcı arayüzü tasarımı için.
- **FontAwesome (v6.4.0)**: Sayfa içi modern ikonlar için.
- **Jetty Maven Plugin (v9.4.53)**: Uygulamanın hızlıca test edilmesi ve çalıştırılması için gömülü sunucu çözümü olarak.

---

## 3. Veritabanı Tasarımı
Sistemde veri bütünlüğünü ve ilişkileri korumak amacıyla PostgreSQL üzerinde 5 ana tablo tasarlanmıştır.

### Tablo İlişkileri (ERD Yapısı)
1. **`users` (Kullanıcılar)**: Müşteri ve yöneticilerin bilgilerini tutar.
   - `id` (SERIAL PRIMARY KEY)
   - `full_name` (VARCHAR)
   - `email` (VARCHAR, UNIQUE) - Giriş için kullanılır.
   - `password` (VARCHAR) - BCrypt ile hash'lenmiştir.
   - `phone` (VARCHAR)
   - `address` (TEXT)
   - `role` (VARCHAR) - 'customer' veya 'admin' rolünü tanımlar.
   - `created_at` (TIMESTAMP)

2. **`categories` (Kategoriler)**: Ürünlerin gruplandırılmasını sağlar.
   - `id` (SERIAL PRIMARY KEY)
   - `name` (VARCHAR)
   - `description` (TEXT)
   - `is_active` (BOOLEAN) - Aktif/pasif durumu.

3. **`products` (Ürünler)**: Satışta olan ürünleri listeler.
   - `id` (SERIAL PRIMARY KEY)
   - `category_id` (INTEGER, FOREIGN KEY -> categories.id)
   - `name` (VARCHAR)
   - `description` (TEXT)
   - `price` (DECIMAL)
   - `stock` (INTEGER)
   - `image_url` (VARCHAR)
   - `is_active` (BOOLEAN)
   - `created_at` (TIMESTAMP)

4. **`orders` (Siparişler)**: Müşterilerin verdiği ana sipariş başlık bilgilerini tutar.
   - `id` (SERIAL PRIMARY KEY)
   - `user_id` (INTEGER, FOREIGN KEY -> users.id)
   - `order_date` (TIMESTAMP)
   - `total_amount` (DECIMAL)
   - `status` (VARCHAR) - 'Beklemede', 'Hazırlanıyor', 'Kargoya Verildi', 'Tamamlandı', 'İptal Edildi'.

5. **`order_items` (Sipariş Detayları)**: Her sipariş içindeki ürünleri ve miktarlarını tutar.
   - `id` (SERIAL PRIMARY KEY)
   - `order_id` (INTEGER, FOREIGN KEY -> orders.id ON DELETE CASCADE)
   - `product_id` (INTEGER, FOREIGN KEY -> products.id)
   - `quantity` (INTEGER)
   - `unit_price` (DECIMAL)
   - `subtotal` (DECIMAL)

---

## 4. MVC Mimarisi Açıklaması
Projede katmanlı ve düzenli kod yazımını sağlamak için **MVC (Model-View-Controller)** mimari yapısı uygulanmıştır.

- **Model (Modeller)**: Uygulamada kullanılan verileri ve iş nesnelerini temsil eder. `User`, `Product`, `Category`, `Order`, `OrderItem`, `CartItem` ve `Cart` sınıfları bu katmandadır.
- **View (Görünüm)**: Kullanıcıya sunulan arayüzdür. `webapp` klasörü altındaki JSP dosyaları bu katmanı temsil eder. JSTL etiketleri sayesinde JSP içinde saf Java kodları (`scriptlet`) yazılmasından kaçınılmış, kod okunabilirliği artırılmıştır.
- **Controller (Denetleyici - Servletler)**: İstekleri alan, iş mantığını DAO'lar üzerinden yürüten ve uygun View'e yönlendiren katmandır. `HomeServlet`, `ProductServlet`, `CartServlet`, `OrderServlet`, `LoginServlet`, `RegisterServlet` ve admin servletleri bu katmandadır.
- **DAO (Data Access Object - Veri Erişim Katmanı)**: Veritabanı ile doğrudan SQL bağlantısı kuran ve CRUD (Ekleme, Okuma, Güncelleme, Silme) işlemlerini yürüten sınıflardır. Modeller ile veritabanı arasında köprü görevi görür.

---

## 5. Karşılaşılan Problemler ve Çözümler
1. **Türkçe Karakter Problemi**: Tarayıcıdan gönderilen form verilerinde (örneğin kayıt olurken girilen Türkçe isimler) karakter bozulmaları yaşanıyordu.
   - *Çözüm*: Tüm HTTP istek ve yanıtlarını süzgeçten geçiren `CharacterEncodingFilter` yazılarak filtre `web.xml` üzerinde `/*` örüntüsüyle etkinleştirildi. Karakter seti `UTF-8` olarak ayarlandı.
2. **Kategori Silmede Veri Bütünlüğü**: Bir kategori silindiğinde, o kategoriye bağlı ürünlerin veritabanında boşlukta kalması veya hata vermesi riski vardı.
   - *Çözüm*: `CategoryDAO` sınıfında kategori silinmeden önce bağlı ürün kontrolü eklendi. Eğer kategoriye bağlı en az bir ürün varsa, kategori veritabanından tamamen silinmek yerine `is_active = false` yapılarak pasifleştirildi.
3. **Stok Güvenliği ve Eşzamanlı Siparişler**: Sipariş verildiği anda ürün stoklarının güncellenmesi ve yetersiz stok durumunda işlemin durdurulması gerekiyordu.
   - *Çözüm*: `OrderDAO.createOrder` metodu veritabanı işlemlerini tek bir **Transaction** (İşlem) bloğu içerisine aldı (`setAutoCommit(false)`). Sipariş kaydedilirken stok miktarları kontrol edildi ve azaltıldı. Herhangi bir üründe stok yetersizliği oluşursa işlem tümüyle geri alındı (`rollback()`).

---

## 6. Sonuç
Geliştirilen Temel E-Ticaret Portalı ödevi, belirlenen tüm isterleri eksiksiz bir şekilde yerine getirmektedir. JSTL kullanımı zorunluluğuna uyulmuş, Session yönetimi başarıyla kurgulanmış ve veritabanı entegrasyonu JDBC standartları çerçevesinde gerçekleştirilmiştir. Projede ekstra olarak şifrelerin BCrypt ile hash'lenmesi ve modern görünümlü karanlık mod temalı Vanilla CSS arayüzü sunulmuştur.
