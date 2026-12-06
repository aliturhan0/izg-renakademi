-- Migration: 012_sample_leadership_responses_results.sql
-- Add sample responses, results, and participant_cards for completed leadership participant
-- Participant: Volkan Ceylan (e2e6e20d-5924-4354-a09d-64bc68ba579c)
-- Assignment: c5b65c3d-cbfe-467c-8c44-9436d499e22c (Liderlik Yeterlilik Envanteri)

-- Clear existing responses for this participant (idempotent)
DELETE FROM responses WHERE participant_id = 'e2e6e20d-5924-4354-a09d-64bc68ba579c';

-- Insert 40 responses for all questions (varied 1-5 values with some reverse-score patterns for calibration testing)
-- Scale 1: Vizyoner Liderlik (8 questions, 2 reverse)
INSERT INTO responses (participant_id, question_id, value) VALUES
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888801', 5),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888802', 2),  -- reverse
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888803', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888804', 3),  -- reverse
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888805', 5),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888806', 2),  -- reverse
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888819', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888820', 2);  -- reverse

-- Scale 2: Etkileşim Becerileri (8 questions, 3 reverse)
INSERT INTO responses (participant_id, question_id, value) VALUES
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888807', 2),  -- reverse
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888808', 5),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888809', 2),  -- reverse
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888810', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888811', 2),  -- reverse
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888812', 5),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888821', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888822', 5);

-- Scale 3: Karar Verme (8 questions, 1 reverse)
INSERT INTO responses (participant_id, question_id, value) VALUES
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888813', 5),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888814', 3),  -- reverse
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888815', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888816', 5),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888817', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888818', 2),  -- reverse
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888823', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888824', 5);

-- Scale 4: Takım Geliştirme (8 questions, 1 reverse)
INSERT INTO responses (participant_id, question_id, value) VALUES
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888825', 5),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888826', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888827', 3),  -- reverse
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888828', 5),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888829', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888830', 5),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888831', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888832', 5);

-- Scale 5: Değişim Yönetimi (8 questions, 1 reverse)
INSERT INTO responses (participant_id, question_id, value) VALUES
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888833', 5),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888834', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888835', 5),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888836', 2),  -- reverse
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888837', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888838', 5),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888839', 4),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '88888888-8888-8888-8888-888888888840', 5);

-- Clear existing results for this participant
DELETE FROM results WHERE participant_id = 'e2e6e20d-5924-4354-a09d-64bc68ba579c';

-- Insert calculated results for 5 scales
-- Scale 1 (Vizyoner): raw=5+4+4+3+5+4+4+4=33, normalized=33/40*100=82.5, band=Güçlü
-- Scale 2 (Etkileşim): raw=4+5+4+4+4+5+4+5=35, normalized=35/40*100=87.5, band=Güçlü
-- Scale 3 (Karar): raw=5+3+4+5+4+4+4+5=34, normalized=34/40*100=85, band=Güçlü
-- Scale 4 (Takım): raw=5+4+3+5+4+5+4+5=35, normalized=35/40*100=87.5, band=Güçlü
-- Scale 5 (Değişim): raw=5+4+5+4+4+5+4+5=36, normalized=36/40*100=90, band=Güçlü

INSERT INTO results (id, participant_id, scale_id, raw_score, normalized_score, band_label, band_comment) VALUES
    (gen_random_uuid(), 'e2e6e20d-5924-4354-a09d-64bc68ba579c', '77777777-7777-7777-7777-777777777771', 33, 82.5, 'Güçlü', 'İlham verici bir vizyon çizer, değişimi kucaklar ve riskleri yöneterek fırsatları değerlendirirsiniz. Takımınızı geleceğe taşırsınız.'),
    (gen_random_uuid(), 'e2e6e20d-5924-4354-a09d-64bc68ba579c', '77777777-7777-7777-7777-777777777772', 35, 87.5, 'Güçlü', 'Mükemmel bir dinleyici ve iletişimcisiniz. Empati yeteneğiniz güçlüdür, farklı görüşleri değerlendirir ve açık/şeffaf iletişim kurarsınız.'),
    (gen_random_uuid(), 'e2e6e20d-5924-4354-a09d-64bc68ba579c', '77777777-7777-7777-7777-777777777773', 34, 85.0, 'Güçlü', 'Hızlı, veri odaklı ve sistematik kararlar alırsınız. Belirsizliği yönetir, riskleri kabul eder ve hatalarınızdan sürekli öğrenirsiniz.'),
    (gen_random_uuid(), 'e2e6e20d-5924-4354-a09d-64bc68ba579c', '77777777-7777-7777-7777-777777777774', 35, 87.5, 'Güçlü', 'Mükemmel bir takım geliştiricisisiniz. Bireyleri keşfeder, yetkinliklerini artırır, mentorluk yapar ve yüksek performanslı takımlar kurarsınız.'),
    (gen_random_uuid(), 'e2e6e20d-5924-4354-a09d-64bc68ba579c', '77777777-7777-7777-7777-777777777775', 36, 90.0, 'Güçlü', 'Değişim liderlisindesiniz. Dirençleri fırsata çevirirsiniz, kültürü dönüştürürsünüz ve sürdürülebilir değişim yaratırsınız.');

-- Clear existing participant_cards
DELETE FROM participant_cards WHERE participant_id = 'e2e6e20d-5924-4354-a09d-64bc68ba579c';

-- Insert participant_cards for 5 scales
INSERT INTO participant_cards (participant_id, scale_id, target_text, behavior_text, development_text) VALUES
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '77777777-7777-7777-7777-777777777771',
     'Şirketimizin 3 yıllık stratejik vizyonunu netleştirip, tüm departmanlarla paylaşarak ortak bir hedef etrafında toplanmayı hedefliyorum.',
     'Genellikle operasyonel yoğunlukta kalıyorum, uzun vadeli planlama için ayrı zaman ayıramıyorum. Vizyon toplantılarını erteleme eğilimindeyim.',
     'Her çeyrekte 1 günlük strateji ofisi planlayacağım. Vizyon belgeleyip paylaşım kanalları oluşturacağım. Takım liderlerinden girdiler alarak ortak vizyon yaratacağım.'),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '77777777-7777-7777-7777-777777777772',
     'Takım içi psikolojik güvenliği artırarak, herkesin rahatça fikir beyan edebileceği bir kültür oluşturmak istiyorum.',
     'Toplantılarda bazen baskın oluyor, sessiz üyelerin sesini duymakta zorlanıyorum. Geri bildirim almaya açıksım ama uygulamada savunmaya geçebiliyorum.',
     'Aktif dinleme tekniklerini (özetleme, soru sorma) her toplantıda uygulayacağım. Ayda bir "geri bildirim döngüsü" toplantısı başlatacağım. Sessiz üyeleri özelde dinleyeceğim.'),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '77777777-7777-7777-7777-777777777773',
     'Veriye dayalı, şeffaf ve hızlı karar alma süreci kurup, takımın da bu süreci benimsemesini sağlamak istiyorum.',
     'Bazen yeterli veri olmadan hızlı karar veriyorum, bazen de "analiz felci" yaşayıp geciktiriyorum. Takımın karar süreçlerine dahil etmekte yetersiz kalıyorum.',
     'Karar matrisi (etki/olası değerlendirme) tanıtacağım. Haftalık "karar review" toplantıları yapacağım. Takımdan girdi almak için yapısal süreçler koyacağım.'),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '77777777-7777-7777-7777-777777777774',
     'Her takım üyesinin yetkinlik haritasını çıkararak, bireysel gelişim planları ile takım hedeflerini uyumlu hale getirmek istiyorum.',
     'Görev dağıtımında yetkinliklerden ziyade müsaitlik''e bakıyorum. Mentorluk yapıyorum ama sistematik değil, talep olduğunda. Performans görüşmeleri rutinsiz.',
     'Çeyreklik yetkinlik değerlendirme (self+manager) başlatacağım. Bireysel gelişim planları (IDP) herkes için hazırlayacağım. Ayda bir mentorluk/koçluk seansları planlayacağım.'),
    ('e2e6e20d-5924-4354-a09d-64bc68ba579c', '77777777-7777-7777-7777-777777777775',
     'Değişim yönetimi için yapısal bir metodoloji (ADKAR/Kotter) benimsetip, dirençleri erken tespit edip yönetmekte ustalaşmak istiyorum.',
     'Değişim projelerinde iletişim planı yapıyorum ama duygu yönetimi ve direnç analizi eksik kalıyor. "Neden"i yeterince anlatamıyorum.',
     'ADKAR modelini öğrenip takımla paylaşacağım. Her değişiklik için "direnç haritası" çıkaracağım. Değişim sponsorluğunu üst yönetimden garanti altına alacağım.');

-- Update inventory question_count to 40 (redundant but safe)
UPDATE inventories SET question_count = 40 WHERE id = '66666666-6666-6666-6666-666666666666';