-- İzgören Akademi Bursa - Initial Schema
-- Enums
CREATE TYPE question_type AS ENUM ('likert', 'multiple_choice');
CREATE TYPE assignment_status AS ENUM ('active', 'completed', 'expired');

-- Companies
CREATE TABLE companies (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Inventories (test envanterleri)
CREATE TABLE inventories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    company_id UUID REFERENCES companies(id) ON DELETE SET NULL,
    title TEXT NOT NULL,
    description TEXT,
    estimated_minutes INTEGER DEFAULT 15,
    question_count INTEGER DEFAULT 0,
    kvkk_text TEXT NOT NULL DEFAULT 'KVKK aydınlatma metni...',
    show_results_default BOOLEAN DEFAULT FALSE,
    is_single_use BOOLEAN DEFAULT TRUE,
    is_sample BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Scales (ölçekler: örn. Dışadönüklük, Sorumluluk)
CREATE TABLE scales (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inventory_id UUID NOT NULL REFERENCES inventories(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    order_index INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Questions
CREATE TABLE questions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    scale_id UUID NOT NULL REFERENCES scales(id) ON DELETE CASCADE,
    text TEXT NOT NULL,
    type question_type DEFAULT 'likert',
    options_json JSONB,
    reverse_score BOOLEAN DEFAULT FALSE,
    order_index INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Score Bands (puan aralıklarına göre yorum)
CREATE TABLE score_bands (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    scale_id UUID NOT NULL REFERENCES scales(id) ON DELETE CASCADE,
    min_score INTEGER NOT NULL,
    max_score INTEGER NOT NULL,
    label TEXT NOT NULL,
    comment TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Assignments (envanter + şirket + token)
CREATE TABLE assignments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    inventory_id UUID NOT NULL REFERENCES inventories(id) ON DELETE CASCADE,
    company_id UUID REFERENCES companies(id) ON DELETE SET NULL,
    token TEXT NOT NULL UNIQUE,
    expires_at TIMESTAMPTZ,
    status assignment_status DEFAULT 'active',
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Participants
CREATE TABLE participants (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    assignment_id UUID NOT NULL REFERENCES assignments(id) ON DELETE CASCADE,
    full_name TEXT NOT NULL,
    position TEXT,
    department TEXT,
    consent_given BOOLEAN DEFAULT FALSE,
    started_at TIMESTAMPTZ DEFAULT NOW(),
    completed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Responses (her cevap ayrı satır, zaman damgalı)
CREATE TABLE responses (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    participant_id UUID NOT NULL REFERENCES participants(id) ON DELETE CASCADE,
    question_id UUID NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    value INTEGER NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (participant_id, question_id)
);

-- Results (katılımcı başına ölçek puanları)
CREATE TABLE results (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    participant_id UUID NOT NULL REFERENCES participants(id) ON DELETE CASCADE,
    scale_id UUID NOT NULL REFERENCES scales(id) ON DELETE CASCADE,
    raw_score INTEGER NOT NULL,
    normalized_score NUMERIC(5,2) NOT NULL,
    band_label TEXT,
    band_comment TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (participant_id, scale_id)
);

-- Admin users (Supabase Auth ile yönetilecek, bu tablo opsiyonel metadata için)
CREATE TABLE admin_profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    email TEXT NOT NULL,
    full_name TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE companies ENABLE ROW LEVEL SECURITY;
ALTER TABLE inventories ENABLE ROW LEVEL SECURITY;
ALTER TABLE scales ENABLE ROW LEVEL SECURITY;
ALTER TABLE questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE score_bands ENABLE ROW LEVEL SECURITY;
ALTER TABLE assignments ENABLE ROW LEVEL SECURITY;
ALTER TABLE participants ENABLE ROW LEVEL SECURITY;
ALTER TABLE responses ENABLE ROW LEVEL SECURITY;
ALTER TABLE results ENABLE ROW LEVEL SECURITY;
ALTER TABLE admin_profiles ENABLE ROW LEVEL SECURITY;

-- RLS Policies

-- Companies: admin only
CREATE POLICY "admin_all_companies" ON companies FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Inventories: admin all, anon read sample/active assignments
CREATE POLICY "admin_all_inventories" ON inventories FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));
CREATE POLICY "anon_read_inventories" ON inventories FOR SELECT TO anon
    USING (is_sample = TRUE OR EXISTS (
        SELECT 1 FROM assignments a WHERE a.inventory_id = inventories.id AND a.status = 'active' AND (a.expires_at IS NULL OR a.expires_at > NOW())
    ));

-- Scales: admin all
CREATE POLICY "admin_all_scales" ON scales FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Questions: admin all
CREATE POLICY "admin_all_questions" ON questions FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Score Bands: admin all
CREATE POLICY "admin_all_score_bands" ON score_bands FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Assignments: admin all, anon read by token
CREATE POLICY "admin_all_assignments" ON assignments FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));
CREATE POLICY "anon_read_assignment_by_token" ON assignments FOR SELECT TO anon
    USING (token IS NOT NULL);

-- Participants: admin all, anon insert own (via assignment token), anon select own
CREATE POLICY "admin_all_participants" ON participants FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));
CREATE POLICY "anon_insert_participant" ON participants FOR INSERT TO anon
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM assignments a
            WHERE a.id = assignment_id
            AND a.status = 'active'
            AND (a.expires_at IS NULL OR a.expires_at > NOW())
        )
    );
CREATE POLICY "anon_select_own_participant" ON participants FOR SELECT TO anon
    USING (
        EXISTS (
            SELECT 1 FROM assignments a
            WHERE a.id = assignment_id
            AND a.status = 'active'
            AND (a.expires_at IS NULL OR a.expires_at > NOW())
        )
    );

-- Responses: admin all, anon insert/select own
CREATE POLICY "admin_all_responses" ON responses FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));
CREATE POLICY "anon_insert_response" ON responses FOR INSERT TO anon
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM participants p
            JOIN assignments a ON a.id = p.assignment_id
            WHERE p.id = participant_id
            AND a.status = 'active'
            AND (a.expires_at IS NULL OR a.expires_at > NOW())
        )
    );
CREATE POLICY "anon_select_own_responses" ON responses FOR SELECT TO anon
    USING (
        EXISTS (
            SELECT 1 FROM participants p
            JOIN assignments a ON a.id = p.assignment_id
            WHERE p.id = participant_id
            AND a.status = 'active'
            AND (a.expires_at IS NULL OR a.expires_at > NOW())
        )
    );

-- Results: admin only
CREATE POLICY "admin_all_results" ON results FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Admin profiles: self read/update
CREATE POLICY "admin_self_profile" ON admin_profiles FOR ALL TO authenticated
    USING (id = auth.uid());

-- Indexes
CREATE INDEX idx_inventories_company ON inventories(company_id);
CREATE INDEX idx_scales_inventory ON scales(inventory_id);
CREATE INDEX idx_questions_scale ON questions(scale_id);
CREATE INDEX idx_score_bands_scale ON score_bands(scale_id);
CREATE INDEX idx_assignments_token ON assignments(token);
CREATE INDEX idx_assignments_inventory ON assignments(inventory_id);
CREATE INDEX idx_participants_assignment ON participants(assignment_id);
CREATE INDEX idx_responses_participant ON responses(participant_id);
CREATE INDEX idx_results_participant ON results(participant_id);

-- Function to update question_count on inventories
CREATE OR REPLACE FUNCTION update_question_count()
RETURNS TRIGGER AS $$
DECLARE
    inv_id UUID;
BEGIN
    -- Determine the affected inventory_id from NEW (insert/update) or OLD (delete)
    IF TG_OP = 'DELETE' THEN
        SELECT s.inventory_id INTO inv_id FROM scales s WHERE s.id = OLD.scale_id;
    ELSE
        SELECT s.inventory_id INTO inv_id FROM scales s WHERE s.id = NEW.scale_id;
    END IF;

    IF inv_id IS NOT NULL THEN
        UPDATE inventories
        SET question_count = (
            SELECT COUNT(*) FROM questions q
            JOIN scales s ON s.id = q.scale_id
            WHERE s.inventory_id = inv_id
        )
        WHERE id = inv_id;
    END IF;
    RETURN COALESCE(NEW, OLD);
END;
$$ LANGUAGE plpgsql;

-- Trigger on questions
CREATE TRIGGER trigger_update_question_count
AFTER INSERT OR UPDATE OR DELETE ON questions
FOR EACH ROW EXECUTE FUNCTION update_question_count();