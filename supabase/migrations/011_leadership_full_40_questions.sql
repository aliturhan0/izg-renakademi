-- Migration: 011_leadership_full_40_questions.sql
-- Extend "Liderlik Yeterlilik Envanteri" to 40 questions across 5 scales (8 questions each)
-- Existing: 3 scales × 6 questions = 18 questions (Vizyoner Liderlik, Etkileşim Becerileri, Karar Verme)
-- Adding: 2 scales × 8 questions + 2 extra per existing scale = 22 new questions = 40 total

-- Add 2 new scales
INSERT INTO scales (id, inventory_id, name, order_index)
VALUES
    ('77777777-7777-7777-7777-777777777774', '66666666-6666-6666-6666-666666666666', 'Takım Geliştirme', 4),
    ('77777777-7777-7777-7777-777777777775', '66666666-6666-6666-6666-666666666666', 'Değişim Yönetimi', 5)
ON CONFLICT (id) DO NOTHING;

-- Add score bands for new scales (8 questions = max 40 raw points)
-- Takım Geliştirme
INSERT INTO score_bands (id, scale_id, label, min_score, max_score, comment)
VALUES
    (gen_random_uuid(), '77777777-7777-7777-7777-777777777774', 'Gelişim Alanı', 8, 16, 'Takım üyelerini geliştirme, yetkilendirme ve motivasyon konusunda iyileştirme alanı vardır. Mentorluk ve geri bildirim becerileri güçlendirilebilir.'),
    (gen_random_uuid(), '77777777-7777-7777-7777-777777777774', 'Yeterli', 17, 26, 'Takım geliştirme konusunda yeterli seviyededir. Üyeleri destekler, yetkilendirir ve performanslarını takip eder.'),
    (gen_random_uuid(), '77777777-7777-7777-7777-777777777774', 'Güçlü', 27, 40, 'Mükemmel bir takım geliştiricisisiniz. Bireyleri keşfeder, yetkinliklerini artırır, mentorluk yapar ve yüksek performanslı takımlar kurarsınız.'),
-- Değişim Yönetimi
    (gen_random_uuid(), '77777777-7777-7777-7777-777777777775', 'Gelişim Alanı', 8, 16, 'Değişim süreçlerini yönetme, dirençle başa çıkma ve uyum sağlama konusunda geliştirilmesi gereken alanlar vardır.'),
    (gen_random_uuid(), '77777777-7777-7777-7777-777777777775', 'Yeterli', 17, 26, 'Değişim yönetimi konusunda yeterli seviyededir. Planlı yaklaşır, paydaşları dahil eder ve uyum sağlar.'),
    (gen_random_uuid(), '77777777-7777-7777-7777-777777777775', 'Güçlü', 27, 40, 'Değişim liderlisindesiniz. Dirençleri fırsata çevirirsiniz, kültürü dönüştürürsünüz ve sürdürülebilir değişim yaratırsınız.')
ON CONFLICT DO NOTHING;

-- Update existing score bands for 8-question scales (was 6 questions, now 8 = max 40)
-- Need to update min/max scores for existing 3 scales
UPDATE score_bands SET min_score = 8, max_score = 16 WHERE scale_id = '77777777-7777-7777-7777-777777777771' AND label = 'Gelişim Alanı';
UPDATE score_bands SET min_score = 17, max_score = 26 WHERE scale_id = '77777777-7777-7777-7777-777777777771' AND label = 'Yeterli';
UPDATE score_bands SET min_score = 27, max_score = 40 WHERE scale_id = '77777777-7777-7777-7777-777777777771' AND label = 'Güçlü';

UPDATE score_bands SET min_score = 8, max_score = 16 WHERE scale_id = '77777777-7777-7777-7777-777777777772' AND label = 'Gelişim Alanı';
UPDATE score_bands SET min_score = 17, max_score = 26 WHERE scale_id = '77777777-7777-7777-7777-777777777772' AND label = 'Yeterli';
UPDATE score_bands SET min_score = 27, max_score = 40 WHERE scale_id = '77777777-7777-7777-7777-777777777772' AND label = 'Güçlü';

UPDATE score_bands SET min_score = 8, max_score = 16 WHERE scale_id = '77777777-7777-7777-7777-777777777773' AND label = 'Gelişim Alanı';
UPDATE score_bands SET min_score = 17, max_score = 26 WHERE scale_id = '77777777-7777-7777-7777-777777777773' AND label = 'Yeterli';
UPDATE score_bands SET min_score = 27, max_score = 40 WHERE scale_id = '77777777-7777-7777-7777-777777777773' AND label = 'Güçlü';

-- Add 2 questions to each existing scale (7, 8) + 8 questions to each new scale = 22 new questions
-- Vizyoner Liderlik (scale 1): add questions 7, 8
INSERT INTO questions (id, scale_id, text, reverse_score, order_index)
VALUES
    ('88888888-8888-8888-8888-888888888819', '77777777-7777-7777-7777-777777777771', 'Stratejik öncelikleri net bir şekilde iletirim', false, 7),
    ('88888888-8888-8888-8888-888888888820', '77777777-7777-7777-7777-777777777771', 'Kısa vadeli baskılar uzun vadeli vizyonumu boğmaz', true, 8)
ON CONFLICT (id) DO NOTHING;

-- Etkileşim Becerileri (scale 2): add questions 13, 14 (current max is 12)
INSERT INTO questions (id, scale_id, text, reverse_score, order_index)
VALUES
    ('88888888-8888-8888-8888-888888888821', '77777777-7777-7777-7777-777777777772', 'Zorlu konuşmaları ertelerken değil, yapıcı şekilde yönetirim', false, 13),
    ('88888888-8888-8888-8888-888888888822', '77777777-7777-7777-7777-777777777772', 'Takım içi çatışmaları barışçıl çözümler bularak gideririm', false, 14)
ON CONFLICT (id) DO NOTHING;

-- Karar Verme (scale 3): add questions 19, 20 (current max is 18)
INSERT INTO questions (id, scale_id, text, reverse_score, order_index)
VALUES
    ('88888888-8888-8888-8888-888888888823', '77777777-7777-7777-7777-777777777773', 'Kararlarımın etkilerini sistematik olarak takip eder ve düzeltirim', false, 19),
    ('88888888-8888-8888-8888-888888888824', '77777777-7777-7777-7777-777777777773', 'Popüler olmayan ama doğru kararları cesaretle alırım', false, 20)
ON CONFLICT (id) DO NOTHING;

-- Takım Geliştirme (scale 4): 8 questions (21-28)
INSERT INTO questions (id, scale_id, text, reverse_score, order_index)
VALUES
    ('88888888-8888-8888-8888-888888888825', '77777777-7777-7777-7777-777777777774', 'Takım üyelerimin güçlü yönlerini keşfeder ve onları geliştiririm', false, 21),
    ('88888888-8888-8888-8888-888888888826', '77777777-7777-7777-7777-777777777774', 'Mentorluk ve koçluk rolünü aktif üstlenirim', false, 22),
    ('88888888-8888-8888-8888-888888888827', '77777777-7777-7777-7777-777777777774', 'Yetkilendirme konusunda tereddüt duyarım', true, 23),
    ('88888888-8888-8888-8888-888888888828', '77777777-7777-7777-7777-777777777774', 'Başarıları kutlar, hataları öğrenme fırsatı olarak değerlendiriririm', false, 24),
    ('88888888-8888-8888-8888-888888888829', '77777777-7777-7777-7777-777777777774', 'Takım içi işbirliğini ve sinerjiyi teşvik ederim', false, 25),
    ('88888888-8888-8888-8888-888888888830', '77777777-7777-7777-7777-777777777774', 'Bireysel hedefleri takım hedefleriyle uyumlu hale getiririm', false, 26),
    ('88888888-8888-8888-8888-888888888831', '77777777-7777-7777-7777-777777777774', 'Performans geri bildirimlerini düzenli ve yapıcı veririm', false, 27),
    ('88888888-8888-8888-8888-888888888832', '77777777-7777-7777-7777-777777777774', 'Takım üyelerinin kariyer hedeflerini desteklerim', false, 28)
ON CONFLICT (id) DO NOTHING;

-- Değişim Yönetimi (scale 5): 8 questions (29-36)
INSERT INTO questions (id, scale_id, text, reverse_score, order_index)
VALUES
    ('88888888-8888-8888-8888-888888888833', '77777777-7777-7777-7777-777777777775', 'Değişimin gerekliliğini veriyle kanıtlar ve paylaşırım', false, 29),
    ('88888888-8888-8888-8888-888888888834', '77777777-7777-7777-7777-777777777775', 'Dirençleri kaygı değil, fırsat olarak görürüm', false, 30),
    ('88888888-8888-8888-8888-888888888835', '77777777-7777-7777-7777-777777777775', 'Değişim sürecinde şeffaf ve sık iletişim kurarım', false, 31),
    ('88888888-8888-8888-8888-888888888836', '77777777-7777-7777-7777-777777777775', 'Eski alışkanlıkları bırakmakta zorlanırım', true, 32),
    ('88888888-8888-8888-8888-888888888837', '77777777-7777-7777-7777-777777777775', 'Hızlı deneme-yanılma döngüleriyle uyum sağlarım', false, 33),
    ('88888888-8888-8888-8888-888888888838', '77777777-7777-7777-7777-777777777775', 'Değişimin etkilerini ölçümleme ve raporlamaya önem veririm', false, 34),
    ('88888888-8888-8888-8888-888888888839', '77777777-7777-7777-7777-777777777775', 'Kültür dönüşümü için rol model olurum', false, 35),
    ('88888888-8888-8888-8888-888888888840', '77777777-7777-7777-7777-777777777775', 'Sürdürülebilir değişim için sistemleri ve süreçleri güncellerim', false, 36)
ON CONFLICT (id) DO NOTHING;

-- Update inventory question_count to 40
UPDATE inventories SET question_count = 40 WHERE id = '66666666-6666-6666-6666-666666666666';

-- Add sample completed participant for leadership inventory (assignment: c5b65c3d-cbfe-467c-8c44-9436d499e22c)
-- Use existing completed participant: Volkan Ceylan (e2e6e20d-5924-4354-a09d-64bc68ba579c)
-- Add responses for all 40 questions (simulated varied answers with some reverse-score patterns)
-- Add results for 5 scales
-- Add participant_cards for 5 scales