-- Migration: 010_remove_aal2_requirement.sql
-- Remove AAL2 requirement from admin RLS policies
-- admin_profiles check is sufficient for authorization
-- AAL2 was blocking dev/admin access when MFA is bypassed

-- Companies
DROP POLICY IF EXISTS admin_all_companies ON companies;
CREATE POLICY admin_all_companies ON companies FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Inventories: admin (no AAL2), anon read sample/active
DROP POLICY IF EXISTS admin_all_inventories ON inventories;
CREATE POLICY admin_all_inventories ON inventories FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));
-- anon_read_inventories unchanged

-- Scales
DROP POLICY IF EXISTS admin_all_scales ON scales;
CREATE POLICY admin_all_scales ON scales FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Questions
DROP POLICY IF EXISTS admin_all_questions ON questions;
CREATE POLICY admin_all_questions ON questions FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Score Bands
DROP POLICY IF EXISTS admin_all_score_bands ON score_bands;
CREATE POLICY admin_all_score_bands ON score_bands FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Assignments: admin (no AAL2), anon read by token
DROP POLICY IF EXISTS admin_all_assignments ON assignments;
CREATE POLICY admin_all_assignments ON assignments FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));
-- anon_read_assignment_by_token unchanged

-- Participants: admin (no AAL2), anon insert/select own
DROP POLICY IF EXISTS admin_all_participants ON participants;
CREATE POLICY admin_all_participants ON participants FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));
-- anon_insert_participant, anon_select_own_participant unchanged

-- Responses: admin (no AAL2), anon insert/select own
DROP POLICY IF EXISTS admin_all_responses ON responses;
CREATE POLICY admin_all_responses ON responses FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));
-- anon_insert_response, anon_select_own_responses unchanged

-- Results: admin (no AAL2)
DROP POLICY IF EXISTS admin_all_results ON results;
CREATE POLICY admin_all_results ON results FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Admin OTP codes
DROP POLICY IF EXISTS admin_all_otp ON admin_otp_codes;
CREATE POLICY admin_all_otp ON admin_otp_codes FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));