# 🚗 Araç Ekspertiz Randevu

Flutter ile geliştirilmiş, Supabase altyapılı araç ekspertiz randevu yönetim uygulaması.

---

## 📸 Ekran Görüntüleri

<p align="center">
  <img src="screenshots/Ekran görüntüsü 2026-05-22 211334.png" width="250"/>
  &nbsp;&nbsp;
  <img src="screenshots/Ekran görüntüsü 2026-05-22 212056.png" width="250"/>
  &nbsp;&nbsp;
  <img src="screenshots/image.png" width="250"/>
</p>

---

## 📋 Proje Hakkında

Bu uygulama iki farklı kullanıcı rolüne sahip bir araç ekspertiz randevu yönetim sistemidir:

- **Müşteri** — Araç ekler, ekspertiz randevusu oluşturur ve randevularını takip eder
- **Admin / Eksper** — Tüm randevuları görüntüler, onaylar, reddeder veya tamamlar; müşterileri ve araçları yönetir

---

## 🛠️ Kullanılan Teknolojiler

| Teknoloji | Açıklama |
|-----------|----------|
| **Flutter** | Mobil & web uygulama geliştirme |
| **Supabase** | Kimlik doğrulama ve veritabanı |
| **Dart** | Programlama dili |

---

## 📦 Kullanılan Paketler

| Paket | Versiyon | Açıklama |
|-------|----------|----------|
| `supabase_flutter` | ^2.9.1 | Supabase kimlik doğrulama ve veritabanı |
| `provider` | ^6.1.1 | Durum yönetimi |
| `shared_preferences` | ^2.2.2 | Yerel veri saklama |
| `intl` | ^0.19.0 | Tarih/saat biçimlendirme |
| `uuid` | ^4.2.1 | Benzersiz ID üretimi |

---

## 📁 Proje Yapısı

```
lib/
├── main.dart                                  # Uygulama giriş noktası, Supabase init
├── constants/
│   ├── app_colors.dart                        # Renk sabitleri
│   └── app_theme.dart                         # Tema tanımları
├── models/
│   ├── user_profile.dart                      # Kullanıcı veri modeli
│   ├── vehicle.dart                           # Araç veri modeli
│   ├── appointment.dart                       # Randevu veri modeli
│   ├── service_package.dart                   # Hizmet paketi modeli
│   ├── branch.dart                            # Şube modeli
│   └── activity_log.dart                      # Log modeli
├── services/
│   ├── auth_service.dart                      # Supabase Auth işlemleri
│   ├── vehicle_service.dart                   # Araç CRUD işlemleri
│   ├── appointment_service.dart               # Randevu CRUD işlemleri
│   └── log_service.dart                       # Log işlemleri
├── data/
│   └── mock_data.dart                         # Geçici test verileri
└── screens/
    ├── splash_screen.dart                     # Açılış ekranı
    ├── login_screen.dart                      # Giriş ekranı
    ├── register_screen.dart                   # Kayıt ekranı
    ├── customer/
    │   ├── customer_home.dart                 # Müşteri ana paneli
    │   ├── vehicle_list_screen.dart           # Araç listesi
    │   ├── vehicle_add_screen.dart            # Araç ekleme
    │   ├── appointment_list_screen.dart       # Randevu listesi
    │   ├── appointment_create_screen.dart     # Randevu oluşturma
    │   ├── appointment_detail_screen.dart     # Randevu detayı
    │   └── profile_screen.dart               # Profil ekranı
    └── admin/
        ├── admin_home.dart                    # Admin ana paneli
        ├── appointment_management_screen.dart # Randevu yönetimi
        ├── customer_management_screen.dart    # Müşteri yönetimi
        ├── vehicle_management_screen.dart     # Araç yönetimi
        └── report_screen.dart                 # Raporlar
```

---

## 🗄️ Supabase Tabloları

| Tablo | Açıklama |
|-------|----------|
| `profiles` | Kullanıcı bilgileri (ad, e-posta, telefon, rol) |
| `vehicles` | Araç bilgileri (marka, model, yıl, plaka, yakıt, vites, km) |
| `appointments` | Randevu kayıtları (araç, şube, paket, tarih, durum) |

---

## 👤 Kullanıcı Rolleri

| Rol | Açıklama |
|-----|----------|
| `customer` | Müşteri — araç ekler, randevu oluşturur ve takip eder |
| `admin` | Admin / Eksper — tüm sistemi yönetir, randevuları onaylar |

---

## 📅 Randevu Durumları

| Durum | Açıklama |
|-------|----------|
| `pending` | Onay Bekliyor |
| `approved` | Onaylandı |
| `rejected` | Reddedildi |
| `cancelled` | İptal Edildi |
| `completed` | Tamamlandı |

---

## 🔑 Test Hesapları

> Aşağıdaki bilgiler test amaçlıdır.

### Müşteri

| Alan | Bilgi |
|------|-------|
| E-posta |mehmet@mail.com |
| Şifre |123456 |

### Admin / Eksper

| Alan | Bilgi |
|------|-------|
| E-posta |demir@test.com |
| Şifre | 123456|

---

## ✨ Özellikler

### Müşteri Paneli
- Araç ekleme (marka, model, yıl, plaka, yakıt tipi, vites, km)
- Şube, hizmet paketi, tarih ve saat seçerek randevu oluşturma
- Randevu listesi ve durum takibi
- Bekleyen randevuları iptal etme
- Profil bilgilerini görüntüleme

### Admin Paneli
- Tüm randevuları listeleme ve duruma göre filtreleme
- Randevu durumunu güncelleme (Onayla / Reddet / Tamamla)
- Tüm müşterileri listeleme
- Tüm araçları listeleme
- Genel istatistik raporu (toplam müşteri, araç, randevu sayıları)

---

## 🚀 Kurulum

Repoyu klonlayın:

```bash
git clone <repo-url>
cd arac_ekspertiz_randevu
```

Bağımlılıkları yükleyin:

```bash
flutter pub get
```

Uygulamayı çalıştırın:

```bash
flutter run
```

> **Not:** Supabase yapılandırması `lib/main.dart` içinde tanımlıdır.

---

## 👨‍💻 Geliştirici

**İbrahim Demir**
