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
('a7834fa5-7239-477f-b4f0-c87445c2a5a2', 'Akdeniz Teknoloji A.Ş.')
ON CONFLICT (id) DO NOTHING;
INSERT INTO companies (id, name) VALUES
('1009d909-dfaf-492c-bf06-c9257e2791e1', 'Ege Lojistik San. Tic. Ltd. Şti.')
ON CONFLICT (id) DO NOTHING;
INSERT INTO companies (id, name) VALUES
('3d1dfa71-0677-4d49-ac4c-543df109958a', 'Karadeniz Enerji Üretim A.Ş.')
ON CONFLICT (id) DO NOTHING;
INSERT INTO companies (id, name) VALUES
('306dc296-fbca-4507-8c28-e5462401c0b7', 'Marmara Finansal Hizmetler A.Ş.')
ON CONFLICT (id) DO NOTHING;
INSERT INTO companies (id, name) VALUES
('4164f584-5b11-4a8f-84db-e85291124721', 'İç Anadolu Otomotiv Sanayi A.Ş.')
ON CONFLICT (id) DO NOTHING;

-- Assignments (linking companies to inventories)
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('79424ffc-8b2d-41b8-8260-f1dc625573da', '22222222-2222-2222-2222-222222222222', 'a7834fa5-7239-477f-b4f0-c87445c2a5a2', '562e5f54-26137ac3', 'active')
ON CONFLICT (id) DO NOTHING;
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('2def7a09-f4fc-4adf-9ba8-abcc1b832329', '66666666-6666-6666-6666-666666666666', 'a7834fa5-7239-477f-b4f0-c87445c2a5a2', '1dc456e6-1d80d0c7', 'active')
ON CONFLICT (id) DO NOTHING;
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('48baf021-3152-4e42-91e1-ed4a1591ef03', '22222222-2222-2222-2222-222222222222', '1009d909-dfaf-492c-bf06-c9257e2791e1', 'e0a49e23-a85b07f0', 'active')
ON CONFLICT (id) DO NOTHING;
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('c02ed866-5d93-44fd-99db-95b54dff677e', '66666666-6666-6666-6666-666666666666', '1009d909-dfaf-492c-bf06-c9257e2791e1', '8f9b35ad-e0bca4d8', 'active')
ON CONFLICT (id) DO NOTHING;
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('e5c1cc7a-cacb-4c0c-8545-b7217aa67915', '22222222-2222-2222-2222-222222222222', '3d1dfa71-0677-4d49-ac4c-543df109958a', '9095a696-0813318a', 'active')
ON CONFLICT (id) DO NOTHING;
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('c5b65c3d-cbfe-467c-8c44-9436d499e22c', '66666666-6666-6666-6666-666666666666', '3d1dfa71-0677-4d49-ac4c-543df109958a', '7277f7b0-4ae6d297', 'active')
ON CONFLICT (id) DO NOTHING;
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('ce5fb4c3-8672-41b3-8215-9959b302767d', '22222222-2222-2222-2222-222222222222', '306dc296-fbca-4507-8c28-e5462401c0b7', 'b3f77a6b-6b04ac44', 'active')
ON CONFLICT (id) DO NOTHING;
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('74d396de-9223-45a8-b7d2-d5cab2b2e037', '66666666-6666-6666-6666-666666666666', '306dc296-fbca-4507-8c28-e5462401c0b7', '67dafb50-21b94f76', 'active')
ON CONFLICT (id) DO NOTHING;
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('5d766f17-3055-4853-8a16-311696c258b0', '22222222-2222-2222-2222-222222222222', '4164f584-5b11-4a8f-84db-e85291124721', '61556779-6597fad7', 'active')
ON CONFLICT (id) DO NOTHING;
INSERT INTO assignments (id, inventory_id, company_id, token, status) VALUES
('b3386264-815b-4dc9-a7a9-e39486c7d343', '66666666-6666-6666-6666-666666666666', '4164f584-5b11-4a8f-84db-e85291124721', '3a071fa0-cd7e6a0c', 'active')
ON CONFLICT (id) DO NOTHING;

-- Participants (50 total: 12+11+10+9+8 distribution)
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('dfdf915e-9015-458e-8322-4ba9b43fac45', '79424ffc-8b2d-41b8-8260-f1dc625573da', 'Hüseyin Kocaman', 'Engineering Manager', 'Hukuk', TRUE, '2026-12-03T00:29:03.435309', '2026-12-03T00:51:03.435309', '2026-12-03T00:29:03.435309')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('fb552571-a581-4627-af5e-17804e4a8269', '2def7a09-f4fc-4adf-9ba8-abcc1b832329', 'Osman Koç', 'İK Uzmanı', 'Teknoloji', TRUE, '2026-11-27T22:45:03.442305', '2026-11-27T23:02:03.442305', '2026-11-27T22:45:03.442305')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('5da0b7f3-90a7-4073-96dc-a9f5ead3a6b7', '79424ffc-8b2d-41b8-8260-f1dc625573da', 'Seda Çetin', 'Pazarlama Uzmanı', 'Sistem', TRUE, '2026-11-22T03:02:03.442335', '2026-11-22T03:34:03.442335', '2026-11-22T03:02:03.442335')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('4d21f613-2908-4145-99ed-a6e5a81fedaf', '2def7a09-f4fc-4adf-9ba8-abcc1b832329', 'Gamze Şahin', 'Veri Bilimci', 'Güvenlik', TRUE, '2026-12-03T18:02:03.442351', '2026-12-03T18:30:03.442351', '2026-12-03T18:02:03.442351')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('47d3275e-ea2e-423b-9e1c-7d0cf420faa5', '79424ffc-8b2d-41b8-8260-f1dc625573da', 'Rabia Aydın', 'Senior Yazılım Geliştirici', 'İnsan Kaynakları', TRUE, '2026-11-27T20:24:03.442371', '2026-11-27T21:06:03.442371', '2026-11-27T20:24:03.442371')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('fad6c664-e41d-4996-bb38-a629e5dd8c26', '2def7a09-f4fc-4adf-9ba8-abcc1b832329', 'Pelin Yıldırım', 'Hukuk Danışmanı', 'Veri', TRUE, '2026-11-27T21:11:03.442386', '2026-11-27T21:35:03.442386', '2026-11-27T21:11:03.442386')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('00af05c2-85eb-4ab1-a3d5-b177a8a2b67e', '79424ffc-8b2d-41b8-8260-f1dc625573da', 'Emir Çelik', 'Mobil Geliştirici', 'Sistem', TRUE, '2026-11-30T14:41:03.442400', '2026-11-30T15:23:03.442400', '2026-11-30T14:41:03.442400')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('145fcda5-7850-4942-8cd5-3a9e6a6d7409', '2def7a09-f4fc-4adf-9ba8-abcc1b832329', 'Merve Tekin', 'QA Mühendisi', 'Veri', TRUE, '2026-11-20T12:36:03.442413', '2026-11-20T13:02:03.442413', '2026-11-20T12:36:03.442413')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('f80ce92e-4b4a-474a-bef3-0dd0f6b09b0f', '79424ffc-8b2d-41b8-8260-f1dc625573da', 'Cem Kılıç', 'QA Mühendisi', 'Hukuk', TRUE, '2026-12-01T06:00:03.442429', '2026-12-01T06:22:03.442429', '2026-12-01T06:00:03.442429')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('e909caed-0980-4c47-bebd-62e8507e7358', '2def7a09-f4fc-4adf-9ba8-abcc1b832329', 'Alper Arslan', 'Mobil Geliştirici', 'Sistem', TRUE, '2026-11-28T22:32:03.442443', '2026-11-28T23:13:03.442443', '2026-11-28T22:32:03.442443')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('bbdcc72a-436a-4fa3-8264-4f5bb525c44b', '79424ffc-8b2d-41b8-8260-f1dc625573da', 'Esra Bulut', 'Mali Müşavir', 'İnsan Kaynakları', TRUE, '2026-11-24T01:26:03.442455', '2026-11-24T01:47:03.442455', '2026-11-24T01:26:03.442455')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('dc9e87ae-8993-44ef-9344-da87e0e7434b', '2def7a09-f4fc-4adf-9ba8-abcc1b832329', 'Zehra Özkan', 'Sistem Mühendisi', 'Operasyon', TRUE, '2026-12-01T15:59:03.442468', '2026-12-01T16:31:03.442468', '2026-12-01T15:59:03.442468')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('158c9c91-cb82-43d7-8a6f-a82590c57141', '48baf021-3152-4e42-91e1-ed4a1591ef03', 'Yiğit Kaya', 'Engineering Manager', 'Kalite Güvence', TRUE, '2026-11-30T19:14:03.442482', '2026-11-30T19:44:03.442482', '2026-11-30T19:14:03.442482')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('ff81bf7b-5505-4b65-8fdc-801fd3e0a1b4', 'c02ed866-5d93-44fd-99db-95b54dff677e', 'Emre Kılıç', 'İK Uzmanı', 'İnsan Kaynakları', TRUE, '2026-11-21T02:19:03.442494', '2026-11-21T02:53:03.442494', '2026-11-21T02:19:03.442494')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('c5384b1d-bed4-4592-88b1-c87d11b03b53', '48baf021-3152-4e42-91e1-ed4a1591ef03', 'Serkan Bulut', 'Satış Müdürü', 'Sistem', TRUE, '2026-11-25T23:03:03.442506', '2026-11-25T23:41:03.442506', '2026-11-25T23:03:03.442506')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('3dc5f1af-2c0e-4646-ac70-9348e77e951a', 'c02ed866-5d93-44fd-99db-95b54dff677e', 'Cem Yılmaz', 'Operasyon Müdürü', 'Sistem', TRUE, '2026-11-28T20:28:03.442518', '2026-11-28T20:56:03.442518', '2026-11-28T20:28:03.442518')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('9082e8c1-d991-4b67-9b34-378ea5ac3d8f', '48baf021-3152-4e42-91e1-ed4a1591ef03', 'Emir Polat', 'Frontend Geliştirici', 'Denetim', TRUE, '2026-11-21T18:14:03.442530', NULL, '2026-11-21T18:14:03.442530')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('daf74bbc-95a1-451e-ae20-39c66fc275ae', 'c02ed866-5d93-44fd-99db-95b54dff677e', 'Mert Arslan', 'Güvenlik Uzmanı', 'Teknoloji', TRUE, '2026-12-01T11:58:03.442541', '2026-12-01T12:18:03.442541', '2026-12-01T11:58:03.442541')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('6003d944-989b-424b-9ccc-163ee33dabdf', '48baf021-3152-4e42-91e1-ed4a1591ef03', 'Furkan Özkan', 'Tech Lead', 'Veri', TRUE, '2026-11-28T14:31:03.442553', '2026-11-28T14:47:03.442553', '2026-11-28T14:31:03.442553')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('790c5ba3-f94a-458f-affa-675a6bff023b', 'c02ed866-5d93-44fd-99db-95b54dff677e', 'Hüseyin Tekin', 'Güvenlik Uzmanı', 'Hukuk', TRUE, '2026-11-20T20:58:03.442565', '2026-11-20T21:30:03.442565', '2026-11-20T20:58:03.442565')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('f53bcabc-1481-46f4-b72a-97186708c5d0', '48baf021-3152-4e42-91e1-ed4a1591ef03', 'Gökhan Kurt', 'Operasyon Müdürü', 'Backend', TRUE, '2026-11-25T04:19:03.442577', '2026-11-25T05:04:03.442577', '2026-11-25T04:19:03.442577')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('6b6409bf-4261-4d09-98cc-c75bfb93ff04', 'c02ed866-5d93-44fd-99db-95b54dff677e', 'Ece Koç', 'Ağ Mühendisi', 'DevOps', TRUE, '2026-11-27T02:05:03.442588', '2026-11-27T02:31:03.442588', '2026-11-27T02:05:03.442588')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('cfb9ee70-9192-4527-bf38-a0fad4f0badd', '48baf021-3152-4e42-91e1-ed4a1591ef03', 'Kerem Öztürk', 'Yazılım Geliştirici', 'Veri', TRUE, '2026-12-02T13:45:03.442600', '2026-12-02T14:18:03.442600', '2026-12-02T13:45:03.442600')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('a4e7d158-67dc-4935-8ba5-d7b77ea4f7b9', 'e5c1cc7a-cacb-4c0c-8545-b7217aa67915', 'Emir Arslan', 'Tech Lead', 'Denetim', TRUE, '2026-12-03T16:42:03.442613', '2026-12-03T17:25:03.442613', '2026-12-03T16:42:03.442613')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('e2e6e20d-5924-4354-a09d-64bc68ba579c', 'c5b65c3d-cbfe-467c-8c44-9436d499e22c', 'Volkan Ceylan', 'Pazarlama Uzmanı', 'Operasyon', TRUE, '2026-11-23T08:33:03.442624', '2026-11-23T09:05:03.442624', '2026-11-23T08:33:03.442624')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('c800eb1f-2ea6-4064-b66b-ec0483c58308', 'e5c1cc7a-cacb-4c0c-8545-b7217aa67915', 'Hasan Çelik', 'Denetçi', 'Pazarlama', TRUE, '2026-11-21T07:55:03.442636', '2026-11-21T08:23:03.442636', '2026-11-21T07:55:03.442636')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('bb2648c1-1cf2-4d0b-ad02-5cd6598174fa', 'c5b65c3d-cbfe-467c-8c44-9436d499e22c', 'Serkan Polat', 'Mali Müşavir', 'DevOps', TRUE, '2026-11-27T08:51:03.442648', '2026-11-27T09:29:03.442648', '2026-11-27T08:51:03.442648')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('1c9ba363-0ccd-47ec-bd6f-21e65683aa5f', 'e5c1cc7a-cacb-4c0c-8545-b7217aa67915', 'Osman Yıldırım', 'Veri Bilimci', 'Hukuk', TRUE, '2026-11-22T12:55:03.442660', '2026-11-22T13:37:03.442660', '2026-11-22T12:55:03.442660')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('3ca3b7a6-da78-46bb-9f7d-5c9f38e9d1d9', 'c5b65c3d-cbfe-467c-8c44-9436d499e22c', 'Emir Ceylan', 'Tech Lead', 'İnsan Kaynakları', TRUE, '2026-11-27T18:29:03.442672', '2026-11-27T18:58:03.442672', '2026-11-27T18:29:03.442672')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('0594050d-b731-4163-b508-42e5eb1be468', 'e5c1cc7a-cacb-4c0c-8545-b7217aa67915', 'Ali Ceylan', 'DevOps Mühendisi', 'Mobil', TRUE, '2026-11-20T06:40:03.442684', '2026-11-20T06:56:03.442684', '2026-11-20T06:40:03.442684')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('923649ec-9536-49c6-85f2-2a8964fb0e80', 'c5b65c3d-cbfe-467c-8c44-9436d499e22c', 'İbrahim Kılıç', 'Yazılım Geliştirici', 'Satış', TRUE, '2026-11-26T16:51:03.442696', '2026-11-26T17:18:03.442696', '2026-11-26T16:51:03.442696')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('c8b40635-c2eb-416e-aa1c-04353499524d', 'e5c1cc7a-cacb-4c0c-8545-b7217aa67915', 'Zeynep Yıldırım', 'Frontend Geliştirici', 'Backend', TRUE, '2026-11-21T09:28:03.442708', '2026-11-21T09:56:03.442708', '2026-11-21T09:28:03.442708')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('f630c468-8384-4302-8f40-c2d7328715a8', 'c5b65c3d-cbfe-467c-8c44-9436d499e22c', 'Volkan Arslan', 'Senior Yazılım Geliştirici', 'Ürün', TRUE, '2026-11-24T00:12:03.442721', NULL, '2026-11-24T00:12:03.442721')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('7d3288ad-0f9b-4038-9bd1-bbbbddb29270', 'ce5fb4c3-8672-41b3-8215-9959b302767d', 'Emir Yıldız', 'Tech Lead', 'Yönetim', TRUE, '2026-11-25T07:36:03.442731', '2026-11-25T07:52:03.442731', '2026-11-25T07:36:03.442731')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('ad86c857-4173-4f67-b6b6-4251ae14d19c', '74d396de-9223-45a8-b7d2-d5cab2b2e037', 'Kerem Şimşek', 'Senior Yazılım Geliştirici', 'Yönetim', TRUE, '2026-11-20T16:21:03.442743', '2026-11-20T16:39:03.442743', '2026-11-20T16:21:03.442743')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('f9b6b89b-e193-44da-ab64-75d1688767c1', 'ce5fb4c3-8672-41b3-8215-9959b302767d', 'Feyza Aydın', 'Veri Bilimci', 'Güvenlik', TRUE, '2026-11-23T05:10:03.442757', '2026-11-23T05:41:03.442757', '2026-11-23T05:10:03.442757')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('a9a6146a-03b9-4fef-8540-7039a8b6e61b', '74d396de-9223-45a8-b7d2-d5cab2b2e037', 'İrem Arslan', 'Tech Lead', 'Teknoloji', TRUE, '2026-11-27T19:04:03.442770', '2026-11-27T19:39:03.442770', '2026-11-27T19:04:03.442770')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('33920eb8-b27e-4bff-97f0-2b21477e60a1', 'ce5fb4c3-8672-41b3-8215-9959b302767d', 'Eren Aydın', 'Proje Yöneticisi', 'İş Analizi', TRUE, '2026-11-24T20:42:03.442782', '2026-11-24T21:14:03.442782', '2026-11-24T20:42:03.442782')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('ae122a37-dfa6-4cb4-863e-659406347310', '74d396de-9223-45a8-b7d2-d5cab2b2e037', 'Cem Akar', 'Satış Müdürü', 'Ağ', TRUE, '2026-11-30T12:28:03.442794', NULL, '2026-11-30T12:28:03.442794')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('972011d9-dcce-4fb6-96d8-5341adfc720c', 'ce5fb4c3-8672-41b3-8215-9959b302767d', 'Feyza Tekin', 'Engineering Manager', 'Kalite Güvence', TRUE, '2026-11-21T03:13:03.442803', '2026-11-21T03:28:03.442803', '2026-11-21T03:13:03.442803')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('09b999f3-367e-4797-a8ae-9d3357bb8acf', '74d396de-9223-45a8-b7d2-d5cab2b2e037', 'Burcu Şimşek', 'Veri Bilimci', 'Güvenlik', TRUE, '2026-12-02T00:11:03.442815', '2026-12-02T00:30:03.442815', '2026-12-02T00:11:03.442815')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('08d03141-6b4f-493e-9439-ab8d6b277cf6', 'ce5fb4c3-8672-41b3-8215-9959b302767d', 'Ece Ceylan', 'Senior Yazılım Geliştirici', 'Veri', TRUE, '2026-11-23T15:14:03.442827', '2026-11-23T15:44:03.442827', '2026-11-23T15:14:03.442827')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('50c7f5e0-3655-4426-a5e9-c8fe460c7469', '5d766f17-3055-4853-8a16-311696c258b0', 'Aslı Şahin', 'Mali Müşavir', 'Sistem', TRUE, '2026-11-20T15:44:03.442839', '2026-11-20T15:59:03.442839', '2026-11-20T15:44:03.442839')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('1b1cb1cc-fc4f-4df1-b9b4-926c12993946', 'b3386264-815b-4dc9-a7a9-e39486c7d343', 'Hasan Demir', 'Hukuk Danışmanı', 'Kalite Güvence', TRUE, '2026-11-26T06:01:03.442851', '2026-11-26T06:29:03.442851', '2026-11-26T06:01:03.442851')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('35cba62e-54d3-4f9e-b3e7-4394325b9215', '5d766f17-3055-4853-8a16-311696c258b0', 'Burak Şahin', 'Senior Yazılım Geliştirici', 'Ağ', TRUE, '2026-11-20T12:09:03.442863', '2026-11-20T12:41:03.442863', '2026-11-20T12:09:03.442863')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('cd2cf138-a1fc-4fb0-95b6-301d14adbb37', 'b3386264-815b-4dc9-a7a9-e39486c7d343', 'Serkan Öztürk', 'Denetçi', 'DevOps', TRUE, '2026-11-21T21:49:03.442874', '2026-11-21T22:15:03.442874', '2026-11-21T21:49:03.442874')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('de09a194-1af7-40c9-92de-01964e30588f', '5d766f17-3055-4853-8a16-311696c258b0', 'Gökhan Ceylan', 'DevOps Mühendisi', 'Mobil', TRUE, '2026-11-25T10:07:03.442886', '2026-11-25T10:45:03.442886', '2026-11-25T10:07:03.442886')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('29d7dce6-dc04-47b4-8ce3-f9f32b1eac26', 'b3386264-815b-4dc9-a7a9-e39486c7d343', 'Ayşe Yıldız', 'Operasyon Müdürü', 'Güvenlik', TRUE, '2026-11-21T17:50:03.442898', NULL, '2026-11-21T17:50:03.442898')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('4edd31ed-e692-41fb-b310-c97e5be318b9', '5d766f17-3055-4853-8a16-311696c258b0', 'Yusuf Yıldız', 'Hukuk Danışmanı', 'DevOps', TRUE, '2026-11-27T01:51:03.442908', '2026-11-27T02:29:03.442908', '2026-11-27T01:51:03.442908')
ON CONFLICT (id) DO NOTHING;
INSERT INTO participants (id, assignment_id, full_name, position, department, consent_given, started_at, completed_at, created_at) VALUES
('4b8019ef-bf84-4599-a047-4ed2e34c822c', 'b3386264-815b-4dc9-a7a9-e39486c7d343', 'Derya Özdemir', 'DevOps Mühendisi', 'Frontend', TRUE, '2026-12-03T08:32:03.442919', '2026-12-03T08:53:03.442919', '2026-12-03T08:32:03.442919')
ON CONFLICT (id) DO NOTHING;

-- Note: Responses and Results are generated by application logic on completion
-- Run the test data generation script to populate responses/results
