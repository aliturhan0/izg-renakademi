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