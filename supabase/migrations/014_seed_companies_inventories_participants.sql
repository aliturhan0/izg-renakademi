-- Seed companies (6 total)
INSERT INTO companies (id, name, created_at) VALUES
('11111111-1111-1111-1111-111111111111', 'İzgören Akademi Bursa', now()),
('a7834fa5-7239-477f-b4f0-c87445c2a5a2', 'Akdeniz Teknoloji A.Ş.', now()),
('1009d909-dfaf-492c-bf06-c9257e2791e1', 'Ege Lojistik San. Tic. Ltd. Şti.', now()),
('3d1dfa71-0677-4d49-ac4c-543df109958a', 'Karadeniz Enerji Üretim A.Ş.', now()),
('306dc296-fbca-4507-8c28-e5462401c0b7', 'Marmara Finansal Hizmetler A.Ş.', now()),
('4164f584-5b11-4a8f-84db-e85291124721', 'İç Anadolu Otomotiv Sanayi A.Ş.', now())
ON CONFLICT (id) DO NOTHING;

-- Seed inventories (2 per company = 12 total)
-- İzgören Akademi Bursa (original 2)
INSERT INTO inventories (id, company_id, title, description, estimated_minutes, question_count, kvkk_text, show_results_default, is_single_use, is_sample, created_at) VALUES
('22222222-2222-2222-2222-222222222222', '11111111-1111-1111-1111-111111111111', 'Kişilik ve Yetenek Envanteri - ÖRNEK', 'Örnek kişilik ve yetenek envanteri', 15, 40, 'KVKK metni', true, false, true, now()),
('66666666-6666-6666-6666-666666666666', '11111111-1111-1111-1111-111111111111', 'Liderlik Yetkinlik Envanteri - ÖRNEK 2', 'Örnek liderlik yetkinlik envanteri', 20, 40, 'KVKK metni', true, false, true, now())
ON CONFLICT (id) DO NOTHING;

-- Akdeniz Teknoloji
INSERT INTO inventories (id, company_id, title, description, estimated_minutes, question_count, kvkk_text, show_results_default, is_single_use, is_sample, created_at) VALUES
('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1', 'a7834fa5-7239-477f-b4f0-c87445c2a5a2', 'Kişilik ve Yetenek Envanteri - Akdeniz Teknoloji', 'Akdeniz Teknoloji için kişilik ve yetenek değerlendirmesi', 15, 40, 'KVKK metni', true, false, false, now()),
('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2', 'a7834fa5-7239-477f-b4f0-c87445c2a5a2', 'Liderlik Yetkinlik Envanteri - Akdeniz Teknoloji', 'Akdeniz Teknoloji için liderlik yetkinlik değerlendirmesi', 20, 40, 'KVKK metni', true, false, false, now())
ON CONFLICT (id) DO NOTHING;

-- Ege Lojistik
INSERT INTO inventories (id, company_id, title, description, estimated_minutes, question_count, kvkk_text, show_results_default, is_single_use, is_sample, created_at) VALUES
('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1', '1009d909-dfaf-492c-bf06-c9257e2791e1', 'Kişilik ve Yetenek Envanteri - Ege Lojistik', 'Ege Lojistik için kişilik ve yetenek değerlendirmesi', 15, 40, 'KVKK metni', true, false, false, now()),
('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2', '1009d909-dfaf-492c-bf06-c9257e2791e1', 'Liderlik Yetkinlik Envanteri - Ege Lojistik', 'Ege Lojistik için liderlik yetkinlik değerlendirmesi', 20, 40, 'KVKK metni', true, false, false, now())
ON CONFLICT (id) DO NOTHING;

-- Karadeniz Enerji
INSERT INTO inventories (id, company_id, title, description, estimated_minutes, question_count, kvkk_text, show_results_default, is_single_use, is_sample, created_at) VALUES
('cccccccc-cccc-cccc-cccc-cccccccccc1', '3d1dfa71-0677-4d49-ac4c-543df109958a', 'Kişilik ve Yetenek Envanteri - Karadeniz Enerji', 'Karadeniz Enerji için kişilik ve yetenek değerlendirmesi', 15, 40, 'KVKK metni', true, false, false, now()),
('cccccccc-cccc-cccc-cccc-cccccccccc2', '3d1dfa71-0677-4d49-ac4c-543df109958a', 'Liderlik Yetkinlik Envanteri - Karadeniz Enerji', 'Karadeniz Enerji için liderlik yetkinlik değerlendirmesi', 20, 40, 'KVKK metni', true, false, false, now())
ON CONFLICT (id) DO NOTHING;

-- Marmara Finans
INSERT INTO inventories (id, company_id, title, description, estimated_minutes, question_count, kvkk_text, show_results_default, is_single_use, is_sample, created_at) VALUES
('dddddddd-dddd-dddd-dddd-dddddddddd1', '306dc296-fbca-4507-8c28-e5462401c0b7', 'Kişilik ve Yetenek Envanteri - Marmara Finans', 'Marmara Finansal Hizmetler için kişilik ve yetenek değerlendirmesi', 15, 40, 'KVKK metni', true, false, false, now()),
('dddddddd-dddd-dddd-dddd-dddddddddd2', '306dc296-fbca-4507-8c28-e5462401c0b7', 'Liderlik Yetkinlik Envanteri - Marmara Finans', 'Marmara Finansal Hizmetler için liderlik yetkinlik değerlendirmesi', 20, 40, 'KVKK metni', true, false, false, now())
ON CONFLICT (id) DO NOTHING;

-- İç Anadolu Otomotiv
INSERT INTO inventories (id, company_id, title, description, estimated_minutes, question_count, kvkk_text, show_results_default, is_single_use, is_sample, created_at) VALUES
('eeeeeeee-eeee-eeee-eeee-eeeeeeeeee1', '4164f584-5b11-4a8f-84db-e85291124721', 'Kişilik ve Yetenek Envanteri - İç Anadolu Otomotiv', 'İç Anadolu Otomotiv için kişilik ve yetenek değerlendirmesi', 15, 40, 'KVKK metni', true, false, false, now()),
('eeeeeeee-eeee-eeee-eeee-eeeeeeeeee2', '4164f584-5b11-4a8f-84db-e85291124721', 'Liderlik Yetkinlik Envanteri - İç Anadolu Otomotiv', 'İç Anadolu Otomotiv için liderlik yetkinlik değerlendirmesi', 20, 40, 'KVKK metni', true, false, false, now())
ON CONFLICT (id) DO NOTHING;