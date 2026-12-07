-- Add inventories for the other 5 companies (each gets a Kişilik and Liderlik inventory)
INSERT INTO inventories (id, company_id, title, description, is_active, created_at, updated_at) VALUES
-- Akdeniz Teknoloji A.Ş.
('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1', 'a7834fa5-7239-477f-b4f0-c87445c2a5a2', 'Kişilik ve Yetenek Envanteri - Akdeniz Teknoloji', 'Akdeniz Teknoloji için kişilik ve yetenek değerlendirmesi', true, now(), now()),
('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2', 'a7834fa5-7239-477f-b4f0-c87445c2a5a2', 'Liderlik Yetkinlik Envanteri - Akdeniz Teknoloji', 'Akdeniz Teknoloji için liderlik yetkinlik değerlendirmesi', true, now(), now()),
-- Ege Lojistik San. Tic. Ltd. Şti.
('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1', '1009d909-dfaf-492c-bf06-c9257e2791e1', 'Kişilik ve Yetenek Envanteri - Ege Lojistik', 'Ege Lojistik için kişilik ve yetenek değerlendirmesi', true, now(), now()),
('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2', '1009d909-dfaf-492c-bf06-c9257e2791e1', 'Liderlik Yetkinlik Envanteri - Ege Lojistik', 'Ege Lojistik için liderlik yetkinlik değerlendirmesi', true, now(), now()),
-- Karadeniz Enerji Üretim A.Ş.
('cccccccc-cccc-cccc-cccc-cccccccccc1', '3d1dfa71-0677-4d49-ac4c-543df109958a', 'Kişilik ve Yetenek Envanteri - Karadeniz Enerji', 'Karadeniz Enerji için kişilik ve yetenek değerlendirmesi', true, now(), now()),
('cccccccc-cccc-cccc-cccc-cccccccccc2', '3d1dfa71-0677-4d49-ac4c-543df109958a', 'Liderlik Yetkinlik Envanteri - Karadeniz Enerji', 'Karadeniz Enerji için liderlik yetkinlik değerlendirmesi', true, now(), now()),
-- Marmara Finansal Hizmetler A.Ş.
('dddddddd-dddd-dddd-dddd-dddddddddd1', '306dc296-fbca-4507-8c28-e5462401c0b7', 'Kişilik ve Yetenek Envanteri - Marmara Finans', 'Marmara Finansal Hizmetler için kişilik ve yetenek değerlendirmesi', true, now(), now()),
('dddddddd-dddd-dddd-dddd-dddddddddd2', '306dc296-fbca-4507-8c28-e5462401c0b7', 'Liderlik Yetkinlik Envanteri - Marmara Finans', 'Marmara Finansal Hizmetler için liderlik yetkinlik değerlendirmesi', true, now(), now()),
-- İç Anadolu Otomotiv Sanayi A.Ş.
('eeeeeeee-eeee-eeee-eeee-eeeeeeeeee1', '4164f584-5b11-4a8f-84db-e85291124721', 'Kişilik ve Yetenek Envanteri - İç Anadolu Otomotiv', 'İç Anadolu Otomotiv için kişilik ve yetenek değerlendirmesi', true, now(), now()),
('eeeeeeee-eeee-eeee-eeee-eeeeeeeeee2', '4164f584-5b11-4a8f-84db-e85291124721', 'Liderlik Yetkinlik Envanteri - İç Anadolu Otomotiv', 'İç Anadolu Otomotiv için liderlik yetkinlik değerlendirmesi', true, now(), now())
ON CONFLICT (id) DO NOTHING;

-- Add assignments for new inventories
INSERT INTO assignments (id, inventory_id, token, expires_at, is_active, created_at, updated_at) VALUES
('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1', 'akdeniz-kisilik-' || substr(md5(random()::text), 1, 8), now() + interval '1 year', true, now(), now()),
('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaab', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2', 'akdeniz-liderlik-' || substr(md5(random()::text), 1, 8), now() + interval '1 year', true, now(), now()),
('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1', 'ege-kisilik-' || substr(md5(random()::text), 1, 8), now() + interval '1 year', true, now(), now()),
('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbc', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2', 'ege-liderlik-' || substr(md5(random()::text), 1, 8), now() + interval '1 year', true, now(), now()),
('cccccccc-cccc-cccc-cccc-cccccccccccc', 'cccccccc-cccc-cccc-cccc-cccccccccc1', 'karadeniz-kisilik-' || substr(md5(random()::text), 1, 8), now() + interval '1 year', true, now(), now()),
('cccccccc-cccc-cccc-cccc-cccccccccccd', 'cccccccc-cccc-cccc-cccc-cccccccccc2', 'karadeniz-liderlik-' || substr(md5(random()::text), 1, 8), now() + interval '1 year', true, now(), now()),
('dddddddd-dddd-dddd-dddd-dddddddddddd', 'dddddddd-dddd-dddd-dddd-dddddddddd1', 'marmara-kisilik-' || substr(md5(random()::text), 1, 8), now() + interval '1 year', true, now(), now()),
('dddddddd-dddd-dddd-dddd-ddddddddddde', 'dddddddd-dddd-dddd-dddd-dddddddddd2', 'marmara-liderlik-' || substr(md5(random()::text), 1, 8), now() + interval '1 year', true, now(), now()),
('eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee', 'eeeeeeee-eeee-eeee-eeee-eeeeeeeeee1', 'icanadolu-kisilik-' || substr(md5(random()::text), 1, 8), now() + interval '1 year', true, now(), now()),
('eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeef', 'eeeeeeee-eeee-eeee-eeee-eeeeeeeeee2', 'icanadolu-liderlik-' || substr(md5(random()::text), 1, 8), now() + interval '1 year', true, now(), now())
ON CONFLICT (id) DO NOTHING;

-- Distribute participants across companies by updating their assignment_id
-- Get participant IDs and distribute them round-robin across the 12 assignments (2 per company * 6 companies = 12)
WITH participant_list AS (
  SELECT id, ROW_NUMBER() OVER (ORDER BY created_at) as rn
  FROM participants
),
assignment_list AS (
  SELECT id, ROW_NUMBER() OVER (ORDER BY id) as rn
  FROM assignments
),
total_assignments AS (
  SELECT COUNT(*) as cnt FROM assignments
)
UPDATE participants p
SET assignment_id = al.id
FROM participant_list pl
JOIN assignment_list al ON ((pl.rn - 1) % (SELECT cnt FROM total_assignments)) + 1 = al.rn
WHERE p.id = pl.id;