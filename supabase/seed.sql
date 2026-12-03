-- İzgören Akademi Bursa - Sample Data (ÖRNEK envanter)

-- Sample Company
INSERT INTO companies (id, name) VALUES
('11111111-1111-1111-1111-111111111111', 'İzgören Akademi Bursa')
ON CONFLICT (id) DO NOTHING;

-- Sample Inventory (ÖRNEK)
INSERT INTO inventories (id, company_id, title, description, estimated_minutes, kvkk_text, show_results_default, is_single_use, is_sample) VALUES
('22222222-2222-2222-2222-222222222222', '11111111-1111-1111-1111-111111111111',
 'Kişilik ve Yetenek Envanteri - ÖRNEK',
 'Bu envanter 5 boyutta kişilik ve yetenek profilerinizi ortaya koyar. Doğru/yanlış cevap yoktur, kendinizi en iyi tanıyan seçeneği işaretleyin.',
 20,
 'Kişisel verileriniz KVKK kapsamında işlenecek, sadece yetkili yöneticiler görebilecektir. Verileriniz analitik raporlama için kullanılacaktır.',
 FALSE, TRUE, TRUE)
ON CONFLICT (id) DO NOTHING;

-- 5 Scales
INSERT INTO scales (id, inventory_id, name, order_index) VALUES
('33333333-3333-3333-3333-333333333331', '22222222-2222-2222-2222-222222222222', 'Dışadönüklük', 1),
('33333333-3333-3333-3333-333333333332', '22222222-2222-2222-2222-222222222222', 'Uyumluluk', 2),
('33333333-3333-3333-3333-333333333333', '22222222-2222-2222-2222-222222222222', 'Sorumluluk', 3),
('33333333-3333-3333-3333-333333333334', '22222222-2222-2222-2222-222222222222', 'Duygusal Denge', 4),
('33333333-3333-3333-3333-333333333335', '22222222-2222-2222-2222-222222222222', 'Açıklık', 5)
ON CONFLICT (id) DO NOTHING;

-- 30 Questions (6 per scale) - Likert 1-5
-- Scale 1: Dışadönüklük (6 questions, Q3 reverse)
INSERT INTO questions (id, scale_id, text, type, reverse_score, order_index) VALUES
('44444444-4444-4444-4444-444444444401', '33333333-3333-3333-3333-333333333331', 'Yeni insanlarla tanışmaktan keyif alırım', 'likert', FALSE, 1),
('44444444-4444-4444-4444-444444444402', '33333333-3333-3333-3333-333333333331', 'Grup ortamlarında sesimi çıkarmakta zorlanmam', 'likert', FALSE, 2),
('44444444-4444-4444-4444-444444444403', '33333333-3333-3333-3333-333333333331', 'Sosyal etkinliklerden yorulurum', 'likert', TRUE, 3),
('44444444-4444-4444-4444-444444444404', '33333333-3333-3333-3333-333333333331', 'Kalabalık ortamlarda enerjik hissedermim', 'likert', FALSE, 4),
('44444444-4444-4444-4444-444444444405', '33333333-3333-3333-3333-333333333331', 'İlk karşılaşmada insanları rahatlatırım', 'likert', FALSE, 5),
('44444444-4444-4444-4444-444444444406', '33333333-3333-3333-3333-333333333331', 'Tek başıma zaman geçirmeyi tercih ederim', 'likert', TRUE, 6)
ON CONFLICT (id) DO NOTHING;

-- Scale 2: Uyumluluk (6 questions, Q2, Q5 reverse)
INSERT INTO questions (id, scale_id, text, type, reverse_score, order_index) VALUES
('44444444-4444-4444-4444-444444444407', '33333333-3333-3333-3333-333333333332', 'Başkalarının ihtiyaçlarını önemslerim', 'likert', FALSE, 7),
('44444444-4444-4444-4444-444444444408', '33333333-3333-3333-3333-333333333332', 'Kendimi başkalarından üstün görürüm', 'likert', TRUE, 8),
('44444444-4444-4444-4444-444444444409', '33333333-3333-3333-3333-333333333332', 'İş birliği yapmaktan keyif alırım', 'likert', FALSE, 9),
('44444444-4444-4444-4444-444444444410', '33333333-3333-3333-3333-333333333332', 'Başkalarına karşı anlayışlıyım', 'likert', FALSE, 10),
('44444444-4444-4444-4444-444444444411', '33333333-3333-3333-3333-333333333332', 'Eleştiriye kapalıyım', 'likert', TRUE, 11),
('44444444-4444-4444-4444-444444444412', '33333333-3333-3333-3333-333333333332', 'Takım başarısı bireysel başarıdan önemli', 'likert', FALSE, 12)
ON CONFLICT (id) DO NOTHING;

-- Scale 3: Sorumluluk (6 questions, Q4 reverse)
INSERT INTO questions (id, scale_id, text, type, reverse_score, order_index) VALUES
('44444444-4444-4444-4444-444444444413', '33333333-3333-3333-3333-333333333333', 'Görevlerimi zamanında tamamlarım', 'likert', FALSE, 13),
('44444444-4444-4444-4444-444444444414', '33333333-3333-3333-3333-333333333333', 'Detaylara dikkat ederim', 'likert', FALSE, 14),
('44444444-4444-4444-4444-444444444415', '33333333-3333-3333-3333-333333333333', 'Planlı ve düzenli çalışırım', 'likert', FALSE, 15),
('44444444-4444-4444-4444-444444444416', '33333333-3333-3333-3333-333333333333', 'Son dakikaya kadar erteleyirim', 'likert', TRUE, 16),
('44444444-4444-4444-4444-444444444417', '33333333-3333-3333-3333-333333333333', 'Sözümününü tutarım', 'likert', FALSE, 17),
('44444444-4444-4444-4444-444444444418', '33333333-3333-3333-3333-333333333333', 'Standartlarım yüksektir', 'likert', FALSE, 18)
ON CONFLICT (id) DO NOTHING;

-- Scale 4: Duygusal Denge (6 questions, Q1, Q3, Q6 reverse)
INSERT INTO questions (id, scale_id, text, type, reverse_score, order_index) VALUES
('44444444-4444-4444-4444-444444444419', '33333333-3333-3333-3333-333333333334', 'Stresli durumlarda sakin kalırım', 'likert', FALSE, 19),
('44444444-4444-4444-4444-444444444420', '33333333-3333-3333-3333-333333333334', 'Kendimi kaygılı hissedermim', 'likert', TRUE, 20),
('44444444-4444-4444-4444-444444444421', '33333333-3333-3333-3333-333333333334', 'Duygusal dalgalanmalar yaşarım', 'likert', TRUE, 21),
('44444444-4444-4444-4444-444444444422', '33333333-3333-3333-3333-333333333334', 'Zorlukları aşabilirime inanırım', 'likert', FALSE, 22),
('44444444-4444-4444-4444-444444444423', '33333333-3333-3333-3333-333333333334', 'Huzurluyum ve mutluyum', 'likert', FALSE, 23),
('44444444-4444-4444-4444-444444444424', '33333333-3333-3333-3333-333333333334', 'Kendimi yetersiz hissederim', 'likert', TRUE, 24)
ON CONFLICT (id) DO NOTHING;

-- Scale 5: Açıklık (6 questions, Q2, Q5 reverse)
INSERT INTO questions (id, scale_id, text, type, reverse_score, order_index) VALUES
('44444444-4444-4444-4444-444444444425', '33333333-3333-3333-3333-333333333335', 'Yeni fikirlere açıklığım', 'likert', FALSE, 25),
('44444444-4444-4444-4444-444444444426', '33333333-3333-3333-3333-333333333335', 'Değişiklikten kaçınırım', 'likert', TRUE, 26),
('44444444-4444-4444-4444-444444444427', '33333333-3333-3333-3333-333333333335', 'Sanat ve estetiği takdir ederim', 'likert', FALSE, 27),
('44444444-4444-4444-4444-444444444428', '33333333-3333-3333-3333-333333333335', 'Farklı bakış açılarını değerlendiririm', 'likert', FALSE, 28),
('44444444-4444-4444-4444-444444444429', '33333333-3333-3333-3333-333333333335', 'Rutine bağlıyım', 'likert', TRUE, 29),
('44444444-4444-4444-4444-444444444430', '33333333-3333-3333-3333-333333333335', 'Yaratıcı çözümler üretirim', 'likert', FALSE, 30)
ON CONFLICT (id) DO NOTHING;

-- Score Bands for each scale (raw score ranges: 6-30)
-- Dışadönüklük
INSERT INTO score_bands (id, scale_id, min_score, max_score, label, comment) VALUES
(gen_random_uuid(), '33333333-3333-3333-3333-333333333331', 6, 12, 'Düşük', 'Daha içe kapanık, yalnız zaman geçirmeyi tercih eden bir yapınız var. Küçük gruplarda daha rahat hissedersiniz.'),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333331', 13, 18, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.'),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333331', 19, 30, 'Yüksek', 'Çok sosyal, enerjik ve dışa dönüksünüz. Yeni insanlarla tanışmaktan ve grup ortamlarında ön plana çıkmaktan keyif alırsınız.'),
-- Uyumluluk
(gen_random_uuid(), '33333333-3333-3333-3333-333333333332', 6, 12, 'Düşük', 'Kendi hedeflerinizi başkalarının üzerinde tutarsınız, rekabetçi ve eleştirici olabilirsiniz.'),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333332', 13, 18, 'Orta', 'İş birliği ve bireysel başarı arasında denge kurarsınız. Gerektiğinde uyum sağlarsınız.'),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333332', 19, 30, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.'),
-- Sorumluluk
(gen_random_uuid(), '33333333-3333-3333-3333-333333333333', 6, 12, 'Düşük', 'Planlama ve düzen zorlanır, son dakikaya bırakma eğiliminiz olabilir.'),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333333', 13, 18, 'Orta', 'Genel hatlarıyla sorumluluklarınızı yerine getirirsiniz, detaylarda bazen eksik kalabilir.'),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333333', 19, 30, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.'),
-- Duygusal Denge
(gen_random_uuid(), '33333333-3333-3333-3333-333333333334', 6, 12, 'Düşük', 'Stres altındayken sakin kalmak zorlaşabilir, duygusal dalgalanmalar sık yaşanabilir.'),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333334', 13, 18, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.'),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333334', 19, 30, 'Yüksek', 'Çok sakin, dayanıklı ve olumlu bakış açılı bir yapınız vardır. Zorlukları başarıyla yönetirsiniz.'),
-- Açıklık
(gen_random_uuid(), '33333333-3333-3333-3333-333333333335', 6, 12, 'Düşük', 'Geleneksel yöntemleri tercih edersiniz, değişime ve yeniliğe karşı daha kapalı olabilirsiniz.'),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333335', 13, 18, 'Orta', 'Yeni fikirlere açıksınız ancak pratiklik de ön plandadır. Dengeli bir yaklaşımınız vardır.'),
(gen_random_uuid(), '33333333-3333-3333-3333-333333333335', 19, 30, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.')
ON CONFLICT DO NOTHING;

-- Sample Assignment (token: sample-token-123)
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('55555555-5555-5555-5555-555555555555', '22222222-2222-2222-2222-222222222222', '11111111-1111-1111-1111-111111111111', 'sample-token-123', 'active')
ON CONFLICT (id) DO NOTHING;

-- =============================================================================
-- SECOND SAMPLE INVENTORY: Liderlik Yeterlilik Envanteri (3 scales, 18 questions)
-- =============================================================================

-- Sample Inventory 2 (Liderlik)
INSERT INTO inventories (id, company_id, title, description, estimated_minutes, kvkk_text, show_results_default, is_single_use, is_sample) VALUES
('66666666-6666-6666-6666-666666666666', '11111111-1111-1111-1111-111111111111',
 'Liderlik Yeterlilik Envanteri - ÖRNEK 2',
 'Bu envanter 3 boyutta liderlik yeterliliklerinizi ölçer: Vizyoner Liderlik, Etkileşim Becerileri, Karar Verme. Her boyut 6 sorudan oluşur.',
 15,
 'Kişisel verileriniz KVKK kapsamında işlenecek, sadece yetkili yöneticiler görebilecektir.',
 TRUE, TRUE, TRUE)
ON CONFLICT (id) DO NOTHING;

-- 3 Scales for Inventory 2
INSERT INTO scales (id, inventory_id, name, order_index) VALUES
('77777777-7777-7777-7777-777777777771', '66666666-6666-6666-6666-666666666666', 'Vizyoner Liderlik', 1),
('77777777-7777-7777-7777-777777777772', '66666666-6666-6666-6666-666666666666', 'Etkileşim Becerileri', 2),
('77777777-7777-7777-7777-777777777773', '66666666-6666-6666-6666-666666666666', 'Karar Verme', 3)
ON CONFLICT (id) DO NOTHING;

-- 18 Questions (6 per scale) - Likert 1-5
-- Scale 1: Vizyoner Liderlik (6 questions, Q2, Q4, Q6 reverse)
INSERT INTO questions (id, scale_id, text, type, reverse_score, order_index) VALUES
('88888888-8888-8888-8888-888888888801', '77777777-7777-7777-7777-777777777771', 'Gelecek için ilham verici bir vizyon çizerim', 'likert', FALSE, 1),
('88888888-8888-8888-8888-888888888802', '77777777-7777-7777-7777-777777777771', 'Günlük işler beni uzun vadeli hedeflerden uzaklaştırır', 'likert', TRUE, 2),
('88888888-8888-8888-8888-888888888803', '77777777-7777-7777-7777-777777777771', 'Takımımı ortak bir amaca doğru yönlendiririm', 'likert', FALSE, 3),
('88888888-8888-8888-8888-888888888804', '77777777-7777-7777-7777-777777777771', 'Değişimden ziyade statükoyu korumayı tercih ederim', 'likert', TRUE, 4),
('88888888-8888-8888-8888-888888888805', '77777777-7777-7777-7777-777777777771', 'Yeni fırsatları erken fark ederim', 'likert', FALSE, 5),
('88888888-8888-8888-8888-888888888806', '77777777-7777-7777-7777-777777777771', 'Risk almak beni rahatsız eder', 'likert', TRUE, 6)
ON CONFLICT (id) DO NOTHING;

-- Scale 2: Etkileşim Becerileri (6 questions, Q1, Q3, Q5 reverse)
INSERT INTO questions (id, scale_id, text, type, reverse_score, order_index) VALUES
('88888888-8888-8888-8888-888888888807', '77777777-7777-7777-7777-777777777772', 'Dinlerken aklımda cevap hazırlarım', 'likert', TRUE, 7),
('88888888-8888-8888-8888-888888888808', '77777777-7777-7777-7777-777777777772', 'Takım arkadaşlarımın duygularını anlarım', 'likert', FALSE, 8),
('88888888-8888-8888-8888-888888888809', '77777777-7777-7777-7777-777777777772', 'Kendimi ifade ederken diğerleri keserim', 'likert', TRUE, 9),
('88888888-8888-8888-8888-888888888810', '77777777-7777-7777-7777-777777777772', 'Farklı görüşlere saygı duyarım', 'likert', FALSE, 10),
('88888888-8888-8888-8888-888888888811', '77777777-7777-7777-7777-777777777772', 'Geri bildirim almak beni sinirlendirir', 'likert', TRUE, 11),
('88888888-8888-8888-8888-888888888812', '77777777-7777-7777-7777-777777777772', 'İletişimde açık ve şeffafım', 'likert', FALSE, 12)
ON CONFLICT (id) DO NOTHING;

-- Scale 3: Karar Verme (6 questions, Q2, Q6 reverse)
INSERT INTO questions (id, scale_id, text, type, reverse_score, order_index) VALUES
('88888888-8888-8888-8888-888888888813', '77777777-7777-7777-7777-777777777773', 'Veriler ışığında hızlı karar veririm', 'likert', FALSE, 13),
('88888888-8888-8888-8888-888888888814', '77777777-7777-7777-7777-777777777773', 'Karar vermekte zorlanırım', 'likert', TRUE, 14),
('88888888-8888-8888-8888-888888888815', '77777777-7777-7777-7777-777777777773', 'Alternatifleri sistematik değerlendiririm', 'likert', FALSE, 15),
('88888888-8888-8888-8888-888888888816', '77777777-7777-7777-7777-777777777773', 'Hatalarımından ders alırım', 'likert', FALSE, 16),
('88888888-8888-8888-8888-888888888817', '77777777-7777-7777-7777-777777777773', 'Belirsizlik ortamında rahatım', 'likert', FALSE, 17),
('88888888-8888-8888-8888-888888888818', '77777777-7777-7777-7777-777777777773', 'Kendimden şüphe duyuyorum', 'likert', TRUE, 18)
ON CONFLICT (id) DO NOTHING;

-- Score Bands for Inventory 2 (raw score ranges: 6-30 per scale)
-- Vizyoner Liderlik
INSERT INTO score_bands (id, scale_id, min_score, max_score, label, comment) VALUES
(gen_random_uuid(), '77777777-7777-7777-7777-777777777771', 6, 12, 'Gelişim Alanı', 'Vizyon oluşturma ve stratejik düşünme becerileriniz geliştirilmeye açıktır. Günlük operasyonel işler sizi uzun vadeli hedeflerden uzaklaştırabiliyor.'),
(gen_random_uuid(), '77777777-7777-7777-7777-777777777771', 13, 18, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.'),
(gen_random_uuid(), '77777777-7777-7777-7777-777777777771', 19, 30, 'Güçlü', 'İlham verici bir vizyon çizer, değişimi kucaklar ve riskleri yöneterek fırsatları değerlendirirsiniz. Takımınızı geleceğe taşırsınız.'),
-- Etkileşim Becerileri
(gen_random_uuid(), '77777777-7777-7777-7777-777777777772', 6, 12, 'Gelişim Alanı', 'Dinleme, empati ve iletişim becerileriniz güçlendirilebilir. Farklı görüşlere daha açık ve geri bildirime daha alıcı olmanız faydalı olacaktır.'),
(gen_random_uuid(), '77777777-7777-7777-7777-777777777772', 13, 18, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.'),
(gen_random_uuid(), '77777777-7777-7777-7777-777777777772', 19, 30, 'Güçlü', 'Mükemmel bir dinleyici ve iletişimcisiniz. Empati yeteneğiniz güçlüdür, farklı görüşleri değerlendirir ve açık/şeffaf iletişim kurarsınız.'),
-- Karar Verme
(gen_random_uuid(), '77777777-7777-7777-7777-777777777773', 6, 12, 'Gelişim Alanı', 'Karar verme süreciniz belirsizlik ve tereddüt içeriyor. Veriye dayalı analiz ve risk kabulü konusunda kendinizi geliştirebilirsiniz.'),
(gen_random_uuid(), '77777777-7777-7777-7777-777777777773', 13, 18, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.'),
(gen_random_uuid(), '77777777-7777-7777-7777-777777777773', 19, 30, 'Güçlü', 'Hızlı, veri odaklı ve sistematik kararlar alırsınız. Belirsizliği yönetir, riskleri kabul eder ve hatalarınızdan sürekli öğrenirsiniz.')

ON CONFLICT DO NOTHING;

-- Second Sample Assignment (token: test-token-456)
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('99999999-9999-9999-9999-999999999999', '66666666-6666-6666-6666-666666666666', '11111111-1111-1111-1111-111111111111', 'test-token-456', 'active')
ON CONFLICT (id) DO NOTHING;

-- Admin profile for admin@izgorenakademi.com
-- This will be linked when the user signs up via Supabase Auth
-- The admin user must be created in Supabase Auth first (email: admin@izgorenakademi.com, password: password123)
-- Then this profile row will be created/updated on next seed run
INSERT INTO admin_profiles (id, email, full_name)
SELECT id, email, 'Admin Kullanıcı'
FROM auth.users
WHERE email = 'admin@izgorenakademi.com'
ON CONFLICT (id) DO NOTHING;

-- İzgören Akademi Bursa - Generated Test Data
-- Generated at: 2026-12-03T17:33:53.668177

-- Companies (5 Turkish corporate companies)
INSERT INTO companies (id, name) VALUES
('f998450b-7771-406e-91fc-d3fb7b54af2d', 'Akdeniz Teknoloji A.Ş.')
ON CONFLICT (id) DO NOTHING;

INSERT INTO companies (id, name) VALUES
('c719f02c-dc50-48ad-a3e8-1b439f2d22b3', 'Ege Lojistik San. Tic. Ltd. Şti.')
ON CONFLICT (id) DO NOTHING;

INSERT INTO companies (id, name) VALUES
('ef5b71c0-0168-49c3-958c-ae97665d8a70', 'Karadeniz Enerji Üretim A.Ş.')
ON CONFLICT (id) DO NOTHING;

INSERT INTO companies (id, name) VALUES
('16b43157-bff2-44c0-81aa-4ac601f64de4', 'Marmara Finansal Hizmetler A.Ş.')
ON CONFLICT (id) DO NOTHING;

INSERT INTO companies (id, name) VALUES
('49448ecc-45a5-4e97-b922-c51256d30e31', 'İç Anadolu Otomotiv Sanayi A.Ş.')
ON CONFLICT (id) DO NOTHING;

-- Assignments (linking companies to inventories)
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('04599b32-2128-408e-bbfb-17f7faaca2b9', '22222222-2222-2222-2222-222222222222', 'f998450b-7771-406e-91fc-d3fb7b54af2d', '70d3a113-3b03d78e', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('e7b842ee-2866-4f4d-88de-fd5a3cde61ba', '66666666-6666-6666-6666-666666666666', 'f998450b-7771-406e-91fc-d3fb7b54af2d', 'eb1815ed-0dbba9d4', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('1e032b3d-21de-4485-beb4-798226f393b6', '22222222-2222-2222-2222-222222222222', 'c719f02c-dc50-48ad-a3e8-1b439f2d22b3', '7359100c-b9d14d32', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('681c0639-f827-47d9-b8ba-aa4508a5dbff', '66666666-6666-6666-6666-666666666666', 'c719f02c-dc50-48ad-a3e8-1b439f2d22b3', '64226328-01590e1c', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('09033fdd-e247-40f2-8e58-890545c0d2be', '22222222-2222-2222-2222-222222222222', 'ef5b71c0-0168-49c3-958c-ae97665d8a70', '98752cbe-3fa524ba', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('0307a287-21c0-4c6e-8485-f4371acac1a1', '66666666-6666-6666-6666-666666666666', 'ef5b71c0-0168-49c3-958c-ae97665d8a70', 'f7e0c3fe-5d3d35fd', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('3a72f5d2-ccd5-4617-9979-c50b29747429', '22222222-2222-2222-2222-222222222222', '16b43157-bff2-44c0-81aa-4ac601f64de4', '1dedd778-4fae6456', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('27233ac0-f802-4de5-afec-37d384bd8fb6', '66666666-6666-6666-6666-666666666666', '16b43157-bff2-44c0-81aa-4ac601f64de4', '8a1bf85f-dfe460f2', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('dad3c8e6-d443-4004-b691-60c72863522b', '22222222-2222-2222-2222-222222222222', '49448ecc-45a5-4e97-b922-c51256d30e31', '240e9389-4e5c4315', 'active')
ON CONFLICT (id) DO NOTHING;

INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('08cf11f5-eb72-477a-8b70-fb4e3483f2cf', '66666666-6666-6666-6666-666666666666', '49448ecc-45a5-4e97-b922-c51256d30e31', 'd6c72595-77c3cd05', 'active')
ON CONFLICT (id) DO NOTHING;

-- Participants (50 total: 12+11+10+9+8 distribution)
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '04599b32-2128-408e-bbfb-17f7faaca2b9', 'Selin Yılmaz', 'Ağ Mühendisi', 'İş Analizi', TRUE, '2026-11-29T03:36:53.586152', '2026-11-29T04:13:53.586152', '2026-11-29T03:36:53.586152')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', 'e7b842ee-2866-4f4d-88de-fd5a3cde61ba', 'Berna Öztürk', 'Veri Bilimci', 'Frontend', TRUE, '2026-11-23T23:34:53.586416', '2026-11-24T00:08:53.586416', '2026-11-23T23:34:53.586416')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '04599b32-2128-408e-bbfb-17f7faaca2b9', 'Deniz Çetin', 'İK Uzmanı', 'Kalite Güvence', TRUE, '2026-11-23T18:00:53.586549', '2026-11-23T18:17:53.586549', '2026-11-23T18:00:53.586549')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('ede5b0fe-e8d4-423c-8638-1ba20051da4c', 'e7b842ee-2866-4f4d-88de-fd5a3cde61ba', 'Ömer Aslan', 'Engineering Manager', 'Veri', TRUE, '2026-12-03T04:18:53.586763', NULL, '2026-12-03T04:18:53.586763')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('6acad36e-272f-44f4-947b-3492efa74191', '04599b32-2128-408e-bbfb-17f7faaca2b9', 'Seda Bulut', 'Mali Müşavir', 'Teknoloji', TRUE, '2026-11-22T12:56:53.586770', NULL, '2026-11-22T12:56:53.586770')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', 'e7b842ee-2866-4f4d-88de-fd5a3cde61ba', 'Yağmur Aksoy', 'Hukuk Danışmanı', 'Operasyon', TRUE, '2026-11-27T12:14:53.586777', '2026-11-27T12:41:53.586777', '2026-11-27T12:14:53.586777')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '04599b32-2128-408e-bbfb-17f7faaca2b9', 'Aslı Kurt', 'İK Uzmanı', 'Ağ', TRUE, '2026-11-29T13:30:53.586910', '2026-11-29T14:05:53.586910', '2026-11-29T13:30:53.586910')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', 'e7b842ee-2866-4f4d-88de-fd5a3cde61ba', 'Hüseyin Kurt', 'Frontend Geliştirici', 'Backend', TRUE, '2026-11-24T17:15:53.587133', '2026-11-24T17:54:53.587133', '2026-11-24T17:15:53.587133')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('b5a25239-a8de-4614-b1bc-7a48c08b5958', '04599b32-2128-408e-bbfb-17f7faaca2b9', 'Nazlı Yıldız', 'DevOps Mühendisi', 'Mobil', TRUE, '2026-11-27T08:41:53.587271', NULL, '2026-11-27T08:41:53.587271')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', 'e7b842ee-2866-4f4d-88de-fd5a3cde61ba', 'Osman Şahin', 'Mali Müşavir', 'Satış', TRUE, '2026-11-28T07:58:53.587279', '2026-11-28T08:19:53.587279', '2026-11-28T07:58:53.587279')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '04599b32-2128-408e-bbfb-17f7faaca2b9', 'Tolga Tekin', 'Hukuk Danışmanı', 'Yönetim', TRUE, '2026-11-29T16:15:53.587416', '2026-11-29T16:38:53.587416', '2026-11-29T16:15:53.587416')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', 'e7b842ee-2866-4f4d-88de-fd5a3cde61ba', 'Hatice Çetin', 'Proje Yöneticisi', 'Mali İşler', TRUE, '2026-12-02T05:17:53.587646', '2026-12-02T06:02:53.587646', '2026-12-02T05:17:53.587646')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '1e032b3d-21de-4485-beb4-798226f393b6', 'Pelin Avcı', 'Yazılım Geliştirici', 'Satış', TRUE, '2026-11-28T15:45:53.587785', '2026-11-28T16:02:53.587785', '2026-11-28T15:45:53.587785')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '681c0639-f827-47d9-b8ba-aa4508a5dbff', 'Elif Çetin', 'Yazılım Geliştirici', 'Satış', TRUE, '2026-11-20T23:24:53.588012', '2026-11-21T00:04:53.588012', '2026-11-20T23:24:53.588012')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '1e032b3d-21de-4485-beb4-798226f393b6', 'Mehmet Bulut', 'Mobil Geliştirici', 'Hukuk', TRUE, '2026-11-20T00:52:53.588153', '2026-11-20T01:36:53.588153', '2026-11-20T00:52:53.588153')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '681c0639-f827-47d9-b8ba-aa4508a5dbff', 'Rabia Kocaman', 'DevOps Mühendisi', 'İnsan Kaynakları', TRUE, '2026-11-30T01:25:53.588387', '2026-11-30T01:40:53.588387', '2026-11-30T01:25:53.588387')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '1e032b3d-21de-4485-beb4-798226f393b6', 'Mehmet Arslan', 'Frontend Geliştirici', 'İş Analizi', TRUE, '2026-11-24T04:33:53.588533', '2026-11-24T05:18:53.588533', '2026-11-24T04:33:53.588533')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '681c0639-f827-47d9-b8ba-aa4508a5dbff', 'Elif Ceylan', 'Tech Lead', 'Backend', TRUE, '2026-11-29T11:29:53.588774', '2026-11-29T11:56:53.588774', '2026-11-29T11:29:53.588774')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '1e032b3d-21de-4485-beb4-798226f393b6', 'Fatma Demir', 'Sistem Mühendisi', 'Pazarlama', TRUE, '2026-12-01T18:30:53.588928', '2026-12-01T18:58:53.588928', '2026-12-01T18:30:53.588928')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '681c0639-f827-47d9-b8ba-aa4508a5dbff', 'Defne Yavuz', 'QA Mühendisi', 'Hukuk', TRUE, '2026-12-02T06:22:53.589171', '2026-12-02T06:59:53.589171', '2026-12-02T06:22:53.589171')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '1e032b3d-21de-4485-beb4-798226f393b6', 'Gizem Polat', 'Mobil Geliştirici', 'Denetim', TRUE, '2026-11-30T06:54:53.589799', '2026-11-30T07:30:53.589799', '2026-11-30T06:54:53.589799')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '681c0639-f827-47d9-b8ba-aa4508a5dbff', 'Berna Şahin', 'Backend Geliştirici', 'DevOps', TRUE, '2026-11-23T07:11:53.590054', '2026-11-23T07:27:53.590054', '2026-11-23T07:11:53.590054')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '1e032b3d-21de-4485-beb4-798226f393b6', 'Alper Bulut', 'Proje Yöneticisi', 'İnsan Kaynakları', TRUE, '2026-11-22T12:38:53.590209', '2026-11-22T12:57:53.590209', '2026-11-22T12:38:53.590209')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '09033fdd-e247-40f2-8e58-890545c0d2be', 'Ayşe Kaya', 'Veri Bilimci', 'Pazarlama', TRUE, '2026-11-27T05:39:53.590465', '2026-11-27T06:13:53.590465', '2026-11-27T05:39:53.590465')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '0307a287-21c0-4c6e-8485-f4371acac1a1', 'Nazlı Öztürk', 'Satış Müdürü', 'Güvenlik', TRUE, '2026-11-23T17:04:53.590723', '2026-11-23T17:30:53.590723', '2026-11-23T17:04:53.590723')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '09033fdd-e247-40f2-8e58-890545c0d2be', 'Mert Yavuz', 'Ürün Yöneticisi', 'Denetim', TRUE, '2026-11-27T23:41:53.590881', '2026-11-28T00:02:53.590881', '2026-11-27T23:41:53.590881')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '0307a287-21c0-4c6e-8485-f4371acac1a1', 'Gamze Koç', 'Satış Müdürü', 'Backend', TRUE, '2026-11-30T00:28:53.591151', '2026-11-30T01:01:53.591151', '2026-11-30T00:28:53.591151')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '09033fdd-e247-40f2-8e58-890545c0d2be', 'Rabia Kurt', 'Senior Yazılım Geliştirici', 'Veri', TRUE, '2026-11-22T22:14:53.591314', '2026-11-22T22:48:53.591314', '2026-11-22T22:14:53.591314')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '0307a287-21c0-4c6e-8485-f4371acac1a1', 'Furkan Kılıç', 'Frontend Geliştirici', 'Satış', TRUE, '2026-12-02T10:28:53.591582', '2026-12-02T10:57:53.591582', '2026-12-02T10:28:53.591582')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '09033fdd-e247-40f2-8e58-890545c0d2be', 'Elif Kurt', 'Operasyon Müdürü', 'Sistem', TRUE, '2026-12-03T11:45:53.591746', '2026-12-03T12:05:53.591746', '2026-12-03T11:45:53.591746')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '0307a287-21c0-4c6e-8485-f4371acac1a1', 'Hatice Kaya', 'Tech Lead', 'İnsan Kaynakları', TRUE, '2026-11-25T20:56:53.592030', '2026-11-25T21:24:53.592030', '2026-11-25T20:56:53.592030')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '09033fdd-e247-40f2-8e58-890545c0d2be', 'İrem Özdemir', 'Tech Lead', 'Satış', TRUE, '2026-11-22T19:03:53.592201', '2026-11-22T19:21:53.592201', '2026-11-22T19:03:53.592201')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '0307a287-21c0-4c6e-8485-f4371acac1a1', 'Aslı Özdemir', 'İK Uzmanı', 'Hukuk', TRUE, '2026-11-27T15:47:53.592485', '2026-11-27T16:22:53.592485', '2026-11-27T15:47:53.592485')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '3a72f5d2-ccd5-4617-9979-c50b29747429', 'Emre Doğan', 'Yazılım Geliştirici', 'Pazarlama', TRUE, '2026-11-21T15:46:53.592657', '2026-11-21T16:25:53.592657', '2026-11-21T15:46:53.592657')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '27233ac0-f802-4de5-afec-37d384bd8fb6', 'Fatma Kılıç', 'Mali Müşavir', 'Denetim', TRUE, '2026-11-24T02:14:53.592945', '2026-11-24T02:59:53.592945', '2026-11-24T02:14:53.592945')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '3a72f5d2-ccd5-4617-9979-c50b29747429', 'Selin Yıldırım', 'DevOps Mühendisi', 'Operasyon', TRUE, '2026-11-21T11:19:53.593120', '2026-11-21T11:43:53.593120', '2026-11-21T11:19:53.593120')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '27233ac0-f802-4de5-afec-37d384bd8fb6', 'Berna Kocaman', 'İK Uzmanı', 'Backend', TRUE, '2026-12-02T12:57:53.593396', '2026-12-02T13:22:53.593396', '2026-12-02T12:57:53.593396')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '3a72f5d2-ccd5-4617-9979-c50b29747429', 'Aslı Kurt', 'Operasyon Müdürü', 'DevOps', TRUE, '2026-11-29T10:35:53.593583', '2026-11-29T11:14:53.593583', '2026-11-29T10:35:53.593583')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '27233ac0-f802-4de5-afec-37d384bd8fb6', 'Hatice Kurt', 'Full Stack Geliştirici', 'Yönetim', TRUE, '2026-12-03T09:30:53.593863', '2026-12-03T09:51:53.593863', '2026-12-03T09:30:53.593863')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '3a72f5d2-ccd5-4617-9979-c50b29747429', 'Elif Bulut', 'Sistem Mühendisi', 'Hukuk', TRUE, '2026-11-24T23:00:53.594043', '2026-11-24T23:42:53.594043', '2026-11-24T23:00:53.594043')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '27233ac0-f802-4de5-afec-37d384bd8fb6', 'Fatma Avcı', 'Mobil Geliştirici', 'Mobil', TRUE, '2026-11-22T22:17:53.594346', '2026-11-22T22:34:53.594346', '2026-11-22T22:17:53.594346')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '3a72f5d2-ccd5-4617-9979-c50b29747429', 'Elif Çetin', 'Proje Yöneticisi', 'Kalite Güvence', TRUE, '2026-11-24T07:02:53.594535', '2026-11-24T07:39:53.594535', '2026-11-24T07:02:53.594535')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', 'dad3c8e6-d443-4004-b691-60c72863522b', 'Gizem Şahin', 'Tech Lead', 'Backend', TRUE, '2026-11-27T20:37:53.594852', '2026-11-27T21:01:53.594852', '2026-11-27T20:37:53.594852')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '08cf11f5-eb72-477a-8b70-fb4e3483f2cf', 'Seda Çetin', 'Pazarlama Uzmanı', 'Mobil', TRUE, '2026-11-20T13:00:53.595145', '2026-11-20T13:32:53.595145', '2026-11-20T13:00:53.595145')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', 'dad3c8e6-d443-4004-b691-60c72863522b', 'Ali Şahin', 'Engineering Manager', 'Denetim', TRUE, '2026-11-23T07:36:53.595325', '2026-11-23T08:06:53.595325', '2026-11-23T07:36:53.595325')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '08cf11f5-eb72-477a-8b70-fb4e3483f2cf', 'Furkan Özdemir', 'Mali Müşavir', 'Operasyon', TRUE, '2026-11-26T19:01:53.595628', '2026-11-26T19:36:53.595628', '2026-11-26T19:01:53.595628')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', 'dad3c8e6-d443-4004-b691-60c72863522b', 'Gizem Aydın', 'Engineering Manager', 'Yönetim', TRUE, '2026-11-24T15:34:53.595812', '2026-11-24T16:12:53.595812', '2026-11-24T15:34:53.595812')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '08cf11f5-eb72-477a-8b70-fb4e3483f2cf', 'Volkan Arslan', 'Yazılım Geliştirici', 'Güvenlik', TRUE, '2026-11-28T07:40:53.596139', '2026-11-28T08:18:53.596139', '2026-11-28T07:40:53.596139')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('05b2270b-9050-4d97-9fb9-61b410720d3b', 'dad3c8e6-d443-4004-b691-60c72863522b', 'Emine Özdemir', 'İş Analisti', 'Mobil', TRUE, '2026-11-24T11:11:53.596329', NULL, '2026-11-24T11:11:53.596329')
ON CONFLICT (id) DO NOTHING;

INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '08cf11f5-eb72-477a-8b70-fb4e3483f2cf', 'Merve Özkan', 'Mobil Geliştirici', 'Sistem', TRUE, '2026-12-02T21:45:53.596340', '2026-12-02T22:24:53.596340', '2026-12-02T21:45:53.596340')
ON CONFLICT (id) DO NOTHING;

-- Responses (Likert 1-5 answers)
INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444401', 4, '2026-11-29T03:50:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444402', 3, '2026-11-29T04:01:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444403', 4, '2026-11-29T03:44:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444404', 4, '2026-11-29T04:01:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444405', 4, '2026-11-29T03:43:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444406', 3, '2026-11-29T04:01:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444407', 4, '2026-11-29T04:05:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444408', 2, '2026-11-29T04:01:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444409', 5, '2026-11-29T04:03:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444410', 3, '2026-11-29T03:47:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444411', 5, '2026-11-29T03:39:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444412', 5, '2026-11-29T03:40:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444413', 4, '2026-11-29T03:59:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444414', 4, '2026-11-29T03:37:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444415', 4, '2026-11-29T03:49:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444416', 2, '2026-11-29T04:06:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444417', 4, '2026-11-29T04:02:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444418', 3, '2026-11-29T04:03:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444419', 3, '2026-11-29T04:05:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444420', 5, '2026-11-29T04:01:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444421', 4, '2026-11-29T03:39:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444422', 4, '2026-11-29T03:44:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444423', 4, '2026-11-29T04:03:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444424', 2, '2026-11-29T04:06:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444425', 3, '2026-11-29T03:59:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444426', 4, '2026-11-29T04:01:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444427', 4, '2026-11-29T03:43:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444428', 4, '2026-11-29T03:57:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444429', 2, '2026-11-29T03:57:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('64f5c2b2-589e-496f-ad98-40142b2bafae', '44444444-4444-4444-4444-444444444430', 5, '2026-11-29T03:43:53.586152')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888801', 4, '2026-11-23T23:50:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888802', 5, '2026-11-23T23:35:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888803', 4, '2026-11-24T00:04:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888804', 5, '2026-11-24T00:04:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888805', 4, '2026-11-23T23:48:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888806', 3, '2026-11-23T23:40:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888807', 4, '2026-11-23T23:43:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888808', 3, '2026-11-23T23:41:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888809', 2, '2026-11-24T00:03:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888810', 4, '2026-11-24T00:04:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888811', 2, '2026-11-23T23:35:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888812', 3, '2026-11-23T23:49:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888813', 2, '2026-11-23T23:53:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888814', 3, '2026-11-24T00:04:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888815', 4, '2026-11-23T23:37:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888816', 2, '2026-11-23T23:44:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888817', 4, '2026-11-23T23:35:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6f7f424f-813f-42a8-a5ec-e132bed64f17', '88888888-8888-8888-8888-888888888818', 1, '2026-11-23T23:41:53.586416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444401', 5, '2026-11-23T18:22:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444402', 3, '2026-11-23T18:08:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444403', 5, '2026-11-23T18:19:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444404', 1, '2026-11-23T18:11:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444405', 5, '2026-11-23T18:16:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444406', 5, '2026-11-23T18:25:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444407', 4, '2026-11-23T18:16:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444408', 5, '2026-11-23T18:12:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444409', 4, '2026-11-23T18:16:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444410', 3, '2026-11-23T18:23:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444411', 3, '2026-11-23T18:16:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444412', 4, '2026-11-23T18:22:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444413', 4, '2026-11-23T18:30:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444414', 5, '2026-11-23T18:27:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444415', 4, '2026-11-23T18:03:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444416', 4, '2026-11-23T18:22:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444417', 3, '2026-11-23T18:20:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444418', 4, '2026-11-23T18:08:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444419', 3, '2026-11-23T18:03:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444420', 4, '2026-11-23T18:24:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444421', 4, '2026-11-23T18:13:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444422', 2, '2026-11-23T18:12:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444423', 2, '2026-11-23T18:19:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444424', 5, '2026-11-23T18:05:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444425', 4, '2026-11-23T18:22:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444426', 3, '2026-11-23T18:04:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444427', 3, '2026-11-23T18:26:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444428', 4, '2026-11-23T18:24:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444429', 2, '2026-11-23T18:25:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '44444444-4444-4444-4444-444444444430', 4, '2026-11-23T18:22:53.586549')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888801', 5, '2026-11-27T12:33:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888802', 4, '2026-11-27T12:44:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888803', 3, '2026-11-27T12:42:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888804', 3, '2026-11-27T12:27:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888805', 5, '2026-11-27T12:18:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888806', 3, '2026-11-27T12:35:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888807', 3, '2026-11-27T12:38:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888808', 3, '2026-11-27T12:15:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888809', 2, '2026-11-27T12:37:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888810', 3, '2026-11-27T12:33:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888811', 2, '2026-11-27T12:29:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888812', 3, '2026-11-27T12:31:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888813', 2, '2026-11-27T12:43:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888814', 4, '2026-11-27T12:25:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888815', 3, '2026-11-27T12:34:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888816', 5, '2026-11-27T12:31:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888817', 3, '2026-11-27T12:19:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '88888888-8888-8888-8888-888888888818', 3, '2026-11-27T12:19:53.586777')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444401', 3, '2026-11-29T13:34:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444402', 4, '2026-11-29T13:34:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444403', 3, '2026-11-29T13:56:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444404', 3, '2026-11-29T13:31:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444405', 4, '2026-11-29T13:54:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444406', 3, '2026-11-29T13:46:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444407', 3, '2026-11-29T13:53:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444408', 5, '2026-11-29T13:35:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444409', 5, '2026-11-29T14:00:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444410', 4, '2026-11-29T13:39:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444411', 2, '2026-11-29T13:42:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444412', 3, '2026-11-29T13:58:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444413', 4, '2026-11-29T13:32:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444414', 4, '2026-11-29T13:55:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444415', 4, '2026-11-29T13:56:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444416', 5, '2026-11-29T13:49:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444417', 3, '2026-11-29T13:56:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444418', 5, '2026-11-29T13:38:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444419', 3, '2026-11-29T13:40:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444420', 2, '2026-11-29T13:31:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444421', 5, '2026-11-29T13:38:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444422', 5, '2026-11-29T13:39:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444423', 3, '2026-11-29T13:53:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444424', 1, '2026-11-29T13:43:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444425', 2, '2026-11-29T13:36:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444426', 3, '2026-11-29T13:55:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444427', 2, '2026-11-29T13:50:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444428', 4, '2026-11-29T13:49:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444429', 2, '2026-11-29T13:41:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('d2663aa9-edad-4606-979d-6990f009077f', '44444444-4444-4444-4444-444444444430', 3, '2026-11-29T13:38:53.586910')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888801', 4, '2026-11-24T17:29:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888802', 3, '2026-11-24T17:37:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888803', 3, '2026-11-24T17:19:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888804', 4, '2026-11-24T17:16:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888805', 3, '2026-11-24T17:37:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888806', 5, '2026-11-24T17:22:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888807', 5, '2026-11-24T17:29:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888808', 3, '2026-11-24T17:21:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888809', 3, '2026-11-24T17:33:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888810', 3, '2026-11-24T17:17:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888811', 4, '2026-11-24T17:42:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888812', 5, '2026-11-24T17:29:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888813', 5, '2026-11-24T17:31:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888814', 4, '2026-11-24T17:25:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888815', 3, '2026-11-24T17:35:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888816', 4, '2026-11-24T17:38:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888817', 5, '2026-11-24T17:22:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3f0efec9-a9b2-4e61-9a73-560a80eff83f', '88888888-8888-8888-8888-888888888818', 5, '2026-11-24T17:36:53.587133')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888801', 4, '2026-11-28T08:13:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888802', 1, '2026-11-28T08:14:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888803', 3, '2026-11-28T08:09:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888804', 5, '2026-11-28T08:20:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888805', 4, '2026-11-28T08:13:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888806', 3, '2026-11-28T08:21:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888807', 3, '2026-11-28T08:22:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888808', 3, '2026-11-28T08:07:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888809', 5, '2026-11-28T08:22:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888810', 3, '2026-11-28T08:01:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888811', 4, '2026-11-28T08:28:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888812', 4, '2026-11-28T08:19:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888813', 2, '2026-11-28T08:21:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888814', 3, '2026-11-28T08:11:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888815', 3, '2026-11-28T08:17:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888816', 3, '2026-11-28T08:24:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888817', 2, '2026-11-28T08:06:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f47c31ba-1592-4b0d-905c-6744de47ba06', '88888888-8888-8888-8888-888888888818', 3, '2026-11-28T08:11:53.587279')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444401', 5, '2026-11-29T16:18:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444402', 1, '2026-11-29T16:30:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444403', 3, '2026-11-29T16:30:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444404', 5, '2026-11-29T16:40:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444405', 3, '2026-11-29T16:42:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444406', 4, '2026-11-29T16:33:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444407', 4, '2026-11-29T16:17:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444408', 4, '2026-11-29T16:23:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444409', 3, '2026-11-29T16:32:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444410', 2, '2026-11-29T16:44:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444411', 5, '2026-11-29T16:33:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444412', 3, '2026-11-29T16:27:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444413', 3, '2026-11-29T16:26:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444414', 5, '2026-11-29T16:20:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444415', 4, '2026-11-29T16:19:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444416', 2, '2026-11-29T16:17:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444417', 2, '2026-11-29T16:34:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444418', 4, '2026-11-29T16:20:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444419', 3, '2026-11-29T16:39:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444420', 3, '2026-11-29T16:41:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444421', 3, '2026-11-29T16:16:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444422', 5, '2026-11-29T16:44:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444423', 2, '2026-11-29T16:21:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444424', 5, '2026-11-29T16:24:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444425', 5, '2026-11-29T16:35:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444426', 4, '2026-11-29T16:30:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444427', 4, '2026-11-29T16:44:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444428', 4, '2026-11-29T16:33:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444429', 4, '2026-11-29T16:25:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('e94bef6f-cfc1-485f-872a-44844e781e1d', '44444444-4444-4444-4444-444444444430', 4, '2026-11-29T16:27:53.587416')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888801', 3, '2026-12-02T05:47:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888802', 3, '2026-12-02T05:23:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888803', 4, '2026-12-02T05:26:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888804', 3, '2026-12-02T05:42:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888805', 4, '2026-12-02T05:31:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888806', 3, '2026-12-02T05:30:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888807', 5, '2026-12-02T05:24:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888808', 3, '2026-12-02T05:42:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888809', 3, '2026-12-02T05:43:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888810', 4, '2026-12-02T05:43:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888811', 2, '2026-12-02T05:44:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888812', 1, '2026-12-02T05:42:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888813', 4, '2026-12-02T05:26:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888814', 4, '2026-12-02T05:32:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888815', 4, '2026-12-02T05:20:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888816', 4, '2026-12-02T05:28:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888817', 1, '2026-12-02T05:33:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c517d280-2048-4598-a474-9dd7d932e5a9', '88888888-8888-8888-8888-888888888818', 3, '2026-12-02T05:25:53.587646')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444401', 4, '2026-11-28T16:07:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444402', 1, '2026-11-28T15:57:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444403', 4, '2026-11-28T16:03:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444404', 3, '2026-11-28T16:07:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444405', 3, '2026-11-28T16:10:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444406', 2, '2026-11-28T15:51:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444407', 2, '2026-11-28T16:10:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444408', 3, '2026-11-28T16:10:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444409', 2, '2026-11-28T15:54:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444410', 1, '2026-11-28T15:50:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444411', 4, '2026-11-28T16:05:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444412', 2, '2026-11-28T16:03:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444413', 2, '2026-11-28T15:53:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444414', 3, '2026-11-28T15:52:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444415', 3, '2026-11-28T16:03:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444416', 4, '2026-11-28T15:56:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444417', 4, '2026-11-28T15:50:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444418', 2, '2026-11-28T15:57:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444419', 4, '2026-11-28T15:49:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444420', 5, '2026-11-28T15:52:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444421', 4, '2026-11-28T16:01:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444422', 3, '2026-11-28T16:02:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444423', 3, '2026-11-28T16:03:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444424', 4, '2026-11-28T15:56:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444425', 2, '2026-11-28T15:58:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444426', 4, '2026-11-28T16:12:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444427', 5, '2026-11-28T16:04:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444428', 2, '2026-11-28T16:06:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444429', 4, '2026-11-28T16:06:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4a9827e-a7a4-4844-b7e8-1315f292557b', '44444444-4444-4444-4444-444444444430', 5, '2026-11-28T16:14:53.587785')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888801', 3, '2026-11-20T23:31:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888802', 5, '2026-11-20T23:30:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888803', 5, '2026-11-20T23:45:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888804', 3, '2026-11-20T23:48:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888805', 4, '2026-11-20T23:34:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888806', 5, '2026-11-20T23:45:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888807', 4, '2026-11-20T23:44:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888808', 3, '2026-11-20T23:52:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888809', 5, '2026-11-20T23:49:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888810', 2, '2026-11-20T23:36:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888811', 4, '2026-11-20T23:26:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888812', 4, '2026-11-20T23:35:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888813', 5, '2026-11-20T23:40:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888814', 2, '2026-11-20T23:37:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888815', 3, '2026-11-20T23:32:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888816', 2, '2026-11-20T23:42:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888817', 1, '2026-11-20T23:25:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4fc520af-dc1d-4cca-b5ff-207d0284c80d', '88888888-8888-8888-8888-888888888818', 4, '2026-11-20T23:28:53.588012')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444401', 5, '2026-11-20T01:21:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444402', 5, '2026-11-20T01:15:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444403', 3, '2026-11-20T01:21:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444404', 5, '2026-11-20T01:17:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444405', 3, '2026-11-20T00:57:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444406', 5, '2026-11-20T01:16:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444407', 3, '2026-11-20T00:57:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444408', 3, '2026-11-20T01:04:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444409', 5, '2026-11-20T01:22:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444410', 2, '2026-11-20T01:06:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444411', 4, '2026-11-20T01:20:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444412', 2, '2026-11-20T01:21:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444413', 5, '2026-11-20T00:57:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444414', 4, '2026-11-20T00:54:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444415', 1, '2026-11-20T01:20:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444416', 4, '2026-11-20T01:04:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444417', 3, '2026-11-20T00:56:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444418', 4, '2026-11-20T01:11:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444419', 2, '2026-11-20T01:21:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444420', 3, '2026-11-20T00:58:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444421', 3, '2026-11-20T00:57:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444422', 4, '2026-11-20T01:11:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444423', 3, '2026-11-20T00:55:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444424', 4, '2026-11-20T01:07:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444425', 4, '2026-11-20T01:18:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444426', 3, '2026-11-20T01:12:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444427', 4, '2026-11-20T01:04:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444428', 1, '2026-11-20T01:18:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444429', 5, '2026-11-20T00:59:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('15d4c532-de80-4d53-b60d-a08c5e0ff277', '44444444-4444-4444-4444-444444444430', 5, '2026-11-20T01:03:53.588153')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888801', 2, '2026-11-30T01:54:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888802', 3, '2026-11-30T01:44:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888803', 3, '2026-11-30T01:48:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888804', 4, '2026-11-30T01:35:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888805', 4, '2026-11-30T01:50:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888806', 5, '2026-11-30T01:45:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888807', 4, '2026-11-30T01:44:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888808', 3, '2026-11-30T01:37:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888809', 4, '2026-11-30T01:38:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888810', 5, '2026-11-30T01:31:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888811', 3, '2026-11-30T01:30:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888812', 3, '2026-11-30T01:44:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888813', 4, '2026-11-30T01:34:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888814', 4, '2026-11-30T01:36:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888815', 4, '2026-11-30T01:37:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888816', 4, '2026-11-30T01:27:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888817', 3, '2026-11-30T01:46:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b9f041eb-50ba-482f-8412-ba271affdb70', '88888888-8888-8888-8888-888888888818', 4, '2026-11-30T01:33:53.588387')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444401', 5, '2026-11-24T04:54:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444402', 5, '2026-11-24T04:38:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444403', 4, '2026-11-24T04:34:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444404', 3, '2026-11-24T04:41:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444405', 3, '2026-11-24T04:55:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444406', 4, '2026-11-24T04:53:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444407', 4, '2026-11-24T04:35:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444408', 4, '2026-11-24T05:02:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444409', 4, '2026-11-24T05:03:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444410', 1, '2026-11-24T04:51:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444411', 4, '2026-11-24T04:43:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444412', 3, '2026-11-24T04:45:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444413', 3, '2026-11-24T04:54:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444414', 3, '2026-11-24T04:47:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444415', 3, '2026-11-24T04:42:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444416', 4, '2026-11-24T04:42:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444417', 2, '2026-11-24T04:50:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444418', 4, '2026-11-24T04:38:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444419', 4, '2026-11-24T04:52:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444420', 5, '2026-11-24T04:59:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444421', 4, '2026-11-24T04:35:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444422', 2, '2026-11-24T04:59:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444423', 4, '2026-11-24T04:44:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444424', 2, '2026-11-24T04:37:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444425', 4, '2026-11-24T05:01:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444426', 5, '2026-11-24T04:40:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444427', 4, '2026-11-24T05:03:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444428', 3, '2026-11-24T04:41:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444429', 2, '2026-11-24T04:56:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cb6a5549-b389-477a-bcbe-db46bbf74168', '44444444-4444-4444-4444-444444444430', 4, '2026-11-24T04:59:53.588533')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888801', 4, '2026-11-29T11:44:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888802', 4, '2026-11-29T11:44:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888803', 4, '2026-11-29T11:33:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888804', 5, '2026-11-29T11:37:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888805', 5, '2026-11-29T11:48:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888806', 3, '2026-11-29T11:38:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888807', 2, '2026-11-29T11:35:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888808', 4, '2026-11-29T11:36:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888809', 5, '2026-11-29T11:32:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888810', 5, '2026-11-29T11:36:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888811', 5, '2026-11-29T11:34:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888812', 5, '2026-11-29T11:57:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888813', 3, '2026-11-29T11:55:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888814', 4, '2026-11-29T11:45:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888815', 3, '2026-11-29T11:36:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888816', 2, '2026-11-29T11:51:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888817', 5, '2026-11-29T11:45:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ede8baa9-aedb-4105-9a0a-c93393f4dba4', '88888888-8888-8888-8888-888888888818', 4, '2026-11-29T11:49:53.588774')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444401', 4, '2026-12-01T18:36:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444402', 4, '2026-12-01T18:55:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444403', 2, '2026-12-01T18:49:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444404', 1, '2026-12-01T18:32:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444405', 3, '2026-12-01T18:47:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444406', 4, '2026-12-01T18:46:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444407', 4, '2026-12-01T18:37:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444408', 1, '2026-12-01T18:48:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444409', 2, '2026-12-01T18:33:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444410', 3, '2026-12-01T18:58:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444411', 4, '2026-12-01T18:34:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444412', 1, '2026-12-01T18:57:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444413', 3, '2026-12-01T18:40:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444414', 2, '2026-12-01T18:48:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444415', 3, '2026-12-01T18:40:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444416', 5, '2026-12-01T18:49:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444417', 3, '2026-12-01T18:58:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444418', 5, '2026-12-01T18:50:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444419', 4, '2026-12-01T19:00:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444420', 3, '2026-12-01T18:38:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444421', 3, '2026-12-01T18:32:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444422', 4, '2026-12-01T18:40:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444423', 5, '2026-12-01T18:46:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444424', 3, '2026-12-01T18:49:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444425', 4, '2026-12-01T18:32:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444426', 2, '2026-12-01T18:40:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444427', 5, '2026-12-01T18:55:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444428', 5, '2026-12-01T18:48:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444429', 5, '2026-12-01T18:52:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9b8797c4-c913-4fa8-8098-a6c4a157391a', '44444444-4444-4444-4444-444444444430', 3, '2026-12-01T18:33:53.588928')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888801', 3, '2026-12-02T06:51:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888802', 2, '2026-12-02T06:51:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888803', 1, '2026-12-02T06:31:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888804', 3, '2026-12-02T06:27:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888805', 1, '2026-12-02T06:47:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888806', 4, '2026-12-02T06:41:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888807', 2, '2026-12-02T06:51:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888808', 4, '2026-12-02T06:43:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888809', 2, '2026-12-02T06:52:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888810', 4, '2026-12-02T06:43:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888811', 3, '2026-12-02T06:38:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888812', 3, '2026-12-02T06:45:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888813', 5, '2026-12-02T06:25:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888814', 5, '2026-12-02T06:42:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888815', 5, '2026-12-02T06:37:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888816', 2, '2026-12-02T06:34:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888817', 4, '2026-12-02T06:24:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6433232f-d985-40a2-a529-705b04e3c2bc', '88888888-8888-8888-8888-888888888818', 5, '2026-12-02T06:27:53.589171')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444401', 3, '2026-11-30T07:00:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444402', 3, '2026-11-30T07:12:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444403', 4, '2026-11-30T07:02:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444404', 5, '2026-11-30T07:09:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444405', 3, '2026-11-30T07:13:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444406', 3, '2026-11-30T07:03:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444407', 3, '2026-11-30T07:17:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444408', 3, '2026-11-30T07:18:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444409', 4, '2026-11-30T06:57:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444410', 5, '2026-11-30T07:23:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444411', 3, '2026-11-30T07:18:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444412', 4, '2026-11-30T07:03:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444413', 3, '2026-11-30T06:57:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444414', 3, '2026-11-30T06:58:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444415', 3, '2026-11-30T06:58:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444416', 3, '2026-11-30T07:15:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444417', 3, '2026-11-30T07:00:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444418', 2, '2026-11-30T07:08:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444419', 3, '2026-11-30T07:08:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444420', 1, '2026-11-30T06:59:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444421', 2, '2026-11-30T07:01:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444422', 3, '2026-11-30T07:11:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444423', 5, '2026-11-30T07:20:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444424', 2, '2026-11-30T07:07:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444425', 5, '2026-11-30T07:07:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444426', 4, '2026-11-30T07:15:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444427', 5, '2026-11-30T07:08:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444428', 3, '2026-11-30T07:24:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444429', 3, '2026-11-30T07:18:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cf89c2c3-2012-4d02-abf4-4254d83513e6', '44444444-4444-4444-4444-444444444430', 2, '2026-11-30T07:14:53.589799')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888801', 2, '2026-11-23T07:16:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888802', 3, '2026-11-23T07:32:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888803', 5, '2026-11-23T07:13:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888804', 5, '2026-11-23T07:40:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888805', 5, '2026-11-23T07:39:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888806', 3, '2026-11-23T07:32:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888807', 5, '2026-11-23T07:36:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888808', 4, '2026-11-23T07:30:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888809', 4, '2026-11-23T07:33:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888810', 2, '2026-11-23T07:26:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888811', 3, '2026-11-23T07:19:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888812', 5, '2026-11-23T07:12:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888813', 5, '2026-11-23T07:37:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888814', 2, '2026-11-23T07:17:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888815', 3, '2026-11-23T07:17:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888816', 2, '2026-11-23T07:22:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888817', 2, '2026-11-23T07:13:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f11d797a-9605-4609-9261-8dc3860cd512', '88888888-8888-8888-8888-888888888818', 3, '2026-11-23T07:19:53.590054')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444401', 2, '2026-11-22T12:59:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444402', 4, '2026-11-22T12:45:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444403', 3, '2026-11-22T12:44:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444404', 4, '2026-11-22T13:01:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444405', 3, '2026-11-22T12:59:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444406', 3, '2026-11-22T13:08:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444407', 4, '2026-11-22T12:45:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444408', 5, '2026-11-22T12:57:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444409', 3, '2026-11-22T12:57:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444410', 3, '2026-11-22T13:02:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444411', 4, '2026-11-22T12:42:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444412', 3, '2026-11-22T13:01:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444413', 2, '2026-11-22T13:07:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444414', 1, '2026-11-22T13:01:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444415', 4, '2026-11-22T12:53:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444416', 3, '2026-11-22T12:54:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444417', 3, '2026-11-22T13:07:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444418', 3, '2026-11-22T12:43:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444419', 2, '2026-11-22T13:00:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444420', 3, '2026-11-22T13:03:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444421', 5, '2026-11-22T13:08:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444422', 5, '2026-11-22T13:03:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444423', 3, '2026-11-22T12:39:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444424', 5, '2026-11-22T12:53:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444425', 2, '2026-11-22T12:54:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444426', 1, '2026-11-22T12:58:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444427', 2, '2026-11-22T13:00:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444428', 3, '2026-11-22T12:45:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444429', 4, '2026-11-22T12:57:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('2ebe1fc3-7898-4127-a3a0-8d5c12363632', '44444444-4444-4444-4444-444444444430', 4, '2026-11-22T12:57:53.590209')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444401', 3, '2026-11-27T05:44:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444402', 4, '2026-11-27T06:06:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444403', 4, '2026-11-27T05:53:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444404', 4, '2026-11-27T05:41:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444405', 4, '2026-11-27T06:09:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444406', 4, '2026-11-27T05:41:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444407', 3, '2026-11-27T06:02:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444408', 2, '2026-11-27T06:00:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444409', 3, '2026-11-27T06:04:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444410', 3, '2026-11-27T06:04:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444411', 5, '2026-11-27T05:48:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444412', 2, '2026-11-27T05:52:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444413', 2, '2026-11-27T05:53:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444414', 2, '2026-11-27T05:57:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444415', 5, '2026-11-27T05:43:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444416', 3, '2026-11-27T05:53:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444417', 3, '2026-11-27T05:48:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444418', 4, '2026-11-27T05:51:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444419', 3, '2026-11-27T05:50:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444420', 3, '2026-11-27T06:04:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444421', 2, '2026-11-27T06:02:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444422', 3, '2026-11-27T06:06:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444423', 3, '2026-11-27T05:51:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444424', 4, '2026-11-27T06:06:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444425', 5, '2026-11-27T05:42:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444426', 3, '2026-11-27T05:56:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444427', 5, '2026-11-27T05:59:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444428', 1, '2026-11-27T05:57:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444429', 4, '2026-11-27T06:08:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '44444444-4444-4444-4444-444444444430', 1, '2026-11-27T05:49:53.590465')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888801', 4, '2026-11-23T17:14:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888802', 4, '2026-11-23T17:19:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888803', 4, '2026-11-23T17:22:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888804', 5, '2026-11-23T17:09:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888805', 3, '2026-11-23T17:33:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888806', 3, '2026-11-23T17:14:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888807', 4, '2026-11-23T17:22:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888808', 2, '2026-11-23T17:06:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888809', 4, '2026-11-23T17:31:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888810', 4, '2026-11-23T17:05:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888811', 4, '2026-11-23T17:32:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888812', 4, '2026-11-23T17:15:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888813', 4, '2026-11-23T17:34:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888814', 4, '2026-11-23T17:06:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888815', 4, '2026-11-23T17:17:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888816', 3, '2026-11-23T17:19:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888817', 5, '2026-11-23T17:31:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('9a91d256-1aef-42ad-b63f-3ca0b5e73192', '88888888-8888-8888-8888-888888888818', 1, '2026-11-23T17:23:53.590723')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444401', 3, '2026-11-27T23:54:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444402', 1, '2026-11-27T23:51:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444403', 2, '2026-11-27T23:44:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444404', 3, '2026-11-28T00:08:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444405', 3, '2026-11-27T23:46:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444406', 3, '2026-11-27T23:47:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444407', 3, '2026-11-27T23:46:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444408', 4, '2026-11-27T23:53:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444409', 5, '2026-11-27T23:51:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444410', 1, '2026-11-28T00:00:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444411', 5, '2026-11-28T00:07:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444412', 3, '2026-11-27T23:47:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444413', 5, '2026-11-28T00:06:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444414', 4, '2026-11-28T00:11:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444415', 1, '2026-11-28T00:00:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444416', 3, '2026-11-28T00:02:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444417', 3, '2026-11-28T00:03:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444418', 4, '2026-11-27T23:47:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444419', 5, '2026-11-28T00:03:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444420', 4, '2026-11-28T00:07:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444421', 3, '2026-11-28T00:03:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444422', 4, '2026-11-28T00:02:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444423', 3, '2026-11-27T23:43:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444424', 5, '2026-11-28T00:11:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444425', 3, '2026-11-27T23:55:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444426', 5, '2026-11-27T23:43:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444427', 1, '2026-11-27T23:50:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444428', 4, '2026-11-27T23:56:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444429', 5, '2026-11-28T00:07:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c4fcbf9d-de25-4143-be67-3775529524bb', '44444444-4444-4444-4444-444444444430', 3, '2026-11-27T23:43:53.590881')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888801', 2, '2026-11-30T00:37:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888802', 3, '2026-11-30T00:43:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888803', 2, '2026-11-30T00:50:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888804', 5, '2026-11-30T00:34:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888805', 3, '2026-11-30T00:36:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888806', 4, '2026-11-30T00:56:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888807', 4, '2026-11-30T00:43:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888808', 4, '2026-11-30T00:49:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888809', 3, '2026-11-30T00:29:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888810', 3, '2026-11-30T00:33:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888811', 3, '2026-11-30T00:45:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888812', 4, '2026-11-30T00:30:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888813', 1, '2026-11-30T00:36:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888814', 5, '2026-11-30T00:58:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888815', 2, '2026-11-30T00:52:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888816', 1, '2026-11-30T00:52:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888817', 4, '2026-11-30T00:36:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '88888888-8888-8888-8888-888888888818', 4, '2026-11-30T00:40:53.591151')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444401', 2, '2026-11-22T22:40:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444402', 1, '2026-11-22T22:21:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444403', 2, '2026-11-22T22:39:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444404', 2, '2026-11-22T22:20:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444405', 1, '2026-11-22T22:39:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444406', 3, '2026-11-22T22:25:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444407', 5, '2026-11-22T22:27:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444408', 5, '2026-11-22T22:39:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444409', 3, '2026-11-22T22:20:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444410', 4, '2026-11-22T22:21:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444411', 4, '2026-11-22T22:15:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444412', 4, '2026-11-22T22:23:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444413', 4, '2026-11-22T22:35:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444414', 3, '2026-11-22T22:23:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444415', 4, '2026-11-22T22:41:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444416', 5, '2026-11-22T22:19:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444417', 4, '2026-11-22T22:43:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444418', 4, '2026-11-22T22:28:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444419', 2, '2026-11-22T22:43:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444420', 4, '2026-11-22T22:42:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444421', 3, '2026-11-22T22:31:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444422', 5, '2026-11-22T22:19:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444423', 4, '2026-11-22T22:22:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444424', 5, '2026-11-22T22:21:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444425', 5, '2026-11-22T22:37:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444426', 2, '2026-11-22T22:41:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444427', 3, '2026-11-22T22:35:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444428', 4, '2026-11-22T22:21:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444429', 5, '2026-11-22T22:17:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '44444444-4444-4444-4444-444444444430', 2, '2026-11-22T22:41:53.591314')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888801', 4, '2026-12-02T10:46:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888802', 4, '2026-12-02T10:52:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888803', 5, '2026-12-02T10:34:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888804', 5, '2026-12-02T10:35:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888805', 2, '2026-12-02T10:31:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888806', 5, '2026-12-02T10:48:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888807', 4, '2026-12-02T10:38:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888808', 3, '2026-12-02T10:48:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888809', 1, '2026-12-02T10:41:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888810', 2, '2026-12-02T10:37:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888811', 4, '2026-12-02T10:55:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888812', 2, '2026-12-02T10:32:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888813', 2, '2026-12-02T10:44:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888814', 3, '2026-12-02T10:33:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888815', 5, '2026-12-02T10:41:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888816', 4, '2026-12-02T10:46:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888817', 2, '2026-12-02T10:47:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '88888888-8888-8888-8888-888888888818', 4, '2026-12-02T10:37:53.591582')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444401', 3, '2026-12-03T11:50:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444402', 3, '2026-12-03T11:49:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444403', 5, '2026-12-03T12:02:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444404', 4, '2026-12-03T11:48:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444405', 3, '2026-12-03T11:56:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444406', 2, '2026-12-03T11:48:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444407', 3, '2026-12-03T11:56:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444408', 2, '2026-12-03T11:49:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444409', 4, '2026-12-03T12:00:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444410', 3, '2026-12-03T12:05:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444411', 3, '2026-12-03T11:51:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444412', 1, '2026-12-03T12:04:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444413', 3, '2026-12-03T12:13:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444414', 3, '2026-12-03T11:51:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444415', 3, '2026-12-03T11:57:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444416', 4, '2026-12-03T11:52:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444417', 4, '2026-12-03T12:00:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444418', 3, '2026-12-03T12:14:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444419', 5, '2026-12-03T11:55:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444420', 3, '2026-12-03T11:48:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444421', 1, '2026-12-03T12:05:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444422', 3, '2026-12-03T11:56:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444423', 1, '2026-12-03T12:07:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444424', 5, '2026-12-03T12:00:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444425', 5, '2026-12-03T11:56:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444426', 3, '2026-12-03T12:10:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444427', 3, '2026-12-03T11:55:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444428', 4, '2026-12-03T12:10:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444429', 4, '2026-12-03T11:50:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '44444444-4444-4444-4444-444444444430', 4, '2026-12-03T11:53:53.591746')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888801', 4, '2026-11-25T21:26:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888802', 4, '2026-11-25T21:24:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888803', 5, '2026-11-25T21:03:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888804', 4, '2026-11-25T21:03:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888805', 3, '2026-11-25T21:19:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888806', 4, '2026-11-25T21:02:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888807', 4, '2026-11-25T21:00:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888808', 5, '2026-11-25T21:22:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888809', 5, '2026-11-25T21:19:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888810', 4, '2026-11-25T21:08:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888811', 5, '2026-11-25T21:21:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888812', 4, '2026-11-25T21:08:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888813', 5, '2026-11-25T21:14:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888814', 4, '2026-11-25T21:01:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888815', 3, '2026-11-25T21:26:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888816', 3, '2026-11-25T21:22:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888817', 4, '2026-11-25T21:15:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('3832e130-85b6-4271-b230-e0d9cf233d79', '88888888-8888-8888-8888-888888888818', 2, '2026-11-25T20:59:53.592030')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444401', 4, '2026-11-22T19:14:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444402', 3, '2026-11-22T19:29:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444403', 5, '2026-11-22T19:26:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444404', 3, '2026-11-22T19:15:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444405', 4, '2026-11-22T19:12:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444406', 3, '2026-11-22T19:20:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444407', 5, '2026-11-22T19:09:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444408', 5, '2026-11-22T19:22:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444409', 4, '2026-11-22T19:09:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444410', 4, '2026-11-22T19:10:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444411', 1, '2026-11-22T19:32:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444412', 4, '2026-11-22T19:32:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444413', 5, '2026-11-22T19:18:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444414', 4, '2026-11-22T19:23:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444415', 4, '2026-11-22T19:29:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444416', 3, '2026-11-22T19:11:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444417', 4, '2026-11-22T19:24:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444418', 3, '2026-11-22T19:27:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444419', 5, '2026-11-22T19:22:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444420', 1, '2026-11-22T19:31:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444421', 3, '2026-11-22T19:06:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444422', 2, '2026-11-22T19:16:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444423', 3, '2026-11-22T19:05:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444424', 5, '2026-11-22T19:10:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444425', 2, '2026-11-22T19:26:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444426', 4, '2026-11-22T19:12:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444427', 2, '2026-11-22T19:27:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444428', 3, '2026-11-22T19:10:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444429', 2, '2026-11-22T19:07:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('885b3acd-3a11-434a-81a3-f4e7b58c41a2', '44444444-4444-4444-4444-444444444430', 4, '2026-11-22T19:14:53.592201')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888801', 5, '2026-11-27T15:50:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888802', 5, '2026-11-27T16:12:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888803', 2, '2026-11-27T16:07:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888804', 2, '2026-11-27T16:03:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888805', 4, '2026-11-27T16:13:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888806', 4, '2026-11-27T16:13:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888807', 3, '2026-11-27T16:07:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888808', 3, '2026-11-27T16:03:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888809', 5, '2026-11-27T16:03:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888810', 2, '2026-11-27T16:06:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888811', 3, '2026-11-27T15:54:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888812', 3, '2026-11-27T16:09:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888813', 2, '2026-11-27T16:17:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888814', 4, '2026-11-27T16:07:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888815', 1, '2026-11-27T16:06:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888816', 2, '2026-11-27T16:10:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888817', 4, '2026-11-27T15:53:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('c5134285-492e-4efa-b74d-802812560469', '88888888-8888-8888-8888-888888888818', 3, '2026-11-27T16:17:53.592485')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444401', 4, '2026-11-21T15:58:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444402', 3, '2026-11-21T15:52:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444403', 4, '2026-11-21T16:00:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444404', 3, '2026-11-21T15:56:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444405', 2, '2026-11-21T15:49:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444406', 4, '2026-11-21T15:52:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444407', 4, '2026-11-21T15:51:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444408', 2, '2026-11-21T16:16:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444409', 5, '2026-11-21T15:51:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444410', 5, '2026-11-21T15:56:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444411', 5, '2026-11-21T16:02:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444412', 4, '2026-11-21T16:06:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444413', 5, '2026-11-21T16:03:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444414', 2, '2026-11-21T15:57:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444415', 5, '2026-11-21T15:57:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444416', 3, '2026-11-21T16:12:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444417', 4, '2026-11-21T15:56:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444418', 3, '2026-11-21T16:14:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444419', 3, '2026-11-21T16:10:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444420', 5, '2026-11-21T16:14:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444421', 3, '2026-11-21T15:51:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444422', 4, '2026-11-21T15:49:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444423', 2, '2026-11-21T15:47:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444424', 2, '2026-11-21T16:08:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444425', 2, '2026-11-21T16:01:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444426', 3, '2026-11-21T16:09:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444427', 4, '2026-11-21T16:15:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444428', 3, '2026-11-21T16:05:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444429', 3, '2026-11-21T15:58:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('fb8965e5-4729-481c-9f76-6f80bc3a89e2', '44444444-4444-4444-4444-444444444430', 4, '2026-11-21T15:58:53.592657')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888801', 3, '2026-11-24T02:36:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888802', 3, '2026-11-24T02:18:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888803', 3, '2026-11-24T02:24:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888804', 4, '2026-11-24T02:29:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888805', 5, '2026-11-24T02:21:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888806', 4, '2026-11-24T02:18:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888807', 3, '2026-11-24T02:35:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888808', 3, '2026-11-24T02:18:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888809', 4, '2026-11-24T02:23:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888810', 4, '2026-11-24T02:15:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888811', 3, '2026-11-24T02:16:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888812', 2, '2026-11-24T02:35:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888813', 4, '2026-11-24T02:26:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888814', 2, '2026-11-24T02:28:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888815', 4, '2026-11-24T02:17:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888816', 4, '2026-11-24T02:17:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888817', 5, '2026-11-24T02:22:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b11ac345-6791-4c21-ae2c-b94da4ef7d37', '88888888-8888-8888-8888-888888888818', 2, '2026-11-24T02:16:53.592945')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444401', 4, '2026-11-21T11:37:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444402', 3, '2026-11-21T11:41:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444403', 4, '2026-11-21T11:40:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444404', 4, '2026-11-21T11:36:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444405', 4, '2026-11-21T11:38:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444406', 3, '2026-11-21T11:43:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444407', 3, '2026-11-21T11:32:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444408', 4, '2026-11-21T11:48:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444409', 4, '2026-11-21T11:45:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444410', 5, '2026-11-21T11:27:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444411', 5, '2026-11-21T11:37:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444412', 2, '2026-11-21T11:33:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444413', 2, '2026-11-21T11:45:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444414', 3, '2026-11-21T11:47:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444415', 2, '2026-11-21T11:28:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444416', 4, '2026-11-21T11:26:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444417', 4, '2026-11-21T11:24:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444418', 1, '2026-11-21T11:47:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444419', 2, '2026-11-21T11:21:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444420', 5, '2026-11-21T11:43:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444421', 2, '2026-11-21T11:22:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444422', 3, '2026-11-21T11:29:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444423', 5, '2026-11-21T11:48:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444424', 5, '2026-11-21T11:46:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444425', 5, '2026-11-21T11:35:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444426', 4, '2026-11-21T11:37:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444427', 3, '2026-11-21T11:46:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444428', 2, '2026-11-21T11:42:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444429', 4, '2026-11-21T11:48:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('f9e6ef3b-7929-49e0-842b-633859eacc6c', '44444444-4444-4444-4444-444444444430', 5, '2026-11-21T11:25:53.593120')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888801', 1, '2026-12-02T12:59:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888802', 1, '2026-12-02T13:22:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888803', 1, '2026-12-02T13:23:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888804', 1, '2026-12-02T13:16:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888805', 2, '2026-12-02T13:17:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888806', 3, '2026-12-02T13:23:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888807', 3, '2026-12-02T13:23:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888808', 4, '2026-12-02T13:09:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888809', 4, '2026-12-02T13:07:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888810', 4, '2026-12-02T13:11:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888811', 3, '2026-12-02T13:20:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888812', 4, '2026-12-02T13:10:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888813', 4, '2026-12-02T13:13:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888814', 3, '2026-12-02T13:06:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888815', 4, '2026-12-02T13:14:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888816', 2, '2026-12-02T13:13:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888817', 4, '2026-12-02T12:59:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('eafee506-029b-4623-b468-3341865c50c5', '88888888-8888-8888-8888-888888888818', 5, '2026-12-02T13:18:53.593396')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444401', 3, '2026-11-29T10:40:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444402', 4, '2026-11-29T11:05:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444403', 3, '2026-11-29T10:39:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444404', 2, '2026-11-29T10:59:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444405', 5, '2026-11-29T10:44:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444406', 3, '2026-11-29T10:52:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444407', 5, '2026-11-29T10:53:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444408', 5, '2026-11-29T10:56:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444409', 4, '2026-11-29T10:59:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444410', 5, '2026-11-29T10:42:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444411', 2, '2026-11-29T10:41:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444412', 3, '2026-11-29T10:54:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444413', 3, '2026-11-29T10:36:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444414', 1, '2026-11-29T10:39:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444415', 3, '2026-11-29T10:40:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444416', 2, '2026-11-29T10:51:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444417', 5, '2026-11-29T10:55:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444418', 3, '2026-11-29T11:03:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444419', 2, '2026-11-29T10:36:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444420', 3, '2026-11-29T11:03:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444421', 4, '2026-11-29T10:49:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444422', 5, '2026-11-29T11:04:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444423', 3, '2026-11-29T10:46:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444424', 3, '2026-11-29T10:50:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444425', 3, '2026-11-29T10:45:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444426', 5, '2026-11-29T10:43:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444427', 1, '2026-11-29T10:55:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444428', 2, '2026-11-29T10:43:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444429', 2, '2026-11-29T10:38:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('4a42cc43-2d40-40e4-963d-d830ea336ab4', '44444444-4444-4444-4444-444444444430', 3, '2026-11-29T10:38:53.593583')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888801', 3, '2026-12-03T09:35:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888802', 2, '2026-12-03T09:46:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888803', 4, '2026-12-03T09:58:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888804', 3, '2026-12-03T09:43:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888805', 4, '2026-12-03T09:34:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888806', 3, '2026-12-03T09:53:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888807', 3, '2026-12-03T09:49:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888808', 4, '2026-12-03T09:36:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888809', 3, '2026-12-03T09:41:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888810', 5, '2026-12-03T09:56:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888811', 5, '2026-12-03T10:00:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888812', 4, '2026-12-03T09:56:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888813', 4, '2026-12-03T09:50:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888814', 5, '2026-12-03T09:40:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888815', 3, '2026-12-03T09:42:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888816', 1, '2026-12-03T09:56:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888817', 4, '2026-12-03T09:49:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1704c7b9-4300-452e-839b-d36c7091bfb8', '88888888-8888-8888-8888-888888888818', 3, '2026-12-03T09:32:53.593863')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444401', 4, '2026-11-24T23:19:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444402', 2, '2026-11-24T23:28:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444403', 5, '2026-11-24T23:16:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444404', 4, '2026-11-24T23:17:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444405', 3, '2026-11-24T23:23:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444406', 5, '2026-11-24T23:01:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444407', 5, '2026-11-24T23:06:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444408', 2, '2026-11-24T23:14:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444409', 4, '2026-11-24T23:12:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444410', 1, '2026-11-24T23:07:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444411', 3, '2026-11-24T23:08:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444412', 3, '2026-11-24T23:12:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444413', 3, '2026-11-24T23:18:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444414', 3, '2026-11-24T23:03:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444415', 2, '2026-11-24T23:20:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444416', 5, '2026-11-24T23:16:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444417', 3, '2026-11-24T23:05:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444418', 2, '2026-11-24T23:02:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444419', 3, '2026-11-24T23:07:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444420', 3, '2026-11-24T23:04:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444421', 3, '2026-11-24T23:28:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444422', 5, '2026-11-24T23:07:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444423', 3, '2026-11-24T23:22:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444424', 4, '2026-11-24T23:29:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444425', 4, '2026-11-24T23:02:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444426', 3, '2026-11-24T23:19:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444427', 5, '2026-11-24T23:28:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444428', 4, '2026-11-24T23:04:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444429', 3, '2026-11-24T23:14:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('17b2cac7-b085-474a-bdec-69c25feb70c9', '44444444-4444-4444-4444-444444444430', 2, '2026-11-24T23:01:53.594043')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888801', 2, '2026-11-22T22:23:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888802', 3, '2026-11-22T22:40:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888803', 4, '2026-11-22T22:30:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888804', 3, '2026-11-22T22:42:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888805', 3, '2026-11-22T22:26:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888806', 2, '2026-11-22T22:45:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888807', 3, '2026-11-22T22:20:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888808', 2, '2026-11-22T22:32:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888809', 4, '2026-11-22T22:39:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888810', 4, '2026-11-22T22:39:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888811', 4, '2026-11-22T22:30:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888812', 2, '2026-11-22T22:22:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888813', 3, '2026-11-22T22:47:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888814', 4, '2026-11-22T22:34:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888815', 1, '2026-11-22T22:31:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888816', 5, '2026-11-22T22:19:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888817', 2, '2026-11-22T22:44:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '88888888-8888-8888-8888-888888888818', 5, '2026-11-22T22:38:53.594346')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444401', 3, '2026-11-24T07:13:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444402', 3, '2026-11-24T07:32:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444403', 3, '2026-11-24T07:26:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444404', 5, '2026-11-24T07:10:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444405', 4, '2026-11-24T07:08:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444406', 4, '2026-11-24T07:10:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444407', 3, '2026-11-24T07:14:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444408', 4, '2026-11-24T07:25:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444409', 3, '2026-11-24T07:15:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444410', 5, '2026-11-24T07:18:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444411', 2, '2026-11-24T07:08:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444412', 5, '2026-11-24T07:11:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444413', 5, '2026-11-24T07:20:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444414', 4, '2026-11-24T07:17:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444415', 3, '2026-11-24T07:23:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444416', 3, '2026-11-24T07:21:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444417', 3, '2026-11-24T07:20:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444418', 4, '2026-11-24T07:05:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444419', 5, '2026-11-24T07:20:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444420', 5, '2026-11-24T07:05:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444421', 4, '2026-11-24T07:10:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444422', 2, '2026-11-24T07:31:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444423', 4, '2026-11-24T07:17:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444424', 5, '2026-11-24T07:25:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444425', 5, '2026-11-24T07:18:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444426', 1, '2026-11-24T07:05:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444427', 5, '2026-11-24T07:28:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444428', 5, '2026-11-24T07:14:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444429', 4, '2026-11-24T07:18:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('b2600671-ca02-475c-b484-89473df4fe3f', '44444444-4444-4444-4444-444444444430', 5, '2026-11-24T07:24:53.594535')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444401', 3, '2026-11-27T21:03:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444402', 3, '2026-11-27T20:53:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444403', 5, '2026-11-27T20:44:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444404', 4, '2026-11-27T21:05:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444405', 2, '2026-11-27T20:58:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444406', 5, '2026-11-27T20:55:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444407', 3, '2026-11-27T20:53:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444408', 3, '2026-11-27T20:43:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444409', 5, '2026-11-27T20:59:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444410', 2, '2026-11-27T21:02:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444411', 1, '2026-11-27T20:38:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444412', 3, '2026-11-27T20:54:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444413', 4, '2026-11-27T20:47:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444414', 3, '2026-11-27T20:58:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444415', 1, '2026-11-27T20:40:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444416', 4, '2026-11-27T20:58:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444417', 2, '2026-11-27T20:54:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444418', 2, '2026-11-27T20:40:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444419', 3, '2026-11-27T20:44:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444420', 2, '2026-11-27T20:49:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444421', 5, '2026-11-27T20:49:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444422', 4, '2026-11-27T20:55:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444423', 2, '2026-11-27T20:41:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444424', 3, '2026-11-27T20:51:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444425', 4, '2026-11-27T21:07:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444426', 4, '2026-11-27T20:51:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444427', 4, '2026-11-27T21:04:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444428', 3, '2026-11-27T20:53:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444429', 4, '2026-11-27T20:51:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '44444444-4444-4444-4444-444444444430', 3, '2026-11-27T20:45:53.594852')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888801', 5, '2026-11-20T13:21:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888802', 4, '2026-11-20T13:07:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888803', 4, '2026-11-20T13:05:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888804', 2, '2026-11-20T13:23:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888805', 5, '2026-11-20T13:15:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888806', 3, '2026-11-20T13:06:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888807', 3, '2026-11-20T13:26:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888808', 3, '2026-11-20T13:03:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888809', 3, '2026-11-20T13:26:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888810', 4, '2026-11-20T13:17:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888811', 4, '2026-11-20T13:08:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888812', 1, '2026-11-20T13:17:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888813', 5, '2026-11-20T13:05:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888814', 4, '2026-11-20T13:11:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888815', 5, '2026-11-20T13:01:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888816', 3, '2026-11-20T13:26:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888817', 4, '2026-11-20T13:11:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('ae8d82cf-28aa-4ce5-857f-94fecea3beee', '88888888-8888-8888-8888-888888888818', 4, '2026-11-20T13:22:53.595145')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444401', 3, '2026-11-23T08:04:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444402', 2, '2026-11-23T07:40:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444403', 4, '2026-11-23T07:51:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444404', 3, '2026-11-23T08:01:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444405', 3, '2026-11-23T08:01:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444406', 5, '2026-11-23T08:00:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444407', 2, '2026-11-23T08:05:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444408', 2, '2026-11-23T07:38:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444409', 4, '2026-11-23T07:48:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444410', 3, '2026-11-23T07:52:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444411', 3, '2026-11-23T07:59:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444412', 4, '2026-11-23T07:47:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444413', 4, '2026-11-23T07:45:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444414', 4, '2026-11-23T07:49:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444415', 3, '2026-11-23T07:47:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444416', 4, '2026-11-23T08:06:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444417', 3, '2026-11-23T07:40:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444418', 3, '2026-11-23T08:02:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444419', 2, '2026-11-23T07:45:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444420', 5, '2026-11-23T07:45:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444421', 4, '2026-11-23T07:58:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444422', 5, '2026-11-23T07:50:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444423', 3, '2026-11-23T07:50:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444424', 3, '2026-11-23T07:39:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444425', 4, '2026-11-23T07:45:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444426', 4, '2026-11-23T07:41:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444427', 4, '2026-11-23T07:43:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444428', 2, '2026-11-23T08:04:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444429', 2, '2026-11-23T07:41:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('1559ec6f-e4c5-467e-8eeb-eb30c421c634', '44444444-4444-4444-4444-444444444430', 1, '2026-11-23T07:39:53.595325')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888801', 5, '2026-11-26T19:27:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888802', 4, '2026-11-26T19:11:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888803', 2, '2026-11-26T19:30:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888804', 3, '2026-11-26T19:16:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888805', 2, '2026-11-26T19:10:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888806', 4, '2026-11-26T19:10:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888807', 4, '2026-11-26T19:22:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888808', 4, '2026-11-26T19:14:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888809', 2, '2026-11-26T19:17:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888810', 4, '2026-11-26T19:13:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888811', 2, '2026-11-26T19:18:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888812', 3, '2026-11-26T19:10:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888813', 4, '2026-11-26T19:19:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888814', 3, '2026-11-26T19:26:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888815', 4, '2026-11-26T19:03:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888816', 3, '2026-11-26T19:09:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888817', 1, '2026-11-26T19:30:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('31ba5def-3067-4114-811a-fdd695ef215e', '88888888-8888-8888-8888-888888888818', 4, '2026-11-26T19:04:53.595628')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444401', 2, '2026-11-24T15:38:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444402', 4, '2026-11-24T16:02:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444403', 2, '2026-11-24T15:58:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444404', 3, '2026-11-24T16:04:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444405', 3, '2026-11-24T16:01:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444406', 5, '2026-11-24T15:50:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444407', 4, '2026-11-24T15:46:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444408', 1, '2026-11-24T15:36:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444409', 4, '2026-11-24T15:57:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444410', 2, '2026-11-24T15:40:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444411', 1, '2026-11-24T15:53:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444412', 5, '2026-11-24T16:00:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444413', 5, '2026-11-24T15:51:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444414', 5, '2026-11-24T16:00:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444415', 3, '2026-11-24T15:59:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444416', 3, '2026-11-24T15:38:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444417', 3, '2026-11-24T15:41:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444418', 5, '2026-11-24T15:46:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444419', 4, '2026-11-24T15:54:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444420', 4, '2026-11-24T15:57:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444421', 1, '2026-11-24T15:40:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444422', 4, '2026-11-24T15:49:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444423', 3, '2026-11-24T15:40:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444424', 5, '2026-11-24T15:58:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444425', 4, '2026-11-24T15:56:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444426', 1, '2026-11-24T15:54:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444427', 3, '2026-11-24T15:43:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444428', 2, '2026-11-24T15:49:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444429', 4, '2026-11-24T15:56:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('6795c734-7b45-4235-b62a-981d87eed709', '44444444-4444-4444-4444-444444444430', 4, '2026-11-24T16:02:53.595812')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888801', 5, '2026-11-28T07:53:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888802', 4, '2026-11-28T08:01:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888803', 3, '2026-11-28T07:43:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888804', 3, '2026-11-28T08:02:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888805', 3, '2026-11-28T07:56:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888806', 4, '2026-11-28T08:09:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888807', 4, '2026-11-28T07:52:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888808', 4, '2026-11-28T07:43:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888809', 1, '2026-11-28T07:46:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888810', 4, '2026-11-28T07:58:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888811', 4, '2026-11-28T08:02:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888812', 5, '2026-11-28T07:46:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888813', 4, '2026-11-28T07:49:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888814', 5, '2026-11-28T08:07:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888815', 4, '2026-11-28T07:46:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888816', 4, '2026-11-28T07:53:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888817', 3, '2026-11-28T07:49:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('0ca05f0e-5208-4add-a3a4-308b3bf760c6', '88888888-8888-8888-8888-888888888818', 5, '2026-11-28T07:49:53.596139')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888801', 3, '2026-12-02T21:56:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888802', 2, '2026-12-02T22:06:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888803', 3, '2026-12-02T21:57:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888804', 5, '2026-12-02T22:08:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888805', 1, '2026-12-02T22:15:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888806', 3, '2026-12-02T21:50:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888807', 5, '2026-12-02T22:09:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888808', 3, '2026-12-02T21:55:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888809', 4, '2026-12-02T22:11:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888810', 4, '2026-12-02T22:02:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888811', 3, '2026-12-02T21:48:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888812', 1, '2026-12-02T22:15:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888813', 1, '2026-12-02T22:15:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888814', 3, '2026-12-02T21:53:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888815', 5, '2026-12-02T22:13:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888816', 4, '2026-12-02T21:47:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888817', 5, '2026-12-02T22:08:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

INSERT INTO responses (participant_id, question_id, value, created_at) VALUES
('32eb29e3-07f4-4462-a2a6-81ed7906caa9', '88888888-8888-8888-8888-888888888818', 2, '2026-12-02T22:06:53.596340')
ON CONFLICT (participant_id, question_id) DO NOTHING;

-- Results (calculated scale scores)
INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('deb91b8c-b642-4cd4-9245-c9f6f8c7de76', '64f5c2b2-589e-496f-ad98-40142b2bafae', '33333333-3333-3333-3333-333333333331', 20, 58.33, 'Yüksek', 'Çok sosyal, enerjik ve dışa dönüksünüz. Yeni insanlarla tanışmaktan ve grup ortamlarında ön plana çıkmaktan keyif alırsınız.', '2026-11-29T04:13:53.586152')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('6a935347-c3f7-4a92-ad8f-6906ac926ff7', '64f5c2b2-589e-496f-ad98-40142b2bafae', '33333333-3333-3333-3333-333333333332', 22, 66.67, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-29T04:13:53.586152')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('a28ca9c5-619b-4483-b46b-e9dfab8ebcb2', '64f5c2b2-589e-496f-ad98-40142b2bafae', '33333333-3333-3333-3333-333333333333', 23, 70.83, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-29T04:13:53.586152')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('4083e8c3-e2ec-4920-940d-97477a06b618', '64f5c2b2-589e-496f-ad98-40142b2bafae', '33333333-3333-3333-3333-333333333334', 18, 50.0, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-29T04:13:53.586152')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('27f61bd8-6372-496c-abbb-613b4526c2cf', '64f5c2b2-589e-496f-ad98-40142b2bafae', '33333333-3333-3333-3333-333333333335', 22, 66.67, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-11-29T04:13:53.586152')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('10a678a4-4f7a-4290-b8de-7f591464314b', '6f7f424f-813f-42a8-a5ec-e132bed64f17', '77777777-7777-7777-7777-777777777771', 17, 45.83, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-11-24T00:08:53.586416')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('11b3d528-4c16-4480-9fa1-099d425250a4', '6f7f424f-813f-42a8-a5ec-e132bed64f17', '77777777-7777-7777-7777-777777777772', 20, 58.33, 'Güçlü', 'Mükemmel bir dinleyici ve iletişimcisiniz. Empati yeteneğiniz güçlüdür, farklı görüşleri değerlendirir ve açık/şeffaf iletişim kurarsınız.', '2026-11-24T00:08:53.586416')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('ee46f276-d373-4e50-a66a-aaa860dc15fa', '6f7f424f-813f-42a8-a5ec-e132bed64f17', '77777777-7777-7777-7777-777777777773', 20, 58.33, 'Güçlü', 'Hızlı, veri odaklı ve sistematik kararlar alırsınız. Belirsizliği yönetir, riskleri kabul eder ve hatalarınızdan sürekli öğrenirsiniz.', '2026-11-24T00:08:53.586416')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('e8a7736f-d843-41d0-808b-ecb22346bb35', '7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '33333333-3333-3333-3333-333333333331', 16, 41.67, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.', '2026-11-23T18:17:53.586549')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('70ff9c89-84e7-462e-970d-0ebc39984443', '7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '33333333-3333-3333-3333-333333333332', 19, 54.17, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-23T18:17:53.586549')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('2e9266ec-d62d-466d-b2c6-019e671b3a3d', '7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '33333333-3333-3333-3333-333333333333', 22, 66.67, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-23T18:17:53.586549')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('49b628ae-e79e-4b27-b997-7d44070ac206', '7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '33333333-3333-3333-3333-333333333334', 12, 25.0, 'Düşük', 'Stres altındayken sakin kalmak zorlaşabilir, duygusal dalgalanmalar sık yaşanabilir.', '2026-11-23T18:17:53.586549')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('0df3e742-d5e8-4012-9629-4851f38bb822', '7bc146e1-e9da-4b7f-8bea-0cdb2b2b6dd8', '33333333-3333-3333-3333-333333333335', 22, 66.67, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-11-23T18:17:53.586549')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('f5da2ac0-1624-46ac-9a5b-64740a80df41', '6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '77777777-7777-7777-7777-777777777771', 21, 62.5, 'Güçlü', 'İlham verici bir vizyon çizer, değişimi kucaklar ve riskleri yöneterek fırsatları değerlendirirsiniz. Takımınızı geleceğe taşırsınız.', '2026-11-27T12:41:53.586777')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('fe620b0b-0830-4933-9ac9-dbd82b1cee81', '6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '77777777-7777-7777-7777-777777777772', 20, 58.33, 'Güçlü', 'Mükemmel bir dinleyici ve iletişimcisiniz. Empati yeteneğiniz güçlüdür, farklı görüşleri değerlendirir ve açık/şeffaf iletişim kurarsınız.', '2026-11-27T12:41:53.586777')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('06be0450-414c-4b15-ad83-3c6ace56c8d3', '6ac450e7-287e-44a9-8da7-8c2e55cf63b8', '77777777-7777-7777-7777-777777777773', 18, 50.0, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-11-27T12:41:53.586777')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('0f1ca4fd-385d-47b2-ab1b-30755da3bf03', 'd2663aa9-edad-4606-979d-6990f009077f', '33333333-3333-3333-3333-333333333331', 20, 58.33, 'Yüksek', 'Çok sosyal, enerjik ve dışa dönüksünüz. Yeni insanlarla tanışmaktan ve grup ortamlarında ön plana çıkmaktan keyif alırsınız.', '2026-11-29T14:05:53.586910')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('3a166b13-b255-4726-92b9-8efbfa994a52', 'd2663aa9-edad-4606-979d-6990f009077f', '33333333-3333-3333-3333-333333333332', 20, 58.33, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-29T14:05:53.586910')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('088575bf-b4d0-4dde-b80a-a42f5ce9d7af', 'd2663aa9-edad-4606-979d-6990f009077f', '33333333-3333-3333-3333-333333333333', 21, 62.5, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-29T14:05:53.586910')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('aca1aa17-a8d7-4d32-994f-b3e62863c6cd', 'd2663aa9-edad-4606-979d-6990f009077f', '33333333-3333-3333-3333-333333333334', 21, 62.5, 'Yüksek', 'Çok sakin, dayanıklı ve olumlu bakış açılı bir yapınız vardır. Zorlukları başarıyla yönetirsiniz.', '2026-11-29T14:05:53.586910')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('941aa39b-9fb3-49f1-82f3-503acc6bec8b', 'd2663aa9-edad-4606-979d-6990f009077f', '33333333-3333-3333-3333-333333333335', 18, 50.0, 'Orta', 'Yeni fikirlere açıksınız ancak pratiklik de ön plandadır. Dengeli bir yaklaşımınız vardır.', '2026-11-29T14:05:53.586910')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('33b7c377-7ca3-498a-a418-5539ba83ec48', '3f0efec9-a9b2-4e61-9a73-560a80eff83f', '77777777-7777-7777-7777-777777777771', 16, 41.67, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-11-24T17:54:53.587133')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('2e96cdbf-981c-4a36-bd48-abc06e163312', '3f0efec9-a9b2-4e61-9a73-560a80eff83f', '77777777-7777-7777-7777-777777777772', 17, 45.83, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-11-24T17:54:53.587133')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('38c3e4b1-6471-4e86-bfbc-9db22bc2d332', '3f0efec9-a9b2-4e61-9a73-560a80eff83f', '77777777-7777-7777-7777-777777777773', 20, 58.33, 'Güçlü', 'Hızlı, veri odaklı ve sistematik kararlar alırsınız. Belirsizliği yönetir, riskleri kabul eder ve hatalarınızdan sürekli öğrenirsiniz.', '2026-11-24T17:54:53.587133')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('bf7bf36b-08f6-41aa-b267-80be101b677a', 'f47c31ba-1592-4b0d-905c-6744de47ba06', '77777777-7777-7777-7777-777777777771', 20, 58.33, 'Güçlü', 'İlham verici bir vizyon çizer, değişimi kucaklar ve riskleri yöneterek fırsatları değerlendirirsiniz. Takımınızı geleceğe taşırsınız.', '2026-11-28T08:19:53.587279')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('5ff8d650-695f-44e4-9604-c4be265a51cb', 'f47c31ba-1592-4b0d-905c-6744de47ba06', '77777777-7777-7777-7777-777777777772', 16, 41.67, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-11-28T08:19:53.587279')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('a6a7f12b-cc8d-46d4-b31f-7c5328d32439', 'f47c31ba-1592-4b0d-905c-6744de47ba06', '77777777-7777-7777-7777-777777777773', 16, 41.67, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-11-28T08:19:53.587279')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('bc7fff47-6f21-4ffe-be5d-119e86002f4e', 'e94bef6f-cfc1-485f-872a-44844e781e1d', '33333333-3333-3333-3333-333333333331', 19, 54.17, 'Yüksek', 'Çok sosyal, enerjik ve dışa dönüksünüz. Yeni insanlarla tanışmaktan ve grup ortamlarında ön plana çıkmaktan keyif alırsınız.', '2026-11-29T16:38:53.587416')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('fcc4ed54-da81-4de9-9ed2-f5484cab739d', 'e94bef6f-cfc1-485f-872a-44844e781e1d', '33333333-3333-3333-3333-333333333332', 15, 37.5, 'Orta', 'İş birliği ve bireysel başarı arasında denge kurarsınız. Gerektiğinde uyum sağlarsınız.', '2026-11-29T16:38:53.587416')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('255bb80a-bd51-4553-b316-3e11239c0a1e', 'e94bef6f-cfc1-485f-872a-44844e781e1d', '33333333-3333-3333-3333-333333333333', 22, 66.67, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-29T16:38:53.587416')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('dfe624ee-c232-4c1a-88d1-f02f17a159d3', 'e94bef6f-cfc1-485f-872a-44844e781e1d', '33333333-3333-3333-3333-333333333334', 17, 45.83, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-29T16:38:53.587416')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('d5fc2003-fe81-4080-acb4-0e35fbd53dc6', 'e94bef6f-cfc1-485f-872a-44844e781e1d', '33333333-3333-3333-3333-333333333335', 21, 62.5, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-11-29T16:38:53.587416')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('5a24a13a-97d3-40c3-804d-e71b5fc6691d', 'c517d280-2048-4598-a474-9dd7d932e5a9', '77777777-7777-7777-7777-777777777771', 20, 58.33, 'Güçlü', 'İlham verici bir vizyon çizer, değişimi kucaklar ve riskleri yöneterek fırsatları değerlendirirsiniz. Takımınızı geleceğe taşırsınız.', '2026-12-02T06:02:53.587646')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('21a644dd-ef15-4bbb-b08c-52ff0e109b5c', 'c517d280-2048-4598-a474-9dd7d932e5a9', '77777777-7777-7777-7777-777777777772', 16, 41.67, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-12-02T06:02:53.587646')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('8676dec5-4234-423d-b51b-494be34bdbb4', 'c517d280-2048-4598-a474-9dd7d932e5a9', '77777777-7777-7777-7777-777777777773', 18, 50.0, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-12-02T06:02:53.587646')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('d8fc16a3-955f-401d-80ad-eea258842d7c', 'c4a9827e-a7a4-4844-b7e8-1315f292557b', '33333333-3333-3333-3333-333333333331', 17, 45.83, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.', '2026-11-28T16:02:53.587785')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('57942908-23bc-4234-9d69-ddaa7741870c', 'c4a9827e-a7a4-4844-b7e8-1315f292557b', '33333333-3333-3333-3333-333333333332', 12, 25.0, 'Düşük', 'Kendi hedeflerinizi başkalarının üzerinde tutarsınız, rekabetçi ve eleştirici olabilirsiniz.', '2026-11-28T16:02:53.587785')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('f4d07be3-2db8-4f07-b216-a042db6ed444', 'c4a9827e-a7a4-4844-b7e8-1315f292557b', '33333333-3333-3333-3333-333333333333', 16, 41.67, 'Orta', 'Genel hatlarıyla sorumluluklarınızı yerine getirirsiniz, detaylarda bazen eksik kalabilir.', '2026-11-28T16:02:53.587785')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('a1cd46dc-7f51-408a-a60e-ccb5a21bb944', 'c4a9827e-a7a4-4844-b7e8-1315f292557b', '33333333-3333-3333-3333-333333333334', 15, 37.5, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-28T16:02:53.587785')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('9d0d0c0a-978d-4553-9cd3-4cc088831d51', 'c4a9827e-a7a4-4844-b7e8-1315f292557b', '33333333-3333-3333-3333-333333333335', 18, 50.0, 'Orta', 'Yeni fikirlere açıksınız ancak pratiklik de ön plandadır. Dengeli bir yaklaşımınız vardır.', '2026-11-28T16:02:53.587785')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('5ea15be7-6b6c-4087-8846-e55cd9ee2fa4', '4fc520af-dc1d-4cca-b5ff-207d0284c80d', '77777777-7777-7777-7777-777777777771', 17, 45.83, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-11-21T00:04:53.588012')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('6d05f0c4-7b57-40d6-835d-70fd1d357a3b', '4fc520af-dc1d-4cca-b5ff-207d0284c80d', '77777777-7777-7777-7777-777777777772', 14, 33.33, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-11-21T00:04:53.588012')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('29640d53-b932-45a2-9cd4-07ad1d87d3cb', '4fc520af-dc1d-4cca-b5ff-207d0284c80d', '77777777-7777-7777-7777-777777777773', 17, 45.83, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-11-21T00:04:53.588012')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('b352b122-4059-4ebc-8e9a-1015e3610615', '15d4c532-de80-4d53-b60d-a08c5e0ff277', '33333333-3333-3333-3333-333333333331', 22, 66.67, 'Yüksek', 'Çok sosyal, enerjik ve dışa dönüksünüz. Yeni insanlarla tanışmaktan ve grup ortamlarında ön plana çıkmaktan keyif alırsınız.', '2026-11-20T01:36:53.588153')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('aa976566-8884-41fc-9d9d-cc054f20d1e3', '15d4c532-de80-4d53-b60d-a08c5e0ff277', '33333333-3333-3333-3333-333333333332', 17, 45.83, 'Orta', 'İş birliği ve bireysel başarı arasında denge kurarsınız. Gerektiğinde uyum sağlarsınız.', '2026-11-20T01:36:53.588153')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('02539d11-51dd-4444-bcde-d620973f809f', '15d4c532-de80-4d53-b60d-a08c5e0ff277', '33333333-3333-3333-3333-333333333333', 19, 54.17, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-20T01:36:53.588153')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('0faf9afc-08b1-4293-a504-8fc468a75b65', '15d4c532-de80-4d53-b60d-a08c5e0ff277', '33333333-3333-3333-3333-333333333334', 17, 45.83, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-20T01:36:53.588153')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('267ea5a1-8602-4b42-bd5a-8c4e5664f388', '15d4c532-de80-4d53-b60d-a08c5e0ff277', '33333333-3333-3333-3333-333333333335', 18, 50.0, 'Orta', 'Yeni fikirlere açıksınız ancak pratiklik de ön plandadır. Dengeli bir yaklaşımınız vardır.', '2026-11-20T01:36:53.588153')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('f1fe7b49-a9ef-44a5-9c9b-f009fcd101b2', 'b9f041eb-50ba-482f-8412-ba271affdb70', '77777777-7777-7777-7777-777777777771', 15, 37.5, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-11-30T01:40:53.588387')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('cbe90aac-256a-4bd6-999a-213e46845d10', 'b9f041eb-50ba-482f-8412-ba271affdb70', '77777777-7777-7777-7777-777777777772', 18, 50.0, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-11-30T01:40:53.588387')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('d8f9c630-5da8-4c70-8c9a-49f0ef435bf1', 'b9f041eb-50ba-482f-8412-ba271affdb70', '77777777-7777-7777-7777-777777777773', 19, 54.17, 'Güçlü', 'Hızlı, veri odaklı ve sistematik kararlar alırsınız. Belirsizliği yönetir, riskleri kabul eder ve hatalarınızdan sürekli öğrenirsiniz.', '2026-11-30T01:40:53.588387')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('99d1c236-de5d-4072-8f46-4f8f261245af', 'cb6a5549-b389-477a-bcbe-db46bbf74168', '33333333-3333-3333-3333-333333333331', 20, 58.33, 'Yüksek', 'Çok sosyal, enerjik ve dışa dönüksünüz. Yeni insanlarla tanışmaktan ve grup ortamlarında ön plana çıkmaktan keyif alırsınız.', '2026-11-24T05:18:53.588533')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('8dec327f-0a97-4e88-91a9-b911f1d141fb', 'cb6a5549-b389-477a-bcbe-db46bbf74168', '33333333-3333-3333-3333-333333333332', 16, 41.67, 'Orta', 'İş birliği ve bireysel başarı arasında denge kurarsınız. Gerektiğinde uyum sağlarsınız.', '2026-11-24T05:18:53.588533')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('68fe5aca-e916-44f7-b0c4-9b5b0d7e9a1d', 'cb6a5549-b389-477a-bcbe-db46bbf74168', '33333333-3333-3333-3333-333333333333', 17, 45.83, 'Orta', 'Genel hatlarıyla sorumluluklarınızı yerine getirirsiniz, detaylarda bazen eksik kalabilir.', '2026-11-24T05:18:53.588533')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('f4c7da6f-e0e1-43b9-b0cf-d7f710dcd8e2', 'cb6a5549-b389-477a-bcbe-db46bbf74168', '33333333-3333-3333-3333-333333333334', 17, 45.83, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-24T05:18:53.588533')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('91fa9bf6-e455-4c3e-90c6-d785fd708765', 'cb6a5549-b389-477a-bcbe-db46bbf74168', '33333333-3333-3333-3333-333333333335', 20, 58.33, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-11-24T05:18:53.588533')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('05621bd4-7f9b-471a-ade5-d98874db4cea', 'ede8baa9-aedb-4105-9a0a-c93393f4dba4', '77777777-7777-7777-7777-777777777771', 19, 54.17, 'Güçlü', 'İlham verici bir vizyon çizer, değişimi kucaklar ve riskleri yöneterek fırsatları değerlendirirsiniz. Takımınızı geleceğe taşırsınız.', '2026-11-29T11:56:53.588774')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('53f1cc38-8cf9-49e2-a138-fe0070e4deb5', 'ede8baa9-aedb-4105-9a0a-c93393f4dba4', '77777777-7777-7777-7777-777777777772', 20, 58.33, 'Güçlü', 'Mükemmel bir dinleyici ve iletişimcisiniz. Empati yeteneğiniz güçlüdür, farklı görüşleri değerlendirir ve açık/şeffaf iletişim kurarsınız.', '2026-11-29T11:56:53.588774')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('6361de77-c25a-4c53-ae4e-87cd824aaae4', 'ede8baa9-aedb-4105-9a0a-c93393f4dba4', '77777777-7777-7777-7777-777777777773', 17, 45.83, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-11-29T11:56:53.588774')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('811ca552-17da-4014-885f-66516c3e74db', '9b8797c4-c913-4fa8-8098-a6c4a157391a', '33333333-3333-3333-3333-333333333331', 18, 50.0, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.', '2026-12-01T18:58:53.588928')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('e389c334-d155-4c8a-ad39-2786570be527', '9b8797c4-c913-4fa8-8098-a6c4a157391a', '33333333-3333-3333-3333-333333333332', 17, 45.83, 'Orta', 'İş birliği ve bireysel başarı arasında denge kurarsınız. Gerektiğinde uyum sağlarsınız.', '2026-12-01T18:58:53.588928')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('6f442211-ab3d-460a-bf44-2223509da3f4', '9b8797c4-c913-4fa8-8098-a6c4a157391a', '33333333-3333-3333-3333-333333333333', 17, 45.83, 'Orta', 'Genel hatlarıyla sorumluluklarınızı yerine getirirsiniz, detaylarda bazen eksik kalabilir.', '2026-12-01T18:58:53.588928')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('f49c452c-4d11-44d1-87c5-36099b8e80f1', '9b8797c4-c913-4fa8-8098-a6c4a157391a', '33333333-3333-3333-3333-333333333334', 22, 66.67, 'Yüksek', 'Çok sakin, dayanıklı ve olumlu bakış açılı bir yapınız vardır. Zorlukları başarıyla yönetirsiniz.', '2026-12-01T18:58:53.588928')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('46f22f6b-6494-445b-a884-57b879130f88', '9b8797c4-c913-4fa8-8098-a6c4a157391a', '33333333-3333-3333-3333-333333333335', 22, 66.67, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-12-01T18:58:53.588928')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('48b1553b-09dd-4469-bb63-ddf53035b62f', '6433232f-d985-40a2-a529-705b04e3c2bc', '77777777-7777-7777-7777-777777777771', 14, 33.33, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-12-02T06:59:53.589171')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('8da51362-de54-4247-a97d-c50370cbee30', '6433232f-d985-40a2-a529-705b04e3c2bc', '77777777-7777-7777-7777-777777777772', 22, 66.67, 'Güçlü', 'Mükemmel bir dinleyici ve iletişimcisiniz. Empati yeteneğiniz güçlüdür, farklı görüşleri değerlendirir ve açık/şeffaf iletişim kurarsınız.', '2026-12-02T06:59:53.589171')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('fce8d3f3-d4de-4cec-88fc-31bdc5c7e674', '6433232f-d985-40a2-a529-705b04e3c2bc', '77777777-7777-7777-7777-777777777773', 18, 50.0, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-12-02T06:59:53.589171')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('37097dd0-153f-4e73-ab4c-c7b95cb431d1', 'cf89c2c3-2012-4d02-abf4-4254d83513e6', '33333333-3333-3333-3333-333333333331', 19, 54.17, 'Yüksek', 'Çok sosyal, enerjik ve dışa dönüksünüz. Yeni insanlarla tanışmaktan ve grup ortamlarında ön plana çıkmaktan keyif alırsınız.', '2026-11-30T07:30:53.589799')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('3d528c8c-75f8-4a6d-8376-d5c0ece35426', 'cf89c2c3-2012-4d02-abf4-4254d83513e6', '33333333-3333-3333-3333-333333333332', 22, 66.67, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-30T07:30:53.589799')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('3b6167cf-4fa6-4c61-94a6-69a40637648f', 'cf89c2c3-2012-4d02-abf4-4254d83513e6', '33333333-3333-3333-3333-333333333333', 17, 45.83, 'Orta', 'Genel hatlarıyla sorumluluklarınızı yerine getirirsiniz, detaylarda bazen eksik kalabilir.', '2026-11-30T07:30:53.589799')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('8b1acf25-2c22-4422-9563-965a1a5765c2', 'cf89c2c3-2012-4d02-abf4-4254d83513e6', '33333333-3333-3333-3333-333333333334', 24, 75.0, 'Yüksek', 'Çok sakin, dayanıklı ve olumlu bakış açılı bir yapınız vardır. Zorlukları başarıyla yönetirsiniz.', '2026-11-30T07:30:53.589799')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('d09c12a2-f9e2-4288-a69f-4d56f3790037', 'cf89c2c3-2012-4d02-abf4-4254d83513e6', '33333333-3333-3333-3333-333333333335', 20, 58.33, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-11-30T07:30:53.589799')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('57209a6b-01b6-43dd-b8c0-8eb6e1e3606d', 'f11d797a-9605-4609-9261-8dc3860cd512', '77777777-7777-7777-7777-777777777771', 19, 54.17, 'Güçlü', 'İlham verici bir vizyon çizer, değişimi kucaklar ve riskleri yöneterek fırsatları değerlendirirsiniz. Takımınızı geleceğe taşırsınız.', '2026-11-23T07:27:53.590054')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('db897a4b-29aa-4a0b-a3ff-af1bf692cd43', 'f11d797a-9605-4609-9261-8dc3860cd512', '77777777-7777-7777-7777-777777777772', 17, 45.83, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-11-23T07:27:53.590054')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('0cd4b01d-f008-45d6-a263-0fad8e522260', 'f11d797a-9605-4609-9261-8dc3860cd512', '77777777-7777-7777-7777-777777777773', 19, 54.17, 'Güçlü', 'Hızlı, veri odaklı ve sistematik kararlar alırsınız. Belirsizliği yönetir, riskleri kabul eder ve hatalarınızdan sürekli öğrenirsiniz.', '2026-11-23T07:27:53.590054')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('b12fa088-3748-480b-8430-500f4d0a908b', '2ebe1fc3-7898-4127-a3a0-8d5c12363632', '33333333-3333-3333-3333-333333333331', 19, 54.17, 'Yüksek', 'Çok sosyal, enerjik ve dışa dönüksünüz. Yeni insanlarla tanışmaktan ve grup ortamlarında ön plana çıkmaktan keyif alırsınız.', '2026-11-22T12:57:53.590209')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('a02dcd3c-3681-4cf3-891e-6e4adab49861', '2ebe1fc3-7898-4127-a3a0-8d5c12363632', '33333333-3333-3333-3333-333333333332', 16, 41.67, 'Orta', 'İş birliği ve bireysel başarı arasında denge kurarsınız. Gerektiğinde uyum sağlarsınız.', '2026-11-22T12:57:53.590209')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('ff123ce1-edc5-41e2-a4d1-8582f756ace1', '2ebe1fc3-7898-4127-a3a0-8d5c12363632', '33333333-3333-3333-3333-333333333333', 16, 41.67, 'Orta', 'Genel hatlarıyla sorumluluklarınızı yerine getirirsiniz, detaylarda bazen eksik kalabilir.', '2026-11-22T12:57:53.590209')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('eec0bfe6-b293-427a-88e2-3f6610d893c3', '2ebe1fc3-7898-4127-a3a0-8d5c12363632', '33333333-3333-3333-3333-333333333334', 15, 37.5, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-22T12:57:53.590209')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('3c0610d0-d327-422c-9fd6-8911ba73e9fa', '2ebe1fc3-7898-4127-a3a0-8d5c12363632', '33333333-3333-3333-3333-333333333335', 18, 50.0, 'Orta', 'Yeni fikirlere açıksınız ancak pratiklik de ön plandadır. Dengeli bir yaklaşımınız vardır.', '2026-11-22T12:57:53.590209')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('e517cfb7-67b7-4472-a647-fe0ddfefc90e', 'afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '33333333-3333-3333-3333-333333333331', 19, 54.17, 'Yüksek', 'Çok sosyal, enerjik ve dışa dönüksünüz. Yeni insanlarla tanışmaktan ve grup ortamlarında ön plana çıkmaktan keyif alırsınız.', '2026-11-27T06:13:53.590465')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('c5addc03-0285-463c-9a02-fe0e312e7d31', 'afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '33333333-3333-3333-3333-333333333332', 16, 41.67, 'Orta', 'İş birliği ve bireysel başarı arasında denge kurarsınız. Gerektiğinde uyum sağlarsınız.', '2026-11-27T06:13:53.590465')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('95232bf0-7dbb-4321-ab70-b1315c99c9f9', 'afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '33333333-3333-3333-3333-333333333333', 19, 54.17, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-27T06:13:53.590465')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('1245c6ee-3719-4c02-9f44-44197ed0eb51', 'afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '33333333-3333-3333-3333-333333333334', 18, 50.0, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-27T06:13:53.590465')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('07de45f2-0595-44c8-94c1-e95efad4f013', 'afd6efd8-b1e4-4dcb-9855-1ef3ba047d16', '33333333-3333-3333-3333-333333333335', 17, 45.83, 'Orta', 'Yeni fikirlere açıksınız ancak pratiklik de ön plandadır. Dengeli bir yaklaşımınız vardır.', '2026-11-27T06:13:53.590465')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('379dcedf-1731-4a65-8ff3-6db52baa9775', '9a91d256-1aef-42ad-b63f-3ca0b5e73192', '77777777-7777-7777-7777-777777777771', 17, 45.83, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-11-23T17:30:53.590723')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('1259f6f2-ea62-4fb7-adaf-3b23286b1a4a', '9a91d256-1aef-42ad-b63f-3ca0b5e73192', '77777777-7777-7777-7777-777777777772', 16, 41.67, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-11-23T17:30:53.590723')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('715e28f6-c598-4370-9665-2bf34a92bdc3', '9a91d256-1aef-42ad-b63f-3ca0b5e73192', '77777777-7777-7777-7777-777777777773', 23, 70.83, 'Güçlü', 'Hızlı, veri odaklı ve sistematik kararlar alırsınız. Belirsizliği yönetir, riskleri kabul eder ve hatalarınızdan sürekli öğrenirsiniz.', '2026-11-23T17:30:53.590723')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('7b2e09c6-f54b-4424-8a3f-c7c6a701b2ed', 'c4fcbf9d-de25-4143-be67-3775529524bb', '33333333-3333-3333-3333-333333333331', 17, 45.83, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.', '2026-11-28T00:02:53.590881')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('769eeef6-4d9f-4572-b176-559699908c91', 'c4fcbf9d-de25-4143-be67-3775529524bb', '33333333-3333-3333-3333-333333333332', 15, 37.5, 'Orta', 'İş birliği ve bireysel başarı arasında denge kurarsınız. Gerektiğinde uyum sağlarsınız.', '2026-11-28T00:02:53.590881')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('e8c72427-57f7-42d5-8a3d-ab527ce3e1a9', 'c4fcbf9d-de25-4143-be67-3775529524bb', '33333333-3333-3333-3333-333333333333', 20, 58.33, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-28T00:02:53.590881')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('67eb4657-aad5-4786-9584-0b7a0dc9c916', 'c4fcbf9d-de25-4143-be67-3775529524bb', '33333333-3333-3333-3333-333333333334', 18, 50.0, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-28T00:02:53.590881')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('d76e0895-8f81-49f4-ba3b-1c6e3584c8d4', 'c4fcbf9d-de25-4143-be67-3775529524bb', '33333333-3333-3333-3333-333333333335', 13, 29.17, 'Orta', 'Yeni fikirlere açıksınız ancak pratiklik de ön plandadır. Dengeli bir yaklaşımınız vardır.', '2026-11-28T00:02:53.590881')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('90abd0c0-932e-4ca0-a54d-ab18d01a8452', 'b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '77777777-7777-7777-7777-777777777771', 13, 29.17, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-11-30T01:01:53.591151')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('7dcb4d07-bd94-4211-a45b-b4404bcea791', 'b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '77777777-7777-7777-7777-777777777772', 19, 54.17, 'Güçlü', 'Mükemmel bir dinleyici ve iletişimcisiniz. Empati yeteneğiniz güçlüdür, farklı görüşleri değerlendirir ve açık/şeffaf iletişim kurarsınız.', '2026-11-30T01:01:53.591151')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('7d5f1585-8bc2-480a-a8b6-d4d9a885aec2', 'b2b7a1f4-e579-4139-b3d7-01eb1b6e0b09', '77777777-7777-7777-7777-777777777773', 11, 20.83, 'Gelişim Alanı', 'Karar verme süreciniz belirsizlik ve tereddüt içeriyor. Veriye dayalı analiz ve risk kabulü konusunda kendinizi geliştirebilirsiniz.', '2026-11-30T01:01:53.591151')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('fbf59c94-2928-4b54-bc8e-63b1bcde9bbe', 'cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '33333333-3333-3333-3333-333333333331', 13, 29.17, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.', '2026-11-22T22:48:53.591314')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('e30cd4c2-1749-42b6-8721-d22a22b92e93', 'cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '33333333-3333-3333-3333-333333333332', 19, 54.17, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-22T22:48:53.591314')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('6dd899d0-2de8-4ba6-bbc4-aee3e1dff7d3', 'cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '33333333-3333-3333-3333-333333333333', 20, 58.33, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-22T22:48:53.591314')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('963cb7c5-9e8b-4244-9749-8ef577856837', 'cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '33333333-3333-3333-3333-333333333334', 17, 45.83, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-22T22:48:53.591314')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('46c7cb4f-51d1-4a71-bdaf-6dde2a1b4dec', 'cc5d979a-9ad1-4561-989f-692a5bc6c4c2', '33333333-3333-3333-3333-333333333335', 19, 54.17, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-11-22T22:48:53.591314')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('37110c52-bd76-40dc-a1af-e2ef05b8d54f', '5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '77777777-7777-7777-7777-777777777771', 15, 37.5, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-12-02T10:57:53.591582')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('282917b8-7b05-45c7-87af-27a8805a9ad0', '5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '77777777-7777-7777-7777-777777777772', 16, 41.67, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-12-02T10:57:53.591582')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('1603127b-f758-42d6-be93-5fbd14b5cb7e', '5836c7bd-81cd-41f0-ba0c-f61a4e14d84e', '77777777-7777-7777-7777-777777777773', 18, 50.0, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-12-02T10:57:53.591582')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('5fd84d69-981d-416a-a15b-86f2efb894d0', '3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '33333333-3333-3333-3333-333333333331', 18, 50.0, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.', '2026-12-03T12:05:53.591746')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('5aeb806b-e4d8-4fec-99e2-6f7c05d14457', '3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '33333333-3333-3333-3333-333333333332', 18, 50.0, 'Orta', 'İş birliği ve bireysel başarı arasında denge kurarsınız. Gerektiğinde uyum sağlarsınız.', '2026-12-03T12:05:53.591746')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('849ccf0a-f3ba-4c95-a34b-ae90a5968699', '3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '33333333-3333-3333-3333-333333333333', 18, 50.0, 'Orta', 'Genel hatlarıyla sorumluluklarınızı yerine getirirsiniz, detaylarda bazen eksik kalabilir.', '2026-12-03T12:05:53.591746')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('27f0ee26-4366-4e5d-b5c8-32aa65aeaff4', '3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '33333333-3333-3333-3333-333333333334', 18, 50.0, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-12-03T12:05:53.591746')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('0349a5cb-86a4-4cfe-a2c8-112a374c0870', '3a7d603f-c00e-44bd-b4c9-b88cb819c9d2', '33333333-3333-3333-3333-333333333335', 21, 62.5, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-12-03T12:05:53.591746')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('3af7d165-b61e-494d-999e-a9153a17cfba', '3832e130-85b6-4271-b230-e0d9cf233d79', '77777777-7777-7777-7777-777777777771', 18, 50.0, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-11-25T21:24:53.592030')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('2b6af44a-806c-4bb1-9d43-cbf032f8256c', '3832e130-85b6-4271-b230-e0d9cf233d79', '77777777-7777-7777-7777-777777777772', 17, 45.83, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-11-25T21:24:53.592030')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('05b9fde7-3806-4a77-97c8-2ae59cd5398f', '3832e130-85b6-4271-b230-e0d9cf233d79', '77777777-7777-7777-7777-777777777773', 21, 62.5, 'Güçlü', 'Hızlı, veri odaklı ve sistematik kararlar alırsınız. Belirsizliği yönetir, riskleri kabul eder ve hatalarınızdan sürekli öğrenirsiniz.', '2026-11-25T21:24:53.592030')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('03388359-7a0f-46c3-a188-96f5939303b1', '885b3acd-3a11-434a-81a3-f4e7b58c41a2', '33333333-3333-3333-3333-333333333331', 18, 50.0, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.', '2026-11-22T19:21:53.592201')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('0e1a9029-6157-4568-933f-2d0585d968be', '885b3acd-3a11-434a-81a3-f4e7b58c41a2', '33333333-3333-3333-3333-333333333332', 23, 70.83, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-22T19:21:53.592201')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('d68b9e3a-eef3-47c4-ba14-d4e283c816cd', '885b3acd-3a11-434a-81a3-f4e7b58c41a2', '33333333-3333-3333-3333-333333333333', 23, 70.83, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-22T19:21:53.592201')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('3042c417-19ac-4476-ab30-093d78acd4df', '885b3acd-3a11-434a-81a3-f4e7b58c41a2', '33333333-3333-3333-3333-333333333334', 19, 54.17, 'Yüksek', 'Çok sakin, dayanıklı ve olumlu bakış açılı bir yapınız vardır. Zorlukları başarıyla yönetirsiniz.', '2026-11-22T19:21:53.592201')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('b2fd7250-0e6d-4014-a337-6fdb5299a030', '885b3acd-3a11-434a-81a3-f4e7b58c41a2', '33333333-3333-3333-3333-333333333335', 17, 45.83, 'Orta', 'Yeni fikirlere açıksınız ancak pratiklik de ön plandadır. Dengeli bir yaklaşımınız vardır.', '2026-11-22T19:21:53.592201')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('11157b05-c5d7-4b49-9d65-a41f6b1017a6', 'c5134285-492e-4efa-b74d-802812560469', '77777777-7777-7777-7777-777777777771', 18, 50.0, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-11-27T16:22:53.592485')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('00b2fe8f-f497-4688-af45-9245f10bb920', 'c5134285-492e-4efa-b74d-802812560469', '77777777-7777-7777-7777-777777777772', 15, 37.5, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-11-27T16:22:53.592485')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('b397438c-1523-409f-89d0-727d1d4b5a92', 'c5134285-492e-4efa-b74d-802812560469', '77777777-7777-7777-7777-777777777773', 14, 33.33, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-11-27T16:22:53.592485')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('ca18d4bf-c900-4f65-87e9-cf7a4facb104', 'fb8965e5-4729-481c-9f76-6f80bc3a89e2', '33333333-3333-3333-3333-333333333331', 16, 41.67, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.', '2026-11-21T16:25:53.592657')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('9b27c363-eecf-447f-8e9b-011b1711eefd', 'fb8965e5-4729-481c-9f76-6f80bc3a89e2', '33333333-3333-3333-3333-333333333332', 23, 70.83, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-21T16:25:53.592657')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('9ca524d5-28db-4fbd-87d8-72833ebd3a9e', 'fb8965e5-4729-481c-9f76-6f80bc3a89e2', '33333333-3333-3333-3333-333333333333', 22, 66.67, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-21T16:25:53.592657')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('2153d39a-435f-4143-9ce1-9f5a3aa20a9a', 'fb8965e5-4729-481c-9f76-6f80bc3a89e2', '33333333-3333-3333-3333-333333333334', 17, 45.83, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-21T16:25:53.592657')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('1bc665ef-5fd3-4525-b2c9-afed95ff9669', 'fb8965e5-4729-481c-9f76-6f80bc3a89e2', '33333333-3333-3333-3333-333333333335', 19, 54.17, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-11-21T16:25:53.592657')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('5eae543e-593a-42e7-a42d-0098b144475b', 'b11ac345-6791-4c21-ae2c-b94da4ef7d37', '77777777-7777-7777-7777-777777777771', 18, 50.0, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-11-24T02:59:53.592945')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('0bf9b2da-dcaf-4627-80f5-6bf995dc529b', 'b11ac345-6791-4c21-ae2c-b94da4ef7d37', '77777777-7777-7777-7777-777777777772', 17, 45.83, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-11-24T02:59:53.592945')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('e9fc0491-79c3-49c7-857d-df4cf04bccc2', 'b11ac345-6791-4c21-ae2c-b94da4ef7d37', '77777777-7777-7777-7777-777777777773', 25, 79.17, 'Güçlü', 'Hızlı, veri odaklı ve sistematik kararlar alırsınız. Belirsizliği yönetir, riskleri kabul eder ve hatalarınızdan sürekli öğrenirsiniz.', '2026-11-24T02:59:53.592945')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('2c055553-eb65-41e2-b818-6beaca848ecc', 'f9e6ef3b-7929-49e0-842b-633859eacc6c', '33333333-3333-3333-3333-333333333331', 20, 58.33, 'Yüksek', 'Çok sosyal, enerjik ve dışa dönüksünüz. Yeni insanlarla tanışmaktan ve grup ortamlarında ön plana çıkmaktan keyif alırsınız.', '2026-11-21T11:43:53.593120')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('be76284c-ffd4-426a-80f2-d4f476161893', 'f9e6ef3b-7929-49e0-842b-633859eacc6c', '33333333-3333-3333-3333-333333333332', 17, 45.83, 'Orta', 'İş birliği ve bireysel başarı arasında denge kurarsınız. Gerektiğinde uyum sağlarsınız.', '2026-11-21T11:43:53.593120')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('ab347507-f9fc-41e1-be77-f01efa7a8b8f', 'f9e6ef3b-7929-49e0-842b-633859eacc6c', '33333333-3333-3333-3333-333333333333', 14, 33.33, 'Orta', 'Genel hatlarıyla sorumluluklarınızı yerine getirirsiniz, detaylarda bazen eksik kalabilir.', '2026-11-21T11:43:53.593120')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('8dff1e0d-d13c-4491-8276-029fb690176f', 'f9e6ef3b-7929-49e0-842b-633859eacc6c', '33333333-3333-3333-3333-333333333334', 16, 41.67, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-21T11:43:53.593120')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('afe18194-30d3-4deb-bd5e-b7ef93bf4e2f', 'f9e6ef3b-7929-49e0-842b-633859eacc6c', '33333333-3333-3333-3333-333333333335', 19, 54.17, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-11-21T11:43:53.593120')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('4f36be97-bd37-458a-a1cb-be4eb0cedaea', 'eafee506-029b-4623-b468-3341865c50c5', '77777777-7777-7777-7777-777777777771', 17, 45.83, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-12-02T13:22:53.593396')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('2e8db361-1aa3-4eab-ab8d-2a2acde97045', 'eafee506-029b-4623-b468-3341865c50c5', '77777777-7777-7777-7777-777777777772', 20, 58.33, 'Güçlü', 'Mükemmel bir dinleyici ve iletişimcisiniz. Empati yeteneğiniz güçlüdür, farklı görüşleri değerlendirir ve açık/şeffaf iletişim kurarsınız.', '2026-12-02T13:22:53.593396')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('20db98b8-76c9-4c07-b753-afcfc2b15be2', 'eafee506-029b-4623-b468-3341865c50c5', '77777777-7777-7777-7777-777777777773', 18, 50.0, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-12-02T13:22:53.593396')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('c4d358a1-242e-4ec6-b4b7-08ed1b940c79', '4a42cc43-2d40-40e4-963d-d830ea336ab4', '33333333-3333-3333-3333-333333333331', 20, 58.33, 'Yüksek', 'Çok sosyal, enerjik ve dışa dönüksünüz. Yeni insanlarla tanışmaktan ve grup ortamlarında ön plana çıkmaktan keyif alırsınız.', '2026-11-29T11:14:53.593583')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('c2dfd38a-77dd-4a01-b65b-7d993c1b730c', '4a42cc43-2d40-40e4-963d-d830ea336ab4', '33333333-3333-3333-3333-333333333332', 22, 66.67, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-29T11:14:53.593583')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('22284661-0cbe-4994-b86e-df35fa70ce35', '4a42cc43-2d40-40e4-963d-d830ea336ab4', '33333333-3333-3333-3333-333333333333', 19, 54.17, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-29T11:14:53.593583')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('5e6a6b3c-0331-41aa-9a25-a1ea6ac328a9', '4a42cc43-2d40-40e4-963d-d830ea336ab4', '33333333-3333-3333-3333-333333333334', 18, 50.0, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-29T11:14:53.593583')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('dffda26b-5ba3-4734-90b2-6fee0540f9fa', '4a42cc43-2d40-40e4-963d-d830ea336ab4', '33333333-3333-3333-3333-333333333335', 14, 33.33, 'Orta', 'Yeni fikirlere açıksınız ancak pratiklik de ön plandadır. Dengeli bir yaklaşımınız vardır.', '2026-11-29T11:14:53.593583')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('eaa67d1b-b20e-499c-ab1b-dc9c21d5d877', '1704c7b9-4300-452e-839b-d36c7091bfb8', '77777777-7777-7777-7777-777777777771', 21, 62.5, 'Güçlü', 'İlham verici bir vizyon çizer, değişimi kucaklar ve riskleri yöneterek fırsatları değerlendirirsiniz. Takımınızı geleceğe taşırsınız.', '2026-12-03T09:51:53.593863')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('ea364b99-a12e-456a-8807-26345d99049d', '1704c7b9-4300-452e-839b-d36c7091bfb8', '77777777-7777-7777-7777-777777777772', 20, 58.33, 'Güçlü', 'Mükemmel bir dinleyici ve iletişimcisiniz. Empati yeteneğiniz güçlüdür, farklı görüşleri değerlendirir ve açık/şeffaf iletişim kurarsınız.', '2026-12-03T09:51:53.593863')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('bcc166d8-02b9-4208-90de-7a214848bb73', '1704c7b9-4300-452e-839b-d36c7091bfb8', '77777777-7777-7777-7777-777777777773', 16, 41.67, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-12-03T09:51:53.593863')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('dbb5c298-e80b-4919-b0c9-10a9c184f87e', '17b2cac7-b085-474a-bdec-69c25feb70c9', '33333333-3333-3333-3333-333333333331', 15, 37.5, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.', '2026-11-24T23:42:53.594043')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('c55b672d-d08d-41e7-ac61-8c9a84408161', '17b2cac7-b085-474a-bdec-69c25feb70c9', '33333333-3333-3333-3333-333333333332', 20, 58.33, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-24T23:42:53.594043')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('01c739c6-9c02-444d-b1a9-bce00be41b02', '17b2cac7-b085-474a-bdec-69c25feb70c9', '33333333-3333-3333-3333-333333333333', 14, 33.33, 'Orta', 'Genel hatlarıyla sorumluluklarınızı yerine getirirsiniz, detaylarda bazen eksik kalabilir.', '2026-11-24T23:42:53.594043')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('2153e486-4053-481f-863c-c4c7c3c7847d', '17b2cac7-b085-474a-bdec-69c25feb70c9', '33333333-3333-3333-3333-333333333334', 19, 54.17, 'Yüksek', 'Çok sakin, dayanıklı ve olumlu bakış açılı bir yapınız vardır. Zorlukları başarıyla yönetirsiniz.', '2026-11-24T23:42:53.594043')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('f2088f4d-cb45-4388-88e3-eda7d4059156', '17b2cac7-b085-474a-bdec-69c25feb70c9', '33333333-3333-3333-3333-333333333335', 21, 62.5, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-11-24T23:42:53.594043')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('8d128d0c-661f-47a8-a6d1-ded9f176c184', '0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '77777777-7777-7777-7777-777777777771', 19, 54.17, 'Güçlü', 'İlham verici bir vizyon çizer, değişimi kucaklar ve riskleri yöneterek fırsatları değerlendirirsiniz. Takımınızı geleceğe taşırsınız.', '2026-11-22T22:34:53.594346')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('2efd2ab5-2a7c-429d-8e97-456a367fb406', '0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '77777777-7777-7777-7777-777777777772', 15, 37.5, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-11-22T22:34:53.594346')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('c4214e38-7e79-4784-b73f-69ffa8443193', '0764362e-59e6-4d5c-9315-0b4db5e5cbaa', '77777777-7777-7777-7777-777777777773', 14, 33.33, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-11-22T22:34:53.594346')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('c3bedd92-9d10-4605-b5fd-2f3add68ea03', 'b2600671-ca02-475c-b484-89473df4fe3f', '33333333-3333-3333-3333-333333333331', 20, 58.33, 'Yüksek', 'Çok sosyal, enerjik ve dışa dönüksünüz. Yeni insanlarla tanışmaktan ve grup ortamlarında ön plana çıkmaktan keyif alırsınız.', '2026-11-24T07:39:53.594535')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('18d24336-c127-4ce3-81f9-1906ca3e6372', 'b2600671-ca02-475c-b484-89473df4fe3f', '33333333-3333-3333-3333-333333333332', 22, 66.67, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-24T07:39:53.594535')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('416313e1-c542-4f2b-8a5e-1a06008143b6', 'b2600671-ca02-475c-b484-89473df4fe3f', '33333333-3333-3333-3333-333333333333', 22, 66.67, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-24T07:39:53.594535')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('95270794-719a-44cd-a64a-7fe16be49bfb', 'b2600671-ca02-475c-b484-89473df4fe3f', '33333333-3333-3333-3333-333333333334', 15, 37.5, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-24T07:39:53.594535')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('05d7a433-cb44-4e18-8d50-16026e2f19ac', 'b2600671-ca02-475c-b484-89473df4fe3f', '33333333-3333-3333-3333-333333333335', 27, 87.5, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-11-24T07:39:53.594535')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('d55fcaff-a0e9-469e-8a76-295fac37f9c5', '20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '33333333-3333-3333-3333-333333333331', 14, 33.33, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.', '2026-11-27T21:01:53.594852')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('e0bcbcfb-98d7-4461-8c13-92309f39a5f6', '20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '33333333-3333-3333-3333-333333333332', 21, 62.5, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-27T21:01:53.594852')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('0f10ffe7-cde7-4b79-b3d8-282b66b642c9', '20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '33333333-3333-3333-3333-333333333333', 14, 33.33, 'Orta', 'Genel hatlarıyla sorumluluklarınızı yerine getirirsiniz, detaylarda bazen eksik kalabilir.', '2026-11-27T21:01:53.594852')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('c0257264-6c05-4b9d-82b2-e91f438289a6', '20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '33333333-3333-3333-3333-333333333334', 17, 45.83, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-27T21:01:53.594852')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('3eb150e6-4ae6-47b1-a5d9-27634b729b50', '20694ebe-e48d-4c8c-a536-a3d2ca20ea2b', '33333333-3333-3333-3333-333333333335', 18, 50.0, 'Orta', 'Yeni fikirlere açıksınız ancak pratiklik de ön plandadır. Dengeli bir yaklaşımınız vardır.', '2026-11-27T21:01:53.594852')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('782a86f5-7cef-45b8-adf9-0fcffa6a19b6', 'ae8d82cf-28aa-4ce5-857f-94fecea3beee', '77777777-7777-7777-7777-777777777771', 23, 70.83, 'Güçlü', 'İlham verici bir vizyon çizer, değişimi kucaklar ve riskleri yöneterek fırsatları değerlendirirsiniz. Takımınızı geleceğe taşırsınız.', '2026-11-20T13:32:53.595145')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('afb426de-2544-446d-9831-f5d0bd26f86a', 'ae8d82cf-28aa-4ce5-857f-94fecea3beee', '77777777-7777-7777-7777-777777777772', 16, 41.67, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-11-20T13:32:53.595145')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('681359f9-34c5-4cd8-9dad-5fc4e7c3eca5', 'ae8d82cf-28aa-4ce5-857f-94fecea3beee', '77777777-7777-7777-7777-777777777773', 21, 62.5, 'Güçlü', 'Hızlı, veri odaklı ve sistematik kararlar alırsınız. Belirsizliği yönetir, riskleri kabul eder ve hatalarınızdan sürekli öğrenirsiniz.', '2026-11-20T13:32:53.595145')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('74441b8b-fc11-4118-87c2-8851a386be4a', '1559ec6f-e4c5-467e-8eeb-eb30c421c634', '33333333-3333-3333-3333-333333333331', 14, 33.33, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.', '2026-11-23T08:06:53.595325')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('e898d049-2d27-4f43-8d83-db8d680294b4', '1559ec6f-e4c5-467e-8eeb-eb30c421c634', '33333333-3333-3333-3333-333333333332', 20, 58.33, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-23T08:06:53.595325')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('91d15ed9-11c2-4bbf-bdf4-d54839abac7f', '1559ec6f-e4c5-467e-8eeb-eb30c421c634', '33333333-3333-3333-3333-333333333333', 19, 54.17, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-23T08:06:53.595325')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('d1e5566d-6a44-49fd-8863-bbcf7e355224', '1559ec6f-e4c5-467e-8eeb-eb30c421c634', '33333333-3333-3333-3333-333333333334', 16, 41.67, 'Orta', 'Genelde dengeilisiniz, yoğun dönemlerde bazen gerilim hissedebilirsiniz.', '2026-11-23T08:06:53.595325')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('bceac300-ac91-4008-a5d2-3837f05c5fab', '1559ec6f-e4c5-467e-8eeb-eb30c421c634', '33333333-3333-3333-3333-333333333335', 17, 45.83, 'Orta', 'Yeni fikirlere açıksınız ancak pratiklik de ön plandadır. Dengeli bir yaklaşımınız vardır.', '2026-11-23T08:06:53.595325')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('b9b21ffd-9dcd-4bb8-a5f7-9b4b045eec36', '31ba5def-3067-4114-811a-fdd695ef215e', '77777777-7777-7777-7777-777777777771', 16, 41.67, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-11-26T19:36:53.595628')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('4bd473e1-e954-48d6-b49b-dc523ff3dbbd', '31ba5def-3067-4114-811a-fdd695ef215e', '77777777-7777-7777-7777-777777777772', 21, 62.5, 'Güçlü', 'Mükemmel bir dinleyici ve iletişimcisiniz. Empati yeteneğiniz güçlüdür, farklı görüşleri değerlendirir ve açık/şeffaf iletişim kurarsınız.', '2026-11-26T19:36:53.595628')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('7574cb04-e36b-4446-9a03-3c517ef93d72', '31ba5def-3067-4114-811a-fdd695ef215e', '77777777-7777-7777-7777-777777777773', 17, 45.83, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-11-26T19:36:53.595628')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('1fffced0-24c3-40a5-8142-e4769450cb44', '6795c734-7b45-4235-b62a-981d87eed709', '33333333-3333-3333-3333-333333333331', 17, 45.83, 'Orta', 'Sosyal durumlarda dengeilisiniz; hem grup hem de bireysel çalışmalara uyum sağlarsınız.', '2026-11-24T16:12:53.595812')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('8c1dec4e-3947-4a04-a16f-04775c1ad0f1', '6795c734-7b45-4235-b62a-981d87eed709', '33333333-3333-3333-3333-333333333332', 25, 79.17, 'Yüksek', 'Çok işbirlikçi, anlayışlı ve destekçisiniz. Takım ruhu güçlüdür, başkalarının refahına önem verirsiniz.', '2026-11-24T16:12:53.595812')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('cfe1069b-c270-4452-8409-ff6152112da6', '6795c734-7b45-4235-b62a-981d87eed709', '33333333-3333-3333-3333-333333333333', 24, 75.0, 'Yüksek', 'Çok düzenli, planlı ve güvenilirdirsiniz. Yüksek standartlarınız ve güçlü bir iş etiğiniz vardır.', '2026-11-24T16:12:53.595812')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('6bca76c0-239c-43f0-aeaa-dec7541b7276', '6795c734-7b45-4235-b62a-981d87eed709', '33333333-3333-3333-3333-333333333334', 19, 54.17, 'Yüksek', 'Çok sakin, dayanıklı ve olumlu bakış açılı bir yapınız vardır. Zorlukları başarıyla yönetirsiniz.', '2026-11-24T16:12:53.595812')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('68986285-48e1-4dc4-bfa7-6904749963fe', '6795c734-7b45-4235-b62a-981d87eed709', '33333333-3333-3333-3333-333333333335', 20, 58.33, 'Yüksek', 'Çok meraklı, yaratıcı ve yeniliğe açıksınız. Sanat, estetik ve farklı bakış açılarını değerlendirirsiniz.', '2026-11-24T16:12:53.595812')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('497cd768-06aa-4d44-bd86-5d1fd0ac7eee', '0ca05f0e-5208-4add-a3a4-308b3bf760c6', '77777777-7777-7777-7777-777777777771', 18, 50.0, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-11-28T08:18:53.596139')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('c15ac6a2-a327-42c8-873e-d71ba8eba385', '0ca05f0e-5208-4add-a3a4-308b3bf760c6', '77777777-7777-7777-7777-777777777772', 22, 66.67, 'Güçlü', 'Mükemmel bir dinleyici ve iletişimcisiniz. Empati yeteneğiniz güçlüdür, farklı görüşleri değerlendirir ve açık/şeffaf iletişim kurarsınız.', '2026-11-28T08:18:53.596139')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('bdb753c9-0464-49af-a4ce-af684748adbc', '0ca05f0e-5208-4add-a3a4-308b3bf760c6', '77777777-7777-7777-7777-777777777773', 17, 45.83, 'Yeterli', 'Sistematik karar alabiliyorsunuz, hatalarınızdan ders çıkarıyorsunuz. Belirsizlik ortamlarında orta düzeyde rahat hareket edebiliyorsunuz.', '2026-11-28T08:18:53.596139')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('30f46788-4fc7-4f61-9ee5-be61ca677bd8', '32eb29e3-07f4-4462-a2a6-81ed7906caa9', '77777777-7777-7777-7777-777777777771', 15, 37.5, 'Yeterli', 'Orta düzeyde vizyoner liderlik gösterebiliyorsunuz. Stratejik planlama ve takım yönlendirme konusunda ilerleme kaydediyorsunuz.', '2026-12-02T22:24:53.596340')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('2f9afed4-42d4-4d6c-9eee-836ce1aade3e', '32eb29e3-07f4-4462-a2a6-81ed7906caa9', '77777777-7777-7777-7777-777777777772', 14, 33.33, 'Yeterli', 'Etkileşim becerileriniz orta seviyededir. Takımınızla iyi iletişim kuruyorsunuz, ancak aktif dinleme ve empati konusunda gelişim alanı vardır.', '2026-12-02T22:24:53.596340')
ON CONFLICT (participant_id, scale_id) DO NOTHING;

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment, created_at) VALUES
('0e596a1e-f7ff-4476-b0d1-dfc8f9f62a3e', '32eb29e3-07f4-4462-a2a6-81ed7906caa9', '77777777-7777-7777-7777-777777777773', 22, 66.67, 'Güçlü', 'Hızlı, veri odaklı ve sistematik kararlar alırsınız. Belirsizliği yönetir, riskleri kabul eder ve hatalarınızdan sürekli öğrenirsiniz.', '2026-12-02T22:24:53.596340')
ON CONFLICT (participant_id, scale_id) DO NOTHING;
