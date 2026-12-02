# İzgören Akademi Bursa - Proje Özeti

## Proje Tanımı
İzgören Akademi Bursa için dijital envanter/değerlendirme ve raporlama sistemi. İki kullanıcı tipi:
- **Katılımcı**: Login yok, QR/link ile erişim, 30 soruluk 5 ölçeklik Likert envanter
- **Admin**: Email/şifre ile giriş, dashboard, raporlar, export, link/QR üretici

## Teknoloji Yığını
- **Frontend**: React 18 + Vite + TypeScript + Tailwind CSS v3
- **Backend**: Supabase (PostgreSQL + Auth + RLS) - local Docker stack
- **Charts**: Recharts (BarChart, PieChart, RadarChart)
- **PDF**: @react-pdf/renderer (window.print fallback)
- **Excel**: xlsx (SheetJS)
- **QR**: qrcode.react
- **PWA**: vite-plugin-pwa + Workbox
- **Icons**: Canvas-generated PNG + SVG

## Veritabanı Şeması (11 Tablo)
- `companies` - Şirketler
- `inventories` - Envanterler (title, description, estimated_minutes, kvkk_text, question_count)
- `scales` - Ölçekler (name, order_index)
- `questions` - Sorular (text, type=likert, reverse_score, order_index, options_json)
- `score_bands` - Puan bantları (min_score, max_score, label, comment)
- `assignments` - Envanter atamaları (token, expires_at, status)
- `participants` - Katılımcılar (full_name, position, department, consent_given, completed_at)
- `responses` - Cevaplar (value 1-5)
- `results` - Hesaplanmış skorlar (raw_score, normalized_score 0-100, band_label, band_comment)
- `admin_profiles` - Admin profilleri (Supabase Auth user_id ile ilişkilendirilmiş)

## RLS Politikaları
- Participants: Kendi verilerini okuyup yazabilir
- Responses: Katılımcı kendi cevaplarını yazabilir
- Results: Katılımcı kendi sonuçlarını okuyabilir
- Admin: Supabase Auth ile giriş yapmış kullanıcı, `admin_profiles` tablosunda varsa tam erişim (RLS ile kontrol)

## Özellikler

### Aşama 2: Katılımcı Akışı
- Welcome: KVKK onayı, envanter bilgisi, başlat butonu
- InfoForm: Ad soyad (zorunlu), pozisyon/departman (opsiyonel)
- Question: Tek soru görünümü, progress bar, prev/next, auto-save (localStorage + Supabase)
- Complete: Teşekkür, opsiyonel sonuç gösterimi, results tablosuna kaydetme

### Aşama 3: Puanlama Motoru
- `calculateScores()`: Her ölçek için raw_score, normalize (0-100), band eşleşmesi
- Ters puanlı sorular: 6 - value
- `getStrengthsAndDevelopmentAreas()`: En yüksek/en düşük 3 ölçek
- `generateSummary()`: Metin özeti

### Aşama 4: Admin Paneli
- Auth: Email/şifre, Supabase Auth (user JWT), localStorage persist
- AdminLayout: Responsive sidebar, mobile overlay, user menu, logout
- Dashboard: 5 stat card, şirket/envanter dağılım (Pie/Bar), son 10 katılımcı
- Participants: Arama, filtre (şirket, envanter, durum, tarih), sayfalama (20/sayfa)
- **Companies CRUD**: Ekle, düzenle, sil, listeleme (admin/companies)
- **Inventories CRUD**: Ekle, düzenle, sil, listeleme + ölçek/soru/score_band detay görüntüleme (admin/inventories)
- **Raporlar (admin/reports)**: Şirket/envanter filtre, özet kartlar (toplam, tamamlayan, ort. tamamlanma %, envanter sayısı), tamamlanma oranı çubuk grafiği, ölçek ortalamaları (0-100) çubuk grafiği, detaylı tablo

### Aşama 5: Bireysel Rapor
- BarChart: Ölçek puanları (0-100, dikey)
- RadarChart: Profil grafiği
- Güçlü yönler / Gelişim alanları kartları (band_comment ile)
- Detaylı tablo: ham/max/normalize, bant, yorum
- PDF/Yazdır butonu (window.print)

### Aşama 6: Link/QR Üretici
- Şirket + Envanter seç → UUID token + 30 gün geçerli link
- QR kod (qrcode.react SVG), kopyalama, PNG indirme, test etme
- Mevcut atamalar tablosu: token, durum, süre, link kopyala

### Aşama C: Link Yönetimi (Aşama 6 genişletmesi)
- Link pasife alma / aktif etme (status: active/expired toggle)
- Katılımcı limiti (max_participants: integer, opsiyonel)
- Süre uzatma / değiştirme (expires_at: datetime-local input)
- Sonuç gösterme açık/kapalı (show_results: boolean checkbox)
- Migration 003_link_management.sql ile DB şeması güncellendi
- date-fns + Türkçe locale ile tarih formatlama

### Aşama D: Rapor Kalitesi
- @media print CSS: sayfa kenar boşlukları (2cm), tablo başlıkları tekrar, buton/nav gizleme
- Yazdırma butonu (window.print) + printMode state
- no-print class ile UI elemanları yazdırılmada gizleniyor
- Boş veri durumu: chart yerine bilgi mesajı (İzgören Akademi ikonu + "Henüz veri yok")
- Hata durumu: hata ikonu + "Rapor Bulunamadı" + "Katılımcılara Dön" linki
- Chart render fix: print modunda window.resize event tetikleniyor
- PDF footer: tarih + İzgören Akademi branding

### Aşama 7: Excel/CSV Export
- Envanter seç → XLSX/CSV indir
- Ölçek detayları opsiyonel (normalize, ham, bant, yorum sütunları)
- Önizleme tablosu (ilk 10 kayıt)
- Şirket toplu raporu: Detaylı veri sayfası + Özet sayfası (ortalama puanlar, tamamlanma oranı)

### Aşama 8: PWA
- vite-plugin-pwa (autoUpdate)
- Manifest: name, icons, theme_color, display=standalone
- 8 icon boyutu (72-512px) canvas ile oluşturuldu
- index.html: manifest, apple-touch-icon, theme-color, SW registration
- Workbox: JS/CSS/asset precache, Google Fonts runtime cache

### Aşama 9: Görsel Cilalama
- CSS değişkenleri ile tema (light/dark) - smooth transitions
- Tailwind config: border-hover, border-dark-hover
- Card/Button/Input: hover, active, focus states, micro-animations
- Global animations: fadeIn, slideUp, slideDown, scaleIn, shimmer
- Stagger delays (stagger-1..6)
- Scrollbar, focus-visible, selection, print styles
- Skeleton loading components

### Güvenlik Düzeltmesi: service_role key client'tan kaldırıldı
- `src/lib/supabaseAdmin.ts` silindi
- Admin auth artık normal Supabase Auth kullanıyor (email/şifre, user JWT)
- Admin yetkisi RLS politikalarıyla `admin_profiles` tablosu üzerinden kontrol ediliyor
- Tüm admin sayfaları/hook'lar `supabase` (anon key + user JWT) clientını kullanıyor
- Tarayıcı bundle'ında artık service_role key yok

### Aşama A: Doğrulama - Testler
- **Birim testler** (`src/lib/scoring.test.ts`): 9 test, 9/9 passed
  - `calculateScores`: reverse scoring, normalize 0-100, band matching, partial completion
  - `getStrengthsAndDevelopmentAreas`: strengths descending (>=66), development areas ascending (<=33)
  - `generateSummary`: Turkish summary text
- **Uçtan uca entegrasyon testi** (`test-e2e.js`): 4 katılımcı test (2 envanter × 2 kullanıcı)
  - Flow: assignment fetch → inventory/scales/questions/bands → create participant → responses (30/18) → calculate & save results → SECURITY DEFINER RPC completes participant
  - Multi-use assignment: `is_single_use=false` → assignment stays `active` after completion → multiple participants succeed on same link
  - Test data cleanup: `E2E Test User 1/2/3/4` records deleted after test
  - Inventory 1 (ÖRNEK): 30 questions, 5 scales, token: sample-token-123
  - Inventory 2 (Liderlik): 18 questions, 3 scales, token: test-token-456
- **Migration `002_anon_participant_flow.sql`**: anon RLS policies for participant flow + SECURITY DEFINER function `complete_participant_and_maybe_close_assignment(uuid, uuid)`
- Frontend `useParticipant.ts` now calls RPC instead of direct PATCH to assignments
- Verified with `npx supabase db reset` → clean schema → all tests pass

## Kurulum ve Çalıştırma

```bash
# Supabase local stack başlat
supabase start

# Bağımlılıkları kur
npm install

# Development server
npm run dev

# Production build
npm run build

# Preview production build
npm run preview
```

## Test Kullanıcıları
- **Admin**: admin@izgorenakademi.com / password123 (Supabase Auth'da oluşturulmalı)
- **Test Link 1**: http://localhost:5173/t/sample-token-123 (ÖRNEK envanter, 30 soru, 5 ölçek)
- **Test Link 2**: http://localhost:5173/t/test-token-456 (Liderlik envanteri, 18 soru, 3 ölçek)

## Portlar
- Frontend: http://localhost:5173
- Supabase Studio: http://localhost:54323
- Supabase API: http://localhost:54321
- PostgreSQL: localhost:54322

## Bilinen Sorunlar / Kısıtlamalar

### 1. ~~Service Role Key Client-Side (GÜVENLİK RİSKİ)~~ **DÜZELTİLDİ**
~~**Dosya**: `src/lib/supabaseAdmin.ts`~~
~~**Sorun**: Service role key (admin yetkileri) Vite build ile tarayıcı bundle'ına giriyor.~~
**Durum**: `src/lib/supabaseAdmin.ts` silindi. Admin yetkisi RLS ile `admin_profiles` tablosu üzerinden yönetiliyor. Client bundle'ında service_role key yok.

### 2. score_bands Seed Duplicate
`gen_random_uuid()` kullanıldığı için seed tekrar çalıştırınca çiftlenir. `ON CONFLICT DO NOTHING` id ile çalışmaz. Acceptable.

### 3. seed.sql Yazım Hataları Düzeltildi
'amete' -> 'amaca' (Liderlik envanteri, soru 3), 'şüduyorum' -> 'şüphe duyuyorum' (Liderlik envanteri, soru 18). `npx supabase db reset` ile doğrulandı.

### 4. Chunk Boyutu >500KB
Code-splitting (dynamic import) ile iyileştirilebilir. Şu an tüm admin sayfaları tek chunk'ta.

### 4. Tailwind v4 Uyumsuzluk
PostCSS plugin sorunlu, v3 kullanılıyor.

### 5. Supabase Servisleri
Auth, Realtime, Storage durduruldu (hafifletmek için). Sadece PostgreSQL + PostgREST + Kong çalışıyor.

## Production Deployment Checklist
- [x] Service role key client'tan kaldırıldı (RLS ile yönetiliyor)
- [ ] Supabase production project oluşturulmalı
- [ ] Environment variables (.env) güvenli şekilde yönetilmeli
- [ ] HTTPS zorunlu
- [ ] CORS ayarları production domain'e sınırlı olmalı
- [ ] Database backup stratejisi
- [ ] Monitoring/logging
- [ ] Code-splitting ile chunk boyutları küçültülmeli

## Dosya Yapısı (Önemli)
```
src/
├── components/
│   ├── admin/AdminLayout.tsx
│   └── ui/ (Button, Input, Card, ProgressBar, Checkbox, LikertScale)
├── hooks/
│   ├── useInventory.ts
│   ├── useParticipant.ts
│   ├── useAdminAuth.ts
│   └── useParticipantReport.ts
├── lib/
│   ├── supabase.ts (anon key + user JWT)
│   └── scoring.ts
├── pages/
│   ├── participant/ (Welcome, InfoForm, Question, Complete)
│   └── admin/ (Login, Dashboard, Participants, ParticipantReport, LinkGenerator, Export, Import, Reports, Companies, Inventories)
├── types/index.ts
├── App.tsx
├── main.tsx
└── index.css
```

## Git Commit Geçmişi
- Initial: DB schema, seed, participant flow
- Phase 3: Scoring engine
- Phase 4: Admin panel (auth, dashboard, participants)
- Phase 5: Individual report (charts, PDF)
- Phase 6: Link/QR generator
- Phase 7: Excel/CSV export, company report
- Phase 8: PWA (vite-plugin-pwa, manifest, SW)
- Phase 9: Visual polish (animations, dark mode, transitions)
- Security Fix: service_role key removed from client, RLS-based admin auth
- Aşama A: Vitest unit tests (9/9) + E2E integration test (4 users, 2 inventories, multi-use link)
- Aşama B (kısmi): Companies CRUD + Inventories CRUD
- Import.tsx build fix: type errors resolved (ImportRow interface updated)
- Reports page: /admin/reports with charts, summary cards, detailed table
- seed.sql typos fixed: 'amete'->'amaca', 'şüduyorum'->'şüphe duyuyorum'
- Aşama C: Link Yönetimi - pasif/aktif, max_participants, expires_at, show_results (migration 003)
- Aşama D: Rapor Kalitesi - @media print, printMode, no-print, boş/hata ekranları, chart resize
- Aşama E: Güvenlik Sertleştirme - RequireAdmin rota koruması, anon RLS token-gated, 3 RPC fonksiyonu (get_participant_flow_by_token, create_participant_with_token, save_responses_and_complete)
- Question.tsx hook order fix: all hooks before early returns (render error fixed)
- useParticipant.ts: saveResponsesAndComplete hook for atomic RPC completion
- Complete.tsx: uses save_responses_and_complete RPC for atomic responses+results+completion
- InfoForm.tsx: createParticipant now passes token for RPC
- 004_security_hardening.sql cleaned: duplicate policies removed, authenticated admin SELECT policies added, admin_profiles authenticated_read_own_admin_profile policy added, all SECURITY DEFINER functions have SET search_path = public

---
*Proje local development ve production için güvenli hale getirildi. service_role key client-side'dan tamamen kaldırıldı.*