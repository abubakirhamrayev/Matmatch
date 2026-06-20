# MatMatch - Vize Sınavı Proje Raporu 📝

**Ders:** PP214 - Programlamada Yeni Eğilimler & BTE208 - Bilgisayar Teknolojilerinde Güncel Trendler  
**Proje Adı:** MatMatch (Dövüş Sanatları Eşleşme Platformu)  
**Öğrenci:** Abu-bakır Hamrayev / Muhammet Mete Akkamış / Mehmet Bayraktar (Proje Geliştiricisi)  
**Dönem:** 2026 Bahar  

---

## 1. Görev 1 – Konsept Geliştirme

### 1.1. Problem Tanımı
Dövüş sporcularının gelişiminde en önemli faktör farklı partnerlerle antrenman yapmaktır. Ancak sporcular şu problemlerle karşılaşırlar:
- Kendi spor salonlarındaki partnerlerin sınırlı olması.
- Kendi sıkletlerine (kilo) ve seviyelerine uygun sparring (müsabaka antrenmanı) partneri bulamama.
- Kulüpler arası iletişimsizlik ve dışarıdan gelen sporculara karşı duyulan güvenlik endişeleri.

### 1.2. Hedef Kullanıcı Profili (User Personas)
1. **Deneyimli Dövüşçü (Mert Demir, 28):** 5 yıldır Judo ile ilgileniyor. İleri seviyede. Kendi sıkletinde (78 kg) sparring yapacak, sakatlık riski oluşturmayacak ve teknik seviyesi yüksek partnerler arıyor.
2. **Yeni Başlayan (Selin Yıldız, 22):** Muay Thai branşına yeni başlamış. Kondisyonunu artırmak ve hafif teknik antrenman yapmak istiyor. Güven puanı yüksek ve kibar partnerler bulmayı hedefliyor.

### 1.3. Kullanıcı Yolculuğu (User Journey)
1. **Keşif ve Kayıt:** Uygulamayı indirir, kilosunu, seviyesini ve branşını girerek profil oluşturur.
2. **Arama ve Keşif:** Keşfet ekranında harita üzerinden yakınındaki aktif seansları (Open Mat) ve diğer sporcuları filtreler.
3. **Teklif Gönderme:** Seviyesine ve sıkletine uygun bir sporcuya veya antrenman seansına katılım isteği gönderir.
4. **Onay ve Buluşma:** Teklif kabul edildiğinde bildirim alır. Belirlenen salon veya açık minder alanında antrenman gerçekleştirilir.
5. **Değerlendirme:** Antrenman sonrasında partnerine güven puanı (Trust Score) verir.

### 1.4. MVP Özellikleri
- **Kullanıcı Kartı:** Sporcunun branşları, kilo bilgisi, tecrübesi ve güven skorunu gösteren kart yapısı.
- **Harita ve Keşfet:** İstanbul içi konum bazlı sporcu ve antrenman seansı listeleme.
- **Teklif Yönetimi:** Gönderilen ve alınan sparring tekliflerinin onay/red süreçleri.
- **Sensei AI Chatbot:** Sporcuların antrenman ve teknik sorularını sorabileceği, yapay zekâ destekli kişisel koç.

### 1.5. Kullanıcı Akış Diyagramı (User Flow)

```mermaid
graph TD
    A["Kayıt Ol / Giriş Yap"] --> B{"Profil Bilgileri Eksik mi?"}
    B -- "Evet" --> C["Profil Bilgilerini Tamamla (Kilo, Branş, Seviye)"]
    B -- "No" --> D["Ana Kabuk (Dashboard)"]
    C --> D
    D --> E["1. Keşfet Sayfası (Harita / Sporcular)"]
    D --> F["2. Sensei AI Chat Modülü"]
    D --> G["3. Teklifler Sekmesi"]
    D --> H["4. Profil ve Antrenman Geçmişi"]
    
    E --> I["Filtreleme Yap (Branş / Kilo)"]
    I --> J["Detaylı Seans / Sporcu Profili İncele"]
    J --> K["Sparring / Antrenman Teklifi Gönder"]
    K --> L{"Alıcı Onayladı mı?"}
    L -- "Evet" --> M["Eşleşme Sağlandı (Bildirim Gönderilir)"]
    L -- "Hayır" --> D
```

---

## 2. Görev 2 – Görsel Kimlik ve Arayüz Tasarımı

Uygulamanın görsel kimliği, dövüş sporlarının dinamik, disiplinli ve premium yapısını yansıtacak şekilde **koyu tema üzerine konumlandırılmış neon yeşili kontrast detaylarla** kurgulanmıştır.

### 2.1. Tasarlanan Arayüz Ekranları ve Prompt Süreçleri

#### Ekran 1: Karşılama ve Giriş Ekranı (Login Screen)
- **Kullanılan Prompt:**  
  `"Sleek and premium login screen UI for MatMatch mobile app, futuristic dark theme, neon green glows, minimalistic inputs, brand logo of a green belt, elegant buttons, high-fidelity --ar 9:16"`
- **Prompt İyileştirme Süreci:**  
  İlk üretimde butonlar çok karmaşık ve yazı tipleri okunaksız gelmişti. Prompt'a `minimalistic inputs` ve `elegant buttons` anahtar kelimeleri eklenerek arayüz sadeleştirildi ve butonlar belirginleştirildi.
- **Tasarım Kararı:**  
  Dövüş salonuna adım atma hissini uyandırmak için karanlık mod tercih edilmiş, neon yeşili çizgilerle "aktif enerji" sembolize edilmiştir.

#### Ekran 2: Keşfet Sayfası (Explore Page / Harita)
- **Kullanılan Prompt:**  
  `"Explore page UI for MatMatch Flutter app, dark mode map style, neon green markers showing fighters nearby, beautiful cards overlay at the bottom with profile photos, ratings, and distances, modern filter chips on top --ar 9:16"`
- **Prompt İyileştirme Süreci:**  
  Harita arka planının açık gri gelmesi engellenerek `dark mode map style` kelimeleriyle haritanın uygulamanın karanlık temasına entegre olması sağlandı.
- **Tasarım Kararı:**  
  Kullanıcıların yakındaki salonları ve partnerleri fiziksel mesafelerine göre kolayca ayırt edebilmesi için harita ekranı odak noktası yapılmıştır.

#### Ekran 3: Sensei AI Chat Ekranı (Chatbot Screen)
- **Kullanılan Prompt:**  
  `"Chat screen interface UI for Sensei AI mobile assistant, dark gray chat bubbles, neon green glowing borders for active user bubble, circular status icon showing 'SENSEI MODULE ACTIVE' in neon lime color, futuristic console style --ar 9:16"`
- **Prompt İyileştirme Süreci:**  
  Yazıların arka planla karışmasını önlemek için chat baloncuklarının kenarlıklarına `neon green glowing borders` eklenerek görsel hiyerarşi güçlendirilmiştir.
- **Tasarım Kararı:**  
  Yapay zekanın "Sensei" (Usta) rolünü pekiştirmek için üst kısma parıldayan durum göstergesi yerleştirilmiş ve konsol estetiği kazandırılmıştır.

---

## 3. Görev 3 – Sistem Tasarımı ve Master Prompt

MatMatch uygulamasının tüm arayüz kodları, veri akışları ve bileşenleri, yapay zekâ destekli kod üretim sistemleri aracılığıyla modüler bir mimaride tasarlanmıştır.

### 3.1. Sistem Bileşenleri Mimarisi
Uygulama, temiz kod (Clean Code) prensiplerine göre 5 ana modülden oluşmaktadır:
1. **Modeller (`lib/models/`):** Verilerin yapılandırılmış nesnelere dönüştürülmesini sağlar (`user_model.dart`, `session_model.dart`, `proposal_model.dart`).
2. **Veri Katmanı (`lib/data/`):** Çevrimdışı testleri kolaylaştırmak için konum bilgileriyle desteklenmiş zengin mock veri seti sağlar (`mock_data.dart`).
3. **Temalandırma (`lib/theme/`):** Neon yeşili gradyanları, karanlık arka plan renklerini ve Google Fonts Outfit tipografisini merkezi olarak yönetir (`app_theme.dart`).
4. **Widget'lar (`lib/widgets/`):** Tekrar kullanılabilir arayüz elemanlarını barındırır (`bottom_nav_bar.dart`, `fighter_card.dart`, `session_card.dart`).
5. **Sayfalar (`lib/pages/`):** Giriş, Kayıt, Keşfet, Profil, Teklifler ve Chatbot gibi tüm uygulama ekranlarının durum yönetimini gerçekleştirir.

### 3.2. Kod Üretiminde Kullanılan Master Prompt
Yapay zekâ kod üretim motorlarına (Antigravity/Cursor) tüm projenin mimarisini ve kodlarını yazdırmak için tasarlanan **Master Prompt** şu şekildedir:

```text
Aşağıdaki gereksinimlere göre "MatMatch" adında yapay zeka destekli bir Flutter dövüş sporları sparring eşleşme uygulaması geliştir:

1. PROJE YAPISI:
   - Modüler bir klasör yapısı kullan (lib/models, lib/data, lib/theme, lib/widgets, lib/pages).
   - Tüm rotaları ve ana BottomNavigationBar yönetimini lib/main.dart içinde tanımla.

2. GÖRSEL DİL (THEME):
   - Koyu tema (Dark Mode) kullan. Ana renk: Derin Kömür Grisi (#121212), kontrast rengi: Parlak Neon Yeşili (#00FF00).
   - Butonlar ve kartlar için neon gradyanlar ve hafif parıltı efektleri (boxShadow) uygula.
   - Yazı tipi olarak Google Fonts 'Outfit' kullan.

3. GÜVENLİ API YAPILANDIRMASI:
   - Gemini API bağlantısını hardcoded yapma. 'flutter_dotenv' kütüphanesini kullanarak API key'i .env dosyasından çek.
   - .env dosyasını .gitignore'a ekleyerek versiyon kontrolüne gitmesini engelle.

4. SAYFALAR VE AKIŞ:
   - LoginPage & RegisterPage: Şık neon giriş alanları ve yönlendirmeler.
   - HomePage: Yakındaki antrenman seanslarını ve öne çıkan sporcuları listele.
   - ExplorePage: Harita entegrasyonu (flutter_map) ile yakındaki partnerleri görsel olarak göster.
   - ChatbotPage (Sensei AI): Kullanıcının antrenman sorularını cevaplayan, sadece spor odaklı çalışan, Gemini API'ye bağlı chat modülü.
   - ProposalsPage: Gelen sparring tekliflerini kabul/reddetme arayüzü.
   - ProfilePage: Kullanıcının branşlarını, derecelerini, kilo bilgisini ve antrenman geçmişini gösteren modern profil kartı.

Temiz, derleme hatası içermeyen, null-safety uyumlu ve optimize edilmiş Flutter kodları üret.
```
