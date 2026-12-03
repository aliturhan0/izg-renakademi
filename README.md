# İzgören Akademi Bursa - Dijital Envanter ve Raporlama Sistemi

İzgören Akademi Bursa için geliştirilmiş, iki kullanıcı tipi (Katılımcı / Admin) destekli tam özellikli bir envanter/değerlendirme ve raporlama uygulaması.

## 🚀 Özellikler

### Katılımcı Tarafı (Login yok - QR/Link ile erişim)
- **Welcome Ekranı**: KVKK onayı, envanter bilgisi, başlat
- **Bilgi Formu**: Ad soyad (zorunlu), pozisyon/departman (opsiyonel)
- **Soru Ekranı**: 30 soru, 5 ölçek, 5'li Likert (1-5), tek sayfa, ileri/geri, progress bar
- **Auto-save**: localStorage + Supabase senkronizasyonu (kesinti sonrası devam)
- **Tamamlama**: Teşekkür ekranı, opsiyonel anlık skor görüntüleme

### Admin Paneli (Email/Şifre)
- **Dashboard**: 5 istatistik kartı, şirket/envanter dağılım grafikleri (Pie/Bar), son 10 katılımcı
- **Katılımcılar**: Arama, çoklu filtre (şirket, envanter, durum, tarih aralığı), sayfalama (20/sayfa)
- **Bireysel Rapor**: 
  - Çubuk grafik (ölçek puanları 0-100)
  - Radar grafik (profil)
  - Güçlü yönler / Gelişim alanları kartları (bant yorumu ile)
  - Detaylı tablo (ham/max/normalize, bant, yorum)
  - Yazdır / PDF kaydet
- **Link/QR Üretici**: Şirket+Envanter seç → UUID token + 30 gün link + QR kod (SVG/PNG), kopyalama, test etme
- **Excel/CSV Export**: Envanter seç → XLSX/CSV, opsiyonel ölçek detay sütunları, önizleme
- **Şirket Toplu Raporu**: Detaylı veri sayfası + Özet sayfası (ortalama puanlar, tamamlanma oranı)

### Teknik Özellikler
- **PWA**: Offline çalışma, vite-plugin-pwa, auto-update, 8 icon boyutu (72-512px)
- **Tema**: Light/Dark mode, smooth transitions, CSS variables
- **Animasyonlar**: fadeIn, slideUp, slideDown, scaleIn, shimmer, stagger delays
- **Responsive**: Mobile-first, sidebar overlay, touch-friendly

## 🛠 Teknoloji Yığını

| Katman | Teknoloji |
|---|---|
| Frontend | React 18 + Vite + TypeScript |
| Styling | Tailwind CSS v3 |
| Backend | Supabase (PostgreSQL + Auth + RLS) - Local Docker |
| Charts | Recharts (BarChart, PieChart, RadarChart) |
| PDF | @react-pdf/renderer + window.print fallback |
| Excel | xlsx (SheetJS) |
| QR Code | qrcode.react |
| PWA | vite-plugin-pwa + Workbox |
| Icons | Canvas-generated PNG + SVG |

## 📋 Gereksinimler

- **Node.js** 18+ 
- **Docker Desktop** (Supabase local stack için)
- **Supabase CLI** (`npm install -g supabase` veya `brew install supabase/tap/supabase`)

## ⚡ Kurulum (5 dakika)

### 1. Repository'yi klonla
```bash
git clone https://github.com/aliturhan0/izg-renakademi.git
cd izg-renakademi
```

### 2. Bağımlılıkları kur
```bash
npm install
```

### 3. Supabase local stack'i başlat
```bash
supabase start
```
> İlk çalıştırmada Docker image'ları indirilir (2-3 dk). Şu servisler ayağa kalkar:
> - PostgreSQL: `localhost:54322`
> - PostgREST API: `http://localhost:54321`
> - Supabase Studio: `http://localhost:54323`

### 4. Veritabanı migrasyonlarını uygula (zaten uygulanmış)
```bash
supabase db reset
```
> Bu komut `supabase/migrations/` altındaki SQL dosyalarını çalıştırır ve `supabase/seed.sql` ile örnek veriyi yükler.

### 5. Admin kullanıcısı oluştur
**Otomatik (tek komut):**
```bash
npm run setup:admin
```
> Şifre argüman olarak verilebilir: `npm run setup:admin -- mypassword123`
> Şifre verilmezse 16 karakterli güvenli random şifre üretilir.

**Manuel (Supabase Studio):**
1. http://localhost:54323 aç
2. **Authentication** → **Users** → **Add user**
3. Email: `admin@izgorenakademi.com`
4. Password: `password123` (veya istediğin şifre)
5. **Auto-confirm user** ✓
6. **Create user**

### 6. Development server'ı başlat
```bash
npm run dev
```

### 7. Tarayıcıda aç
- **Katılımcı testi**: http://localhost:5173/t/sample-token-123
- **Admin paneli**: http://localhost:5173/admin

---

## 📖 Kullanım Kılavuzu

### Katılımcı Olarak Test Etme

1. `http://localhost:5173/t/sample-token-123` aç
2. KVKK metnini oku, onay kutusunu işaretle, **"Başla"** butonuna bas
3. Ad soyad gir (zorunlu), pozisyon/departman opsiyonel, **"Devam Et"**
4. 30 soruyu cevapla (1: Kesinlikle Katılmıyorum - 5: Kesinlikle Katılıyorum)
   - İleri/Geri butonlarıyla dolaş
   - Progress bar ilerler
   - Tarayıcıyı kapatıp açarsan kaldığın yerden devam eder
5. Son soruda **"Tamamla"** → Teşekkür ekranı
6. İstersen **"Sonuçları Gör"** ile anlık skorunu gör

### Admin Olarak Yönetme

1. `http://localhost:5173/admin` aç
2. Email: `admin@izgorenakademi.com` / Password: `password123` ile giriş yap
3. **Dashboard**: Genel istatistikleri, grafikleri, son katılımcıları gör
4. **Katılımcılar**: Listele, ara, filtrele, sayfala → "Rapor" butonuyla bireysel rapora git
5. **Rapor**: Grafikler, güçlü/gelişim alanları, detay tablo → **Yazdır** (PDF kaydet)
6. **Link/QR**: 
   - Şirket ve Envanter seç
   - **"Oluştur"** → UUID token + 30 gün geçerli link + QR kod
   - QR kodunu SVG/PNG indir, linki kopyala, **"Test Et"** ile yeni sekmede aç
   - Alt tablodan mevcut atamaları gör, link kopyala
7. **Export**:
   - Envanter seç → **XLSX İndir** veya **CSV İndir**
   - "Ölçek detaylarını ekle" → normalize/ham/bant/yorum sütunları eklenir
   - **"Şirket Toplu Raporu"** → 2 sayfalık Excel (Detay + Özet)

---

## 🗄 Veritabanı Şeması

```
companies (şirketler)
inventories (envanterler) → company_id
scales (ölçekler) → inventory_id
questions (sorular) → scale_id, reverse_score boolean
score_bands (puan bantları) → scale_id, min/max, label, comment
assignments (atamalar) → company_id, inventory_id, token, expires_at
participants (katılımcılar) → assignment_id, full_name, consent_given
responses (cevaplar) → participant_id, question_id, value (1-5)
results (sonuçlar) → participant_id, scale_id, raw/normalized_score, band_label, band_comment
admin_profiles (admin profilleri) → user_id (Supabase Auth)
```

### RLS (Row Level Security)
- Katılımcı: Kendi verilerini okuyup yazabilir
- Admin: Service role key ile tam erişim (client-side, sadece local dev için)

---

## 🏗 Proje Yapısı

```
src/
├── components/
│   ├── admin/AdminLayout.tsx       # Admin sidebar, header, navigation
│   └── ui/                         # Button, Input, Card, ProgressBar, Checkbox, LikertScale
├── hooks/
│   ├── useInventory.ts             # Envanter/assignment yükleme
│   ├── useParticipant.ts           # Katılımcı state, localStorage, Supabase sync
│   ├── useAdminAuth.ts             # Admin login/logout, session persist
│   └── useParticipantReport.ts     # Rapor verisi çekme (admin client)
├── lib/
│   ├── supabase.ts                 # Anon client (katılımcı)
│   ├── supabaseAdmin.ts            # Service role client (admin) ⚠️
│   └── scoring.ts                  # Puanlama motoru
├── pages/
│   ├── participant/                # Welcome, InfoForm, Question, Complete
│   └── admin/                      # Login, Dashboard, Participants, ParticipantReport, LinkGenerator, Export
├── types/index.ts                  # TypeScript tipleri
├── App.tsx                         # Routes
├── main.tsx                        # Entry point
└── index.css                       # Global styles, theme, animations
```

---

## ⚠️ Güvenlik Uyarısı (ÖNEMLİ)

**`src/lib/supabaseAdmin.ts`** dosyasında **service role key** (admin yetkileri) client-side bundle'a dahil ediliyor:

```typescript
const supabaseServiceKey = import.meta.env.VITE_SUPABASE_SERVICE_ROLE_KEY || 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...'
```

Bu key ile:
- RLS politikaları bypass edilir
- Veritabanına tam erişim (okuma/yazma/silme) mümkündür
- **Sadece local development için kabul edilebilir**

### Production Deployment İçin Yapılacaklar
1. Ayrı backend API oluştur (Node.js/Go/Python)
2. Service role key'i sunucu environment variable'ına taşı
3. Frontend sadece user JWT (anon key) ile backend'e istek atar
4. Backend service role key ile Supabase'e erişir, frontend'e filtrelenmiş veri döner

---

## 📦 Production Build

```bash
npm run build
```
Çıktı: `dist/` klasörü (static dosyalar, PWA manifest, service worker)

Preview:
```bash
npm run preview
```

---

## 🐳 Supabase Komutları

| Komut | Açıklama |
|---|---|
| `supabase start` | Local stack başlat |
| `supabase stop` | Local stack durdur |
| `supabase status` | Servis durumları, URL'ler, key'ler |
| `supabase db reset` | Migration + seed yeniden uygula |
| `supabase migration new <ad>` | Yeni migration dosyası oluştur |
| `supabase db diff` | Şema değişikliklerini gör |

---

## 🔧 Sorun Giderme

### Port çakışması
```bash
# Supabase portları kullanımda ise
supabase stop
# Veya Docker Desktop'tan container'ları durdur
```

### Veritabanı sıfırlama
```bash
supabase db reset
```

### Node modules temizleme
```bash
rm -rf node_modules package-lock.json
npm install
```

### Build hatası (TypeScript)
```bash
npm run build
# Hataları oku, gerekirse tsconfig.json / tipi düzelt
```

---

## 📝 Lisans

MIT License - İzgören Akademi Bursa için geliştirilmiştir.

---

## 🤝 Katkı

1. Fork yap
2. Feature branch: `git checkout -b feature/yeni-ozellik`
3. Commit: `git commit -m 'feat: yeni özellik eklendi'`
4. Push: `git push origin feature/yeni-ozellik`
5. Pull Request aç

---

## 📞 İletişim

**Geliştirici**: Ali Turhan  
**Repo**: https://github.com/aliturhan0/izg-renakademi  
**Issues**: GitHub Issues üzerinden bildir