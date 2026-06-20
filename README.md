# MatMatch - Dövüş Sanatları Eşleşme Platformu 🥋🥊

[![Flutter](https://img.shields.io/badge/Flutter-v3.10.4-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-v3.0.0-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Gemini API](https://img.shields.io/badge/Powered%20by-Gemini%201.5%20Flash-4A90E2?logo=google&logoColor=white)](https://ai.google.dev/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

**MatMatch**, dövüş sporları (BJJ, Muay Thai, Boks, MMA, Güreş, Judo, Kickboks, Karate) ile ilgilenen sporcuların kendi sıkletlerine, seviyelerine ve konumlarına en uygun antrenman ve sparring (müsabaka simülasyonu) partnerlerini bulmalarını sağlayan yenilikçi, yapay zekâ destekli bir mobil uygulamadır.

Bu proje, **İstanbul Topkapı Üniversitesi Plato Meslek Yüksekokulu** bünyesinde **PP214 - Programlamada Yeni Eğilimler & BTE208 - Bilgisayar Teknolojilerinde Güncel Trendler** dersi kapsamında geliştirilmiştir.

---

## 📌 İçindekiler
- [1. Proje Konsepti ve Özeti](#1-proje-konsepti-ve-özeti)
  - [1.1. Hangi Problemi Çözüyor?](#11-hangi-problemi-çözüyor)
  - [1.2. Hedef Kullanıcı Kitlesi & Personalar](#12-hedef-kullanıcı-kitlesi--personalar)
  - [1.3. Kullanıcı Yolculuğu (User Journey)](#13-kullanıcı-yolculuğu-user-journey)
  - [1.4. Kullanıcı Akış Şeması (User Flow)](#14-kullanıcı-akış-şeması-user-flow)
  - [1.5. Minimum Viable Product (MVP) Özellikleri](#15-minimum-viable-product-mvp-özellikleri)
- [2. Kullanılan Yapay Zekâ (AI) Araçları](#2-kullanılan-yapay-zekâ-ai-araçları)
- [3. Prompt Kütüphanesi ve Mühendisliği (Prompt Library)](#3-prompt-kütüphanesi-ve-mühendisliği-prompt-library)
  - [3.1. UI / Görsel Üretim Promptları](#31-ui--görsel-üretim-promptları)
  - [3.2. Kod Üretim Promptları](#32-kod-üretim-promptları)
  - [3.3. Veri Üretim Promptları](#33-veri-üretim-promptları)
  - [3.4. İçerik ve Sistem Promptları](#34-i̇çerik-ve-sistem-promptları)
  - [3.5. Prompt İyileştirme Süreci (Prompt Refinement)](#35-prompt-i̇yileştirme-süreci-prompt-refinement)
- [4. AI Entegrasyonu ve İş Akışı (Workflow)](#4-ai-entegrasyonu-ve-i̇ş-akışı-workflow)
- [5. Görsel Tasarım ve Arayüz Kararları](#5-görsel-tasarım-ve-arayüz-kararları)
- [6. Proje Yapısı ve Teknik Detaylar](#6-proje-yapısı-ve-teknik-detaylar)
  - [6.1. Klasör Yapısı](#61-klasör-yapısı)
  - [6.2. Kullanılan Paketler & Bağımlılıklar](#62-kullanılan-paketler--bağımlılıklar)
- [7. Kurulum ve Çalıştırma (Setup & Run)](#7-kurulum-ve-çalıştırma-setup--run)
- [8. Gelecek Vizyonu (Future Vision)](#8-gelecek-vizyonu-future-vision)
- [9. Akademik Etik ve Güvenlik İlkeleri](#9-akademik-etik-ve-güvenlik-i̇lkeleri)
- [10. Proje Ekibi (Project Team)](#10-proje-ekibi-project-team)

---

## 1. Proje Konsepti ve Özeti

### 1.1. Hangi Problemi Çözüyor?
Dövüş sanatlarında (Martial Arts) gelişim sağlamanın en kritik yolu, farklı stil ve seviyelerdeki partnerlerle sparring (serbest dövüş antrenmanı) yapmaktır. Ancak sporcular genellikle şu engellerle karşılaşırlar:
- **Kısıtlı Partner Çevresi:** Sporcuların sadece kendi kulüplerindeki kısıtlı arkadaş çevresiyle antrenman yapabilmesi, teknik gelişimlerini sınırlandırır.
- **Sıklet ve Seviye Uyumsuzluğu:** Kendi kilosuna (sıkletine) ve tecrübe düzeyine uygun sparring partneri bulmakta zorlanırlar. Bu durum, yetersiz teknik gelişim veya sakatlanma riski doğurur.
- **Güvenlik ve Kulüpler Arası İletişimsizlik:** Farklı kulüplerden sporcuların bir araya gelirken hissettikleri güvenlik endişeleri ve kulüpler arası resmi bir platformun eksikliği.

**MatMatch**, sporcuları konum bazlı, seviyeleri ve sıkletleri doğrulanmış, diğer kullanıcılar tarafından puanlanmış güvenli bir ağda bir araya getirerek bu sorunları çözer.

### 1.2. Hedef Kullanıcı Kitlesi & Personalar
Uygulama, iki temel kullanıcı tipine göre optimize edilmiştir:
1. **Deneyimli Dövüşçü (Mert Demir, 28):** 5 yıldır Judo ve BJJ ile ilgileniyor. İleri seviyede. Kendi sıkletinde (78 kg) sparring yapacak, sakatlık riski oluşturmayacak ve teknik kalitesi yüksek partnerler arıyor.
2. **Yeni Başlayan (Selin Yıldız, 22):** Muay Thai branşına yeni başlamış. Kondisyonunu artırmak ve hafif teknik antrenman yapmak istiyor. Güven puanı yüksek ve kibar partnerler bulmayı hedefliyor.

### 1.3. Kullanıcı Yolculuğu (User Journey)
1. **Kayıt ve Profil Oluşturma:** Kullanıcı uygulamaya kaydolur; kilosunu, deneyim süresini, seviyesini (başlangıç/orta/ileri) ve uzmanlaştığı dövüş branşlarını belirterek detaylı bir kullanıcı kartı oluşturur.
2. **Haritada Keşfet:** İstanbul içi konum bazlı harita entegrasyonu (Explore Page) sayesinde yakındaki aktif dövüşçüleri ve açık seansları (Open Mat) filtreler.
3. **Eşleşme & Sparring Teklifi:** Kendi seviyesine uygun bir dövüşçünün profiline veya bir antrenman seansına katılım isteği gönderir.
4. **Onay ve Buluşma:** Karşı taraf teklifi onayladığında eşleşme gerçekleşir ve bildirim gönderilir. Antrenman belirlenen koordinatta gerçekleştirilir.
5. **Güven Değerlendirmesi:** Antrenman sonrasında sporcular birbirine güven puanı (Trust Score) verir.

### 1.4. Kullanıcı Akış Şeması (User Flow)

```mermaid
graph TD
    A["Kayıt Ol / Giriş Yap"] --> B{"Profil Bilgileri Eksik mi?"}
    B -- "Evet" --> C["Profil Bilgilerini Tamamla (Kilo, Branş, Seviye)"]
    B -- "Hayır" --> D["Ana Kabuk (Dashboard / Home)"]
    C --> D
    D --> E["1. Keşfet Sayfası (Harita & Sporcular)"]
    D --> F["2. Sensei AI Chat Modülü"]
    D --> G["3. Teklifler (Proposals) Sekmesi"]
    D --> H["4. Profil ve Antrenman Geçmişi"]
    
    E --> I["Filtreleme Yap (Branş / Kilo)"]
    I --> J["Detaylı Seans / Sporcu Profilini İncele"]
    J --> K["Sparring / Antrenman Teklifi Gönder"]
    K --> L{"Alıcı Onayladı mı?"}
    L -- "Evet" --> M["Eşleşme Sağlandı (Bildirim & Antrenman)"]
    L -- "Hayır" --> D
```

### 1.5. Minimum Viable Product (MVP) Özellikleri
- **Kullanıcı Kartı (Fighter Card):** Sporcunun branşları, kilo bilgisi, tecrübesi ve güven skorunu gösteren şık kart yapısı.
- **Konum Tabanlı Harita (Explore Map):** `flutter_map` ve Mapbox entegrasyonu ile İstanbul içi konum bazlı sporcu ve antrenman seansı listeleme.
- **Sparring Teklif Yönetimi:** Gönderilen ve alınan sparring tekliflerinin onay/red süreçleri ve dinamik durum güncellemeleri.
- **Sensei AI Chatbot:** Sporcuların antrenman, teknik, beslenme veya sakatlık önleme sorularını sorabileceği, yapay zekâ destekli kişisel koç.

---

## 2. Kullanılan Yapay Zekâ (AI) Araçları

Projenin konsept tasarımından çalışan kod üretimine kadar olan süreçte, yapay zekâ araçları birer üretim ortağı olarak birbirini tamamlayacak şekilde kullanılmıştır:

| Yapay Zekâ Aracı | Kullanım Amacı | Projeye Katkısı |
| :--- | :--- | :--- |
| **ChatGPT (GPT-4o)** | Konsept tasarımı, problem tanımı, personalar ve sistem akışlarının planlanması | Fikir geliştirme sürecini hızlandırarak MVP kapsamını netleştirdi. |
| **Claude 3.5 Sonnet** | Sistem mimarisi tasarımı, veri modellerinin yapılandırılması ve kod açıklama | Temiz kod (Clean Code) standartlarına uygun modüler yapı oluşturulmasını sağladı. |
| **Midjourney & DALL-E 3** | Logo tasarımı, UI ekran arayüz konseptleri ve görsel kimlik tasarımı | Uygulamanın karanlık mod ve neon yeşil odaklı premium estetiğinin temelini oluşturdu. |
| **Antigravity / Cursor** | Kod yazımı, hata ayıklama (debugging), Flutter widget geliştirme | Hızlı prototipleme yapılmasını ve null-safety uyumlu kararlı kod üretilmesini sağladı. |
| **Google Gemini 1.5 Flash API** | Uygulama içi akıllı asistan (Sensei AI) motoru | Kullanıcıya kişiselleştirilmiş, gerçek zamanlı ve sadece spor odaklı antrenörlük desteği sundu. |

---

## 3. Prompt Kütüphanesi ve Mühendisliği (Prompt Library)

Projenin geliştirilmesinde kullanılan ve en yüksek doğruluk oranına sahip optimize edilmiş prompt şablonları aşağıda paylaşılmıştır:

### 3.1. UI / Görsel Üretim Promptları
> **Midjourney v6 Arayüz Konsept Promptu:**
> ```text
> /imagine prompt: A high-fidelity mobile app UI mockup for a martial arts matchmaking platform called MatMatch, dark mode design theme, neon green (#00FF00) and deep charcoal grey (#121212) color palette, futuristic dashboard screen showing fighter cards, clean typography, premium and sleek gaming aesthetic, iOS UI, UX/UI, high resolution --ar 9:16 --v 6.0
> ```

### 3.2. Kod Üretim Promptları
> **Sensei AI Chat Arayüzü & Gemini API Entegrasyonu Promptu:**
> ```text
> Write a Flutter StatefulWidget called ChatbotPage that represents an AI assistant named "Sensei AI". Use a futuristic dark theme with neon green accents (#38ff14) and deep charcoal grey (#12230f). It should include a chat interface with a ScrollController, loading animation with flashing dots for API calls, message bubbles styled differently for user and AI, and a system header with glowing status indicator. Connect the chatbot to Google Gemini 1.5 Flash API using 'http' package. Secure the API key using 'flutter_dotenv' variables. Ensure proper null-safety.
> ```

### 3.3. Veri Üretim Promptları
> **Mock Veri Yapılandırma Promptu:**
> ```text
> Create a structured mock_data.dart file for a Flutter application in Turkish. I need a MockData class containing a currentUser (UserModel) and a list of fighters (List<UserModel>). Each user profile must have fields: id, name, branch (Judo, BJJ, MMA etc.), level, weight, city, latitude, longitude, experienceYears, trustScore, and experience details. I also need mock training sessions (List<SessionModel>) with specific locations in Istanbul (Kadıköy, Beşiktaş, Şişli) along with their latitudes and longitudes for map integration.
> ```

### 3.4. İçerik ve Sistem Promptları
> **Sensei AI Karakter Promptu (System Instruction):**
> ```text
> Sen MatMatch uygulamasının yapay zeka asistanı "Sensei AI"sın. Görevin YALNIZCA spor ve dövüş sanatları ile ilgili sorulara yanıt vermek.
> 
> Uzmanlık alanların:
> - BJJ, Muay Thai, Boks, MMA, Güreş, Kickboxing, Judo, Karate
> - Antrenman teknikleri, taktikler ve stratejiler
> - Kondisyon, beslenme ve sporcu sağlığı
> - Müsabaka hazırlığı ve mental antrenman
> - Spor yaralanmaları ve önleme yöntemleri
> 
> Kurallar:
> 1. Sporla ilgili olmayan sorulara KESİNLİKLE yanıt verme. Kibarca "Ben sadece spor ve dövüş sanatları konularında yardımcı olabilirim." de.
> 2. Yanıtlarını Türkçe ver.
> 3. Teknik terimleri açıklarken hem Türkçe hem İngilizce karşılığını belirt.
> 4. Güvenlik uyarılarını her zaman ekle (özellikle teknik hareketlerde).
> 5. Kısa, net ve uygulanabilir tavsiyeler ver.
> ```

### 3.5. Prompt İyileştirme Süreci (Prompt Refinement)
Yapay zekâ araçlarından doğrudan alınan çıktıların optimize edilmesi amacıyla uygulanan prompt mühendisliği teknikleri:
1. **Rol Tanımlama (Role Prompting):** Gemini API'ye gönderilen sistem talimatında asistanın bir "Sensei" olduğu ve sadece spor konularına cevap vermesi gerektiği belirtilmiştir. Bu sayede uygulamanın kapsam dışı konularla suistimal edilmesi engellenmiştir.
2. **Kısıtlamalar Ekleme (Negative Prompting):** Midjourney tasarımlarında arayüz dışı öğeleri (örneğin telefon çerçeveleri, 3D el modelleri) engellemek için prompt sonlarına `--no phone frame, hand, mockup device` ifadeleri eklenmiştir.
3. **Tekrarlı İyileştirme (Iterative Refinement):** Kod üretim promptlarında, ilk aşamada statik olan API anahtarlarının güvenlik riski oluşturması nedeniyle, ikinci iterasyonda `flutter_dotenv` kullanımı şart koşulmuş ve API güvenliği sağlanmıştır.

---

## 4. AI Entegrasyonu ve İş Akışı (Workflow)

MatMatch projesinde yapay zekâ araçları bağımsız değil, ardışık ve entegre bir iş akışı (pipeline) içerisinde kullanılmıştır:

```
[ChatGPT / Claude] ──(Konsept ve Özellikler)──> [Midjourney] ──(Görsel Kimlik & Arayüz)──> [Antigravity / Cursor] ──(Flutter Kod Üretimi)──> [Gemini 1.5 Flash] ──(Sensei AI Modülü)
```

1. **Aşama 1 (Konsept):** ChatGPT ve Claude 3.5 ile dövüş sporcularının partner bulma süreçlerindeki zorluklar analiz edilmiş, MVP özellikleri belirlenmiş ve kullanıcı akışları çıkartılmıştır.
2. **Aşama 2 (Tasarım):** Belirlenen MVP ekranları için Midjourney ve DALL-E yardımıyla görsel kimlik oluşturulmuştur. Çıkan görsellerden renk paleti ve kart yapıları belirlenmiştir.
3. **Aşama 3 (Geliştirme):** Tasarım dili ve konsept açıklamaları Antigravity/Cursor platformuna aktarılarak Flutter kodlarının iskelet yapısı, sayfa geçişleri ve mock veri entegrasyonu tamamlanmıştır.
4. **Aşama 4 (Zekâ Entegrasyonu):** Geliştirilen arayüze Gemini API entegre edilerek, Sensei AI'ın dinamik olarak çalışması sağlanmıştır.

---

## 5. Görsel Tasarım ve Arayüz Kararları

Uygulamanın görsel tasarımı, dövüş sporlarının dinamik, agresif ve disiplinli yapısını premium bir şekilde yansıtmak amacıyla tasarlanmıştır:

- **Renk Paleti:**
  - **Ana Arka Plan (Deep Charcoal Grey):** `#121212` ve `#0d1a0a` (Karanlık mod odaklı, sporcunun odaklanmasını kolaylaştıran derin kömür grisi).
  - **Kontrast/Vurgu Rengi (Bright Neon Green):** `#38ff14` (Enerji, canlılık ve güvenliği temsil eden parlak yeşil).
  - **Kart ve Input Alanları (Forest Green):** `#1a3a14` ve `#1a2e15` (Derinliği artırmak amacıyla kullanılan koyu orman yeşili tonları).
- **Tipografi:** Google Fonts üzerinden **Inter** yazı tipi ailesi entegre edilmiştir. Başlıklarda kalın (`FontWeight.w900`), gövde metinlerinde ise okunabilirliği yüksek ince ve orta kalınlıkta fontlar tercih edilmiştir.
- **Tasarım Kararları:** Arayüz elemanlarında (kartlar, butonlar) parlak neon yeşili gölgeler (`boxShadow`) ve gradyanlar (`neonGradient`) kullanılarak kullanıcıya fütüristik bir dövüş oyunu (gaming) estetiği sunulmuştur.

---

## 6. Proje Yapısı ve Teknik Detaylar

### 6.1. Klasör Yapısı
MatMatch, Flutter'ın temiz mimari (Clean Architecture) ve modüler tasarım prensiplerine uygun olarak yapılandırılmıştır:

```text
lib/
├── data/
│   └── mock_data.dart           # Çevrimdışı testler için zengin sporcu ve seans verileri
├── models/
│   ├── proposal_model.dart      # Sparring tekliflerinin veri modeli
│   ├── session_model.dart       # Antrenman seanslarının veri modeli
│   └── user_model.dart          # Sporcu ve profil bilgilerinin veri modeli
├── pages/
│   ├── add_info_page.dart       # Kayıt sonrası profil tamamlama sayfası
│   ├── all_sessions_page.dart   # Tüm antrenman seanslarının listelendiği sayfa
│   ├── chatbot_page.dart        # Sensei AI yapay zekâ asistan modülü
│   ├── edit_profile_page.dart   # Profil güncelleme sayfası
│   ├── explore_page.dart        # Harita tabanlı konum keşif sayfası (Mapbox/flutter_map)
│   ├── home_page.dart           # Yakındaki seanslar ve öne çıkan dövüşçüler paneli
│   ├── login_page.dart          # Kullanıcı giriş ekranı
│   ├── profile_page.dart        # Detaylı sporcu profil kartı ve geçmiş antrenmanlar
│   ├── proposals_page.dart      # Sparring tekliflerinin yönetildiği sayfa
│   ├── register_page.dart       # Kayıt olma ekranı
│   ├── send_proposal_page.dart  # Sparring teklifi gönderme ve detay formu
│   └── session_detail_page.dart # Antrenman seansı detay sayfası
├── theme/
│   └── app_theme.dart           # Neon yeşili gradyanlar ve Google Fonts Inter teması
├── widgets/
│   ├── bottom_nav_bar.dart      # Sayfalar arası geçişi yöneten alt menü
│   ├── fighter_card.dart        # Keşfet ve Home sayfalarındaki sporcu kartı widget'ı
│   └── session_card.dart        # Antrenman seansı kart widget'ı
└── main.dart                    # Uygulama giriş noktası ve rota (routing) tanımlamaları
```

### 6.2. Kullanılan Paketler & Bağımlılıklar
Uygulamanın kararlı ve yüksek performanslı çalışabilmesi için kullanılan ana kütüphaneler:
- `flutter_map` ve `latlong2`: Harita gösterimi ve konum bazlı sporcu işaretçileri için.
- `google_fonts`: Modern ve premium tipografi deneyimi için.
- `flutter_dotenv`: Gemini API anahtarlarını güvenli bir şekilde `.env` üzerinden yüklemek için.
- `http`: Gemini API ile asenkron veri iletişimi kurmak için.
- `intl`: Tarih ve saat formatlamalarını yerelleştirmek için.

---

## 7. Kurulum ve Çalıştırma (Setup & Run)

Projeyi yerel geliştirme ortamınızda çalıştırmak için aşağıdaki adımları takip ediniz:

### 7.1. Ön Gereksinimler
- Bilgisayarınızda [Flutter SDK](https://docs.flutter.dev/get-started/install) kurulu olmalıdır.
- Flutter ortamınızın güncel olduğunu doğrulamak için `flutter doctor` komutunu çalıştırabilirsiniz.

### 7.2. Adım 1: Proje Dizinine Geçin
```bash
cd MatMatch
```

### 7.3. Adım 2: Çevre Değişkenlerini Tanımlayın (.env)
1. Proje kök dizininde bulunan `.env.example` dosyasının bir kopyasını oluşturun ve adını `.env` olarak değiştirin:
   ```bash
   cp .env.example .env
   ```
2. `.env` dosyasını bir metin editörüyle açarak Gemini API anahtarınızı girin:
   ```env
   GEMINI_API_KEY=YOUR_GEMINI_API_KEY_HERE
   ```
   > ⚠️ **Önemli Güvenlik Uyarısı:** `.env` dosyası `.gitignore` içinde yer almaktadır. API anahtarınızın güvenliği için bu dosyayı kesinlikle GitHub'a yüklemeyiniz (pushlamayınız).

### 7.4. Adım 3: Paketleri Yükleyin
```bash
flutter pub get
```

### 7.5. Adım 4: Uygulamayı Çalıştırın
Bağlı bir emülatör, tarayıcı veya fiziksel cihaz üzerinde projeyi ayağa kaldırmak için:
```bash
flutter run
```

---

## 8. Gelecek Vizyonu (Future Vision)

MatMatch platformunun gelecekteki gelişim yol haritasında yer alan yapay zekâ entegrasyonları ve ölçekleme planları:

- **Bilgisayarlı Görü (Computer Vision) ile Teknik Analiz:** Sporcuların antrenman sırasında kaydettikleri teknik videoları (örn. guard geçişi, tekme formu) analiz ederek biyomekanik düzeltmeler ve form önerileri sunan yapay zekâ kamerası.
- **Akıllı Eşleşme Algoritması (Machine Learning):** Kullanıcıların sparring performans geçmişlerini, kondisyon seviyelerini ve antrenman sıklıklarını analiz ederek en dengeli eşleşmeleri otomatik öneren makine öğrenimi modeli.
- **Sakatlık Önleme ve Rehabilitasyon Desteği:** Sensei AI entegrasyonu genişletilerek sporculara sakatlık sonrası kişiselleştirilmiş aktif dinlenme ve fizik tedavi egzersiz planları sunulması.
- **Giyilebilir Teknoloji Entegrasyonu:** Akıllı saatler (Apple Watch, Garmin vb.) ile entegre olarak antrenman sırasındaki nabız ve kalori verilerini MatMatch profiliyle eşleştirmek.
- **Küresel Ölçekleme Stratejisi:** Türkiye'de yakalanan başarının ardından Brezilya (BJJ odaklı) ve Tayland (Muay Thai odaklı) pazarlarından başlayarak uygulamayı global dövüş sporları topluluğuna sunmak.

---

## 9. Akademik Etik ve Güvenlik İlkeleri

- **API Anahtarları:** Projede kullanılan Google Gemini API anahtarlarini hiçbir şekilde kodun içerisine gömülü (hardcoded) olarak yazılmamıştır. `flutter_dotenv` paketi kullanılarak çevre değişkenleri (.env) üzerinden güvenlik altına alınmış ve `.gitignore` ile GitHub sürüm kontrol sisteminden dışlanmıştır.
- **Yapay Zekânın Rolü:** Yapay zekâ araçları projede kod yazma, görsel tasarlama ve fikir üretmede destekleyici bir "üretim ortağı" olarak konumlandırılmıştır. Projenin mimarisi, veri yönetimi, sayfa akış mantığı ve entegrasyon süreçleri öğrenciler tarafından kontrol edilmiş ve yönetilmiştir.
- **Kod Özgünlüğü:** Uygulamadaki tüm yönlendirmeler, durum yönetimleri (State Management) ve kullanıcı etkileşim arayüzleri özgün olarak geliştirilmiş, harici kaynaklardan izinsiz kod kopyalanmamıştır.

---

## 10. Proje Ekibi (Project Team)

MatMatch projesi, aşağıdaki geliştirici ekip tarafından tasarlanıp hayata geçirilmiştir:

- **Abu-bakır Hamrayev**
- **Muhammet Mete Akkamış**
- **Mehmet Bayraktar**

*Plato Meslek Yüksekokulu, Yapay Zekâ Destekli Ürün Tasarımı ve Geliştirme Dersi Final Projesi - 2026*
