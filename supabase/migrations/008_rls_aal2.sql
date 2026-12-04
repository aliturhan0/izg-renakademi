-- Migration: 008_rls_aal2.sql
-- Strengthen admin RLS policies to require AAL2 (MFA verified)
-- Participant policies remain unchanged (allow anon access for test taking)

-- Drop existing admin policies
DROP POLICY IF EXISTS admin_all_companies ON companies;
DROP POLICY IF EXISTS admin_all_inventories ON inventories;
DROP POLICY IF EXISTS admin_all_scales ON scales;
DROP POLICY IF EXISTS admin_all_questions ON questions;
DROP POLICY IF EXISTS admin_all_score_bands ON score_bands;
DROP POLICY IF EXISTS admin_all_assignments ON assignments;
DROP POLICY IF EXISTS admin_all_participants ON participants;
DROP POLICY IF EXISTS admin_all_responses ON responses;
DROP POLICY IF EXISTS admin_all_results ON results;
DROP POLICY IF EXISTS admin_self_profile ON admin_profiles;
DROP POLICY IF EXISTS admin_all_otp ON admin_otp_codes;

-- Companies: admin with AAL2 only
CREATE POLICY admin_all_companies ON companies FOR ALL TO authenticated
    USING (
        EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid())
        AND (auth.jwt() ->> 'aal') = 'aal2'
    );

-- Inventories: admin AAL2, anon read sample/active
CREATE POLICY admin_all_inventories ON inventories FOR ALL TO authenticated
    USING (
        EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid())
        AND (auth.jwt() ->> 'aal') = 'aal2'
    );
CREATE POLICY anon_read_inventories ON inventories FOR SELECT TO anon
    USING (is_sample = TRUE OR EXISTS (
        SELECT 1 FROM assignments a WHERE a.inventory_id = inventories.id AND a.status = 'active' AND (a.expires_at IS NULL OR a.expires_at > NOW())
    ));

-- Scales: admin AAL2
CREATE POLICY admin_all_scales ON scales FOR ALL TO authenticated
    USING (
        EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid())
        AND (auth.jwt() ->> 'aal') = 'aal2'
    );

-- Questions: admin AAL2
CREATE POLICY admin_all_questions ON questions FOR ALL TO authenticated
    USING (
        EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid())
        AND (auth.jwt() ->> 'aal') = 'aal2'
    );

-- Score Bands: admin AAL2
CREATE POLICY admin_all_score_bands ON score_bands FOR ALL TO authenticated
    USING (
        EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid())
        AND (auth.jwt() ->> 'aal') = 'aal2'
    );

-- Assignments: admin AAL2, anon read by token
CREATE POLICY admin_all_assignments ON assignments FOR ALL TO authenticated
    USING (
        EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid())
        AND (auth.jwt() ->> 'aal') = 'aal2'
    );
CREATE POLICY anon_read_assignment_by_token ON assignments FOR SELECT TO anon
    USING (token IS NOT NULL);

-- Participants: admin AAL2, anon insert/select own (via assignment token)
CREATE POLICY admin_all_participants ON participants FOR ALL TO authenticated
    USING (
        EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid())
        AND (auth.jwt() ->> 'aal') = 'aal2'
    );
CREATE POLICY anon_insert_participant ON participants FOR INSERT TO anon
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM assignments a
            WHERE a.id = participants.assignment_id
            AND a.status = 'active'
            AND (a.expires_at IS NULL OR a.expires_at > NOW())
        )
    );
CREATE POLICY anon_select_own_participant ON participants FOR SELECT TO anon
    USING (
        EXISTS (
            SELECT 1 FROM assignments a
            WHERE a.id = participants.assignment_id
            AND a.status = 'active'
            AND (a.expires_at IS NULL OR a.expires_at > NOW())
        )
    );

-- Responses: admin AAL2, anon insert/select own
CREATE POLICY admin_all_responses ON responses FOR ALL TO authenticated
    USING (
        EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid())
        AND (auth.jwt() ->> 'aal') = 'aal2'
    );
CREATE POLICY anon_insert_response ON responses FOR INSERT TO anon
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM participants p
            JOIN assignments a ON a.id = p.assignment_id
            WHERE p.id = responses.participant_id
            AND a.status = 'active'
            AND (a.expires_at IS NULL OR a.expires_at > NOW())
        )
    );
CREATE POLICY anon_select_own_responses ON responses FOR SELECT TO anon
    USING (
        EXISTS (
            SELECT 1 FROM participants p
            JOIN assignments a ON a.id = p.assignment_id
            WHERE p.id = responses.participant_id
            AND a.status = 'active'
            AND (a.expires_at IS NULL OR a.expires_at > NOW())
        )
    );

-- Results: admin AAL2 only (participants never read results directly)
CREATE POLICY admin_all_results ON results FOR ALL TO authenticated
    USING (
        EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid())
        AND (auth.jwt() ->> 'aal') = 'aal2'
    );

-- Admin profiles: self read/update (no AAL2 needed for self-profile)
CREATE POLICY admin_self_profile ON admin_profiles FOR ALL TO authenticated
    USING (id = auth.uid());

-- Admin OTP codes: admin AAL2 only
CREATE POLICY admin_all_otp ON admin_otp_codes FOR ALL TO authenticated
    USING (
        EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid())
        AND (auth.jwt() ->> 'aal') = 'aal2'
    );