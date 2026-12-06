-- Migration: 009_participant_cards.sql
-- 3rd Step: Target/Behavior/Development cards for each scale

CREATE TABLE participant_cards (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    participant_id UUID NOT NULL REFERENCES participants(id) ON DELETE CASCADE,
    scale_id UUID NOT NULL REFERENCES scales(id) ON DELETE CASCADE,
    target_text TEXT,      -- Hedef: Ne ulaşmak istiyorum?
    behavior_text TEXT,    -- Davranış: Şu an nasıl davranıyorum?
    development_text TEXT, -- Gelişim: Ne yapmalıyım?
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE (participant_id, scale_id)
);

-- Enable RLS
ALTER TABLE participant_cards ENABLE ROW LEVEL SECURITY;

-- Admin policies
CREATE POLICY admin_all_participant_cards ON participant_cards
    FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()))
    WITH CHECK (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Anon policies: participant can insert/select/update own cards
CREATE POLICY anon_insert_participant_cards ON participant_cards
    FOR INSERT TO anon
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM participants p
            JOIN assignments a ON a.id = p.assignment_id
            WHERE p.id = participant_cards.participant_id
              AND a.status IN ('active', 'completed')
              AND (a.expires_at IS NULL OR a.expires_at > NOW())
        )
    );

CREATE POLICY anon_select_own_participant_cards ON participant_cards
    FOR SELECT TO anon
    USING (
        EXISTS (
            SELECT 1 FROM participants p
            JOIN assignments a ON a.id = p.assignment_id
            WHERE p.id = participant_cards.participant_id
              AND a.status IN ('active', 'completed')
              AND (a.expires_at IS NULL OR a.expires_at > NOW())
        )
    );

CREATE POLICY anon_update_own_participant_cards ON participant_cards
    FOR UPDATE TO anon
    USING (
        EXISTS (
            SELECT 1 FROM participants p
            JOIN assignments a ON a.id = p.assignment_id
            WHERE p.id = participant_cards.participant_id
              AND a.status IN ('active', 'completed')
              AND (a.expires_at IS NULL OR a.expires_at > NOW())
        )
    )
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM participants p
            JOIN assignments a ON a.id = p.assignment_id
            WHERE p.id = participant_cards.participant_id
              AND a.status IN ('active', 'completed')
              AND (a.expires_at IS NULL OR a.expires_at > NOW())
        )
    );

-- Index
CREATE INDEX idx_participant_cards_participant ON participant_cards(participant_id);
CREATE INDEX idx_participant_cards_scale ON participant_cards(scale_id);

-- Trigger for updated_at
CREATE OR REPLACE FUNCTION update_participant_cards_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_participant_cards_updated_at
    BEFORE UPDATE ON participant_cards
    FOR EACH ROW EXECUTE FUNCTION update_participant_cards_updated_at();