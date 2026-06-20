# MatMatch - Dövüş Sanatları Eşleşme Platformu 🥋🥊

MatMatch, dövüş sporları (BJJ, Muay Thai, Boks, MMA, Güreş, Judo, Kickboks, Karate) ile ilgilenen sporcuların kendi sıkletlerine, seviyelerine ve konumlarına en uygun antrenman ve sparring (müsabaka simülasyonu) partnerlerini bulmalarını sağlayan yenilikçi bir yapay zekâ destekli mobil uygulamadır.

---

## 1. Proje Özeti (Project Summary)

### Uygulamanın Amacı
Dövüş sanatlarında gelişim sağlamanın en kritik yolu, farklı stil ve seviyelerdeki partnerlerle sparring (serbest dövüş antrenmanı) yapmaktır. Ancak sporcular genellikle kendi kulüplerinin dışındaki partnerlere ulaşmakta, sıkletlerine uygun eşleşmeler bulmakta zorlanırlar. MatMatch, sporcuları güvenli, puanlanmış ve seviyelendirilmiş bir ağda bir araya getirmeyi amaçlar.

### Hedef Kullanıcı Kitlesi
- Dövüş sanatlarına yeni başlayan ve gelişimini hızlandırmak isteyen amatör sporcular.
- Müsabaka hazırlığı sürecinde farklı tekniklere sahip sparring partnerleri arayan profesyonel dövüşçüler.
- Kulüplerden bağımsız olarak açık minder (open mat) etkinlikleri organize eden eğitmenler ve spor salonları.

### Çözdüğü Problemler
- **Partner Arayışı Zorluğu:** Sporcuların kendi kulüplerindeki kısıtlı çevreden kurtularak geniş bir dövüşçü ağına erişmesini sağlar.
- **Erişilebilirlik ve Konum:** Konum tabanlı harita entegrasyonu sayesinde en yakın antrenman salonlarını ve partnerlerini listeler.
- **Güven ve Seviye Uyumsuzluğu:** Kullanıcıların tecrübe yılları, güven puanları (Trust Score) ve lisans düzeylerine göre filtreleme yaparak güvenli antrenman ortamları yaratır.

### Temel Değer Önerisi
*“Sıkletine ve seviyene en uygun sparring partnerini dakikalar içinde bul, harita üzerinden antrenmana katıl ve kişisel yapay zekâ Sensei AI ile antrenman programını optimize et!”*

---

## 2. Kullanılan AI Araçları (Used AI Tools)

MatMatch projesinin fikir aşamasından çalışan prototipine kadar uzanan süreçte, yapay zekâ araçları tasarım ve kod üretim ortağı olarak entegre bir şekilde kullanılmıştır:

- **UI/Görsel Tasarım:** *Midjourney* ve *DALL·E 3* (Ekran arayüzü mockup'ları, logo konseptleri ve görsel kimlik tasarımı için kullanılmıştır).
- **Metin ve Konsept Üretimi:** *ChatGPT (GPT-4o)* ve *Claude 3.5 Sonnet* (Problem tanımları, kullanıcı yolculuğu tasarımı ve MVP özellik listelerinin oluşturulmasında kullanılmıştır).
- **Kod Üretimi ve Geliştirme:** *Antigravity* ve *Cursor* (Flutter kod yapısının iskeletinin kurulması, veri modellerinin oluşturulması ve ekran tasarımlarının yapay zekâ yardımıyla geliştirilmesinde kullanılmıştır).
- **Akıllı Asistan Modülü:** *Google Gemini 1.5 Flash API* (Uygulama içi "Sensei AI" akıllı chatbot'unun spor odaklı bir yapay zekâ antrenörü olarak çalışmasını sağlamak amacıyla entegre edilmiştir).

---

## 3. Prompt Kütüphanesi (Prompt Library)

Proje geliştirme sürecinde en başarılı sonuçları veren prompt şablonları aşağıda kategorize edilmiştir:

### 3.1. UI Üretim Promptları
> **Midjourney v6 Arayüz Promptu:**
> `/imagine prompt: A high-fidelity mobile app UI mockup for a martial arts matchmaking platform called MatMatch, dark mode design theme, neon green (#00FF00) and deep charcoal grey (#121212) color palette, futuristic dashboard screen showing fighter cards, clean typography, premium and sleek gaming aesthetic, iOS UI, UX/UI, high resolution --ar 9:16 --v 6.0`

### 3.2. Kod Üretim Promptları
> **Sensei AI Chatbot Sayfası Promptu:**
> `Write a Flutter StatefulWidget called ChatbotPage that represents an AI assistant named "Sensei AI". Use a futuristic dark theme with neon green accents. It should include a chat interface, loading animation with flashing dots for API calls, message bubbles styled differently for user and AI, and a system header with glowing status indicator. The API call should connect to Gemini 1.5 Flash. Secure the API key using environment variables.`

### 3.3. Veri Üretim Promptları
> **Mock Veri Promptu:**
> `Create a structured mock_data.dart file for a Flutter application in Turkish. I need user profiles (fighters) with fields: name, branch (Judo, BJJ, MMA etc.), experienceYears, trustScore, level, and weight. I also need mock training sessions with specific locations in Istanbul (Kadıköy, Beşiktaş, Şişli) along with their latitudes and longitudes for map integration.`

### 3.4. İçerik ve Sistem Promptları
> **Sensei AI Karakter Promptu (System Instruction):**
> `Sen MatMatch uygulamasının yapay zeka asistanı "Sensei AI"sın. Görevin YALNIZCA spor ve dövüş sanatları ile ilgili sorulara yanıt vermek. Sporla ilgili olmayan sorulara kesinlikle yanıt verme. Teknik terimleri açıklarken hem Türkçe hem İngilizce karşılıklarını ver ve antrenman hareketlerinde güvenlik uyarılarını eklemeyi unutma.`

---

## 4. Kurulum ve Çalıştırma (Setup & Run)

Projeyi yerel ortamınızda çalıştırabilmek için aşağıdaki adımları sırasıyla uygulayınız:

### Ön Gereksinimler
- Bilgisayarınızda [Flutter SDK](https://docs.flutter.dev/get-started/install) kurulu olmalıdır.
- İnternet bağlantınızın aktif olması gerekmektedir.

### Adım 1: Projeyi Klonlayın ve Klasöre Geçin
```bash
cd MatMatch
```

### Adım 2: Çevre Değişkenlerini Ayarlayın (.env)
Proje kök dizininde yer alan `.env.example` dosyasının bir kopyasını oluşturarak adını `.env` olarak değiştirin ve Gemini API anahtarınızı tanımlayın:
```bash
copy .env.example .env
```
Ardından `.env` dosyasını açıp aşağıdaki satırı güncelleyin:
```env
GEMINI_API_KEY=SİZİN_GEMINI_API_KEYİNİZ
```
*(Not: `.env` dosyası `.gitignore` ile korunmaktadır ve kesinlikle GitHub'a yüklenmez.)*

### Adım 3: Bağımlılıkları Yükleyin
```bash
flutter pub get
```

### Adım 4: Projeyi Başlatın
Uygulamayı bir emülatörde veya bağlı bir fiziksel cihazda çalıştırmak için:
```bash
flutter run
```

---

## 5. Gelecek Vizyonu (Future Vision)

MatMatch'in gelecekteki gelişim yol haritasında şu hedefler yer almaktadır:

### Planlanan AI Özellikleri
- **Teknik Analiz AI (Computer Vision):** Sporcuların antrenman sırasında kaydettikleri teknik videoları (örn. bir guard geçişi veya tekme formu) analiz ederek biyomekanik düzeltmeler ve form önerileri sunan yapay zekâ kamerası.
- **Akıllı Eşleşme Motoru:** Kullanıcıların sparring performans geçmişlerini ve kondisyon seviyelerini analiz ederek en dengeli eşleşmeleri öneren makine öğrenimi modeli.

### Çözülecek Yeni Kullanıcı Problemleri
- **Sakatlık Önleme ve Rehabilitasyon:** Sensei AI entegrasyonu genişletilerek sporculara sakatlık sonrası kişiselleştirilmiş aktif dinlenme ve fizik tedavi egzersiz planları sunulması.
- **Salon ve Minder Rezervasyonları:** Kulüplerin boş saatlerini MatMatch üzerinden kiralayabilmesini sağlayacak entegre bir salon yönetim modülü.

### Ölçekleme Stratejisi
- **Küreselleşme:** Türkiye'de yakalanan başarının ardından Brezilya (BJJ odaklı) ve Tayland (Muay Thai odaklı) pazarlarından başlayarak uygulamayı global dövüş sporları topluluğuna sunmak.
- **Giyilebilir Teknoloji Entegrasyonu:** Akıllı saatler (Apple Watch, Garmin vb.) ile entegre olarak antrenman sırasındaki nabız ve kalori verilerini MatMatch profiliyle eşleştirmek.
