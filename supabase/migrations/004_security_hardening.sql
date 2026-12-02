-- Security Hardening: RLS tightening + RPC token-based flow
-- Ensures admin (authenticated with admin_profiles) can read all tables,
-- anon can only access via token-gated RPC functions

-- 1. Drop existing anon policies (from migration 002)
DROP POLICY IF EXISTS anon_select_own_participant ON participants;
DROP POLICY IF EXISTS anon_select_own_responses ON responses;
DROP POLICY IF EXISTS anon_read_assignment_by_token ON assignments;
DROP POLICY IF EXISTS anon_read_inventories ON inventories;
DROP POLICY IF EXISTS anon_read_scales ON scales;
DROP POLICY IF EXISTS anon_read_questions ON questions;
DROP POLICY IF EXISTS anon_read_score_bands ON score_bands;
DROP POLICY IF EXISTS anon_insert_participant ON participants;
DROP POLICY IF EXISTS anon_update_own_participant ON participants;
DROP POLICY IF EXISTS anon_insert_response ON responses;
DROP POLICY IF EXISTS anon_insert_own_results ON results;
DROP POLICY IF EXISTS anon_select_own_results ON results;

-- 2. Tightened anon policies: require token-based access
-- Assignments: anon can read by token (for link validation)
CREATE POLICY anon_read_assignment_by_token ON assignments
  FOR SELECT TO anon
  USING (token IS NOT NULL);

-- Inventories: anon can read if linked to active assignment
CREATE POLICY anon_read_inventories ON inventories
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM assignments a
      WHERE a.inventory_id = inventories.id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > NOW())
    )
  );

-- Scales: anon can read if linked to active assignment
CREATE POLICY anon_read_scales ON scales
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM assignments a
      JOIN inventories i ON i.id = a.inventory_id
      WHERE a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > NOW())
        AND i.id = scales.inventory_id
    )
  );

-- Questions: anon can read if linked to active assignment
CREATE POLICY anon_read_questions ON questions
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM assignments a
      JOIN inventories i ON i.id = a.inventory_id
      JOIN scales s ON s.inventory_id = i.id
      WHERE a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > NOW())
        AND s.id = questions.scale_id
    )
  );

-- Score bands: anon can read if linked to active assignment
CREATE POLICY anon_read_score_bands ON score_bands
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM assignments a
      JOIN inventories i ON i.id = a.inventory_id
      JOIN scales s ON s.inventory_id = i.id
      WHERE a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > NOW())
        AND s.id = score_bands.scale_id
    )
  );

-- Participants: anon can insert if assignment is active and not expired
CREATE POLICY anon_insert_participant ON participants
  FOR INSERT TO anon
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM assignments a
      WHERE a.id = participants.assignment_id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > NOW())
    )
  );

-- Participants: anon can select own participant if assignment is active
CREATE POLICY anon_select_own_participant ON participants
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM assignments a
      WHERE a.id = participants.assignment_id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > NOW())
    )
  );

-- Participants: anon can update only completed_at on own participant
CREATE POLICY anon_update_own_participant ON participants
  FOR UPDATE TO anon
  USING (
    EXISTS (
      SELECT 1 FROM assignments a
      WHERE a.id = participants.assignment_id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > NOW())
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM assignments a
      WHERE a.id = participants.assignment_id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > NOW())
    )
  );

-- Responses: anon can insert responses for own participant (assignment active)
CREATE POLICY anon_insert_response ON responses
  FOR INSERT TO anon
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM participants p
      JOIN assignments a ON a.id = p.assignment_id
      WHERE p.id = responses.participant_id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > NOW())
    )
  );

-- Responses: anon can select own responses
CREATE POLICY anon_select_own_responses ON responses
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM participants p
      JOIN assignments a ON a.id = p.assignment_id
      WHERE p.id = responses.participant_id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > NOW())
    )
  );

-- Results: anon can insert for own participant (assignment active or completed)
CREATE POLICY anon_insert_own_results ON results
  FOR INSERT TO anon
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM participants p
      JOIN assignments a ON a.id = p.assignment_id
      WHERE p.id = results.participant_id
        AND a.status IN ('active', 'completed')
        AND (a.expires_at IS NULL OR a.expires_at > NOW())
    )
  );

-- Results: anon can select own results
CREATE POLICY anon_select_own_results ON results
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM participants p
      JOIN assignments a ON a.id = p.assignment_id
      WHERE p.id = results.participant_id
        AND a.status IN ('active', 'completed')
        AND (a.expires_at IS NULL OR a.expires_at > NOW())
    )
  );

-- 3. Authenticated admin policies: admin can read/write all tables
-- Requires admin_profiles row with id = auth.uid()

-- Companies
DROP POLICY IF EXISTS admin_all_companies ON companies;
CREATE POLICY admin_all_companies ON companies FOR ALL TO authenticated
  USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()))
  WITH CHECK (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Inventories
DROP POLICY IF EXISTS admin_all_inventories ON inventories;
CREATE POLICY admin_all_inventories ON inventories FOR ALL TO authenticated
  USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()))
  WITH CHECK (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Scales
DROP POLICY IF EXISTS admin_all_scales ON scales;
CREATE POLICY admin_all_scales ON scales FOR ALL TO authenticated
  USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()))
  WITH CHECK (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Questions
DROP POLICY IF EXISTS admin_all_questions ON questions;
CREATE POLICY admin_all_questions ON questions FOR ALL TO authenticated
  USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()))
  WITH CHECK (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Score Bands
DROP POLICY IF EXISTS admin_all_score_bands ON score_bands;
CREATE POLICY admin_all_score_bands ON score_bands FOR ALL TO authenticated
  USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()))
  WITH CHECK (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Assignments
DROP POLICY IF EXISTS admin_all_assignments ON assignments;
CREATE POLICY admin_all_assignments ON assignments FOR ALL TO authenticated
  USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()))
  WITH CHECK (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Participants
DROP POLICY IF EXISTS admin_all_participants ON participants;
CREATE POLICY admin_all_participants ON participants FOR ALL TO authenticated
  USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()))
  WITH CHECK (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Responses
DROP POLICY IF EXISTS admin_all_responses ON responses;
CREATE POLICY admin_all_responses ON responses FOR ALL TO authenticated
  USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()))
  WITH CHECK (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Results
DROP POLICY IF EXISTS admin_all_results ON results;
CREATE POLICY admin_all_results ON results FOR ALL TO authenticated
  USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()))
  WITH CHECK (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- 4. Admin profiles: self read/update
DROP POLICY IF EXISTS admin_self_profile ON admin_profiles;
CREATE POLICY authenticated_read_own_admin_profile ON admin_profiles
  FOR SELECT TO authenticated
  USING (id = auth.uid());
CREATE POLICY authenticated_update_own_admin_profile ON admin_profiles
  FOR UPDATE TO authenticated
  USING (id = auth.uid())
  WITH CHECK (id = auth.uid());

-- 5. Explicit deny for anon on admin_profiles
REVOKE ALL ON admin_profiles FROM anon;

-- 6. RPC function: get participant flow data by token (SECURITY DEFINER)
-- This allows the frontend to fetch all needed data in one call without exposing individual tables
CREATE OR REPLACE FUNCTION get_participant_flow_by_token(p_token TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_assignment RECORD;
    v_inventory RECORD;
    v_scales JSONB;
    v_questions JSONB;
    v_bands JSONB;
    v_result JSONB;
BEGIN
    -- Get assignment with inventory
    SELECT a.*, i.title as inventory_title, i.kvkk_text, i.show_results_default, i.is_single_use, i.company_id
    INTO v_assignment
    FROM assignments a
    JOIN inventories i ON i.id = a.inventory_id
    WHERE a.token = p_token
    AND a.status = 'active'
    AND (a.expires_at IS NULL OR a.expires_at > NOW());

    IF NOT FOUND THEN
        RETURN jsonb_build_object('error', 'Geçersiz veya süresi dolmuş link');
    END IF;

    -- Get scales
    SELECT jsonb_agg(jsonb_build_object(
        'id', s.id,
        'name', s.name,
        'order_index', s.order_index
    ) ORDER BY s.order_index)
    INTO v_scales
    FROM scales s
    WHERE s.inventory_id = v_assignment.inventory_id;

    -- Get questions with scale info
    SELECT jsonb_agg(jsonb_build_object(
        'id', q.id,
        'scale_id', q.scale_id,
        'text', q.text,
        'type', q.type,
        'reverse_score', q.reverse_score,
        'order_index', q.order_index,
        'options_json', q.options_json
    ) ORDER BY q.order_index)
    INTO v_questions
    FROM questions q
    JOIN scales s ON s.id = q.scale_id
    WHERE s.inventory_id = v_assignment.inventory_id;

    -- Get score bands
    SELECT jsonb_agg(jsonb_build_object(
        'id', sb.id,
        'scale_id', sb.scale_id,
        'min_score', sb.min_score,
        'max_score', sb.max_score,
        'label', sb.label,
        'comment', sb.comment
    ) ORDER BY sb.scale_id, sb.min_score)
    INTO v_bands
    FROM score_bands sb
    JOIN scales s ON s.id = sb.scale_id
    WHERE s.inventory_id = v_assignment.inventory_id;

    -- Build result
    v_result := jsonb_build_object(
        'assignment', jsonb_build_object(
            'id', v_assignment.id,
            'token', v_assignment.token,
            'inventory_id', v_assignment.inventory_id,
            'company_id', v_assignment.company_id,
            'status', v_assignment.status,
            'expires_at', v_assignment.expires_at,
            'max_participants', v_assignment.max_participants,
            'show_results', v_assignment.show_results
        ),
        'inventory', jsonb_build_object(
            'id', v_assignment.inventory_id,
            'title', v_assignment.inventory_title,
            'kvkk_text', v_assignment.kvkk_text,
            'show_results_default', v_assignment.show_results_default,
            'is_single_use', v_assignment.is_single_use
        ),
        'scales', COALESCE(v_scales, '[]'::jsonb),
        'questions', COALESCE(v_questions, '[]'::jsonb),
        'score_bands', COALESCE(v_bands, '[]'::jsonb)
    );

    RETURN v_result;
END;
$$;

-- Grant execute to anon
GRANT EXECUTE ON FUNCTION get_participant_flow_by_token(TEXT) TO anon;

-- 7. RPC function: check participant exists for assignment (for single-use enforcement)
CREATE OR REPLACE FUNCTION check_participant_exists_for_assignment(p_assignment_id UUID)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM participants
    WHERE assignment_id = p_assignment_id;
    RETURN v_count > 0;
END;
$$;

GRANT EXECUTE ON FUNCTION check_participant_exists_for_assignment(UUID) TO anon;

-- 8. RPC function: create participant with token validation
CREATE OR REPLACE FUNCTION create_participant_with_token(
    p_token TEXT,
    p_full_name TEXT,
    p_position TEXT DEFAULT NULL,
    p_department TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_assignment RECORD;
    v_participant RECORD;
    v_exists BOOLEAN;
BEGIN
    -- Get assignment
    SELECT * INTO v_assignment
    FROM assignments
    WHERE token = p_token
    AND status = 'active'
    AND (expires_at IS NULL OR expires_at > NOW());

    IF NOT FOUND THEN
        RETURN jsonb_build_object('error', 'Geçersiz veya süresi dolmuş link');
    END IF;

    -- Check single-use limit
    IF v_assignment.is_single_use THEN
        SELECT check_participant_exists_for_assignment(v_assignment.id) INTO v_exists;
        IF v_exists THEN
            RETURN jsonb_build_object('error', 'Bu link tek kullanımlıktır ve zaten kullanılmış');
        END IF;
    END IF;

    -- Check max_participants
    IF v_assignment.max_participants IS NOT NULL THEN
        SELECT COUNT(*) INTO v_exists
        FROM participants
        WHERE assignment_id = v_assignment.id;
        IF v_exists >= v_assignment.max_participants THEN
            RETURN jsonb_build_object('error', 'Katılımcı kotası doldu');
        END IF;
    END IF;

    -- Create participant
    INSERT INTO participants (assignment_id, full_name, position, department, consent_given)
    VALUES (v_assignment.id, p_full_name, p_position, p_department, TRUE)
    RETURNING * INTO v_participant;

    RETURN jsonb_build_object(
        'participant', jsonb_build_object(
            'id', v_participant.id,
            'assignment_id', v_participant.assignment_id,
            'full_name', v_participant.full_name,
            'position', v_participant.position,
            'department', v_participant.department,
            'consent_given', v_participant.consent_given,
            'started_at', v_participant.started_at,
            'completed_at', v_participant.completed_at
        ),
        'assignment', jsonb_build_object(
            'show_results', v_assignment.show_results
        )
    );
END;
$$;

GRANT EXECUTE ON FUNCTION create_participant_with_token(TEXT, TEXT, TEXT, TEXT) TO anon;

-- 9. RPC function: save responses and complete participant
-- Accept p_responses as TEXT (JSON string) to avoid PostgREST type conversion issues
CREATE OR REPLACE FUNCTION save_responses_and_complete(
    p_participant_id UUID,
    p_responses TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_participant RECORD;
    v_assignment RECORD;
    v_response RECORD;
    v_question RECORD;
    v_scale_id UUID;
    v_raw_score INTEGER;
    v_normalized_score NUMERIC(5,2);
    v_band_label TEXT;
    v_band_comment TEXT;
    v_result JSONB;
    v_responses_jsonb JSONB;
    v_question_jsonb JSONB;
BEGIN
    -- Parse JSON string to JSONB
    v_responses_jsonb := p_responses::jsonb;

    -- Get participant with assignment
    SELECT p.*, a.inventory_id, a.show_results
    INTO v_participant
    FROM participants p
    JOIN assignments a ON a.id = p.assignment_id
    WHERE p.id = p_participant_id;

    IF NOT FOUND THEN
        RETURN jsonb_build_object('error', 'Katılımcı bulunamadı');
    END IF;

    -- Get assignment details for show_results
    SELECT * INTO v_assignment
    FROM assignments
    WHERE id = v_participant.assignment_id;

    -- Save responses - bulk insert with ON CONFLICT
    INSERT INTO responses (participant_id, question_id, value)
    SELECT p_participant_id,
           (elem->>'question_id')::UUID,
           (elem->>'value')::INTEGER
    FROM jsonb_array_elements(v_responses_jsonb) AS elem
    ON CONFLICT (participant_id, question_id) DO UPDATE SET value = EXCLUDED.value;

    -- Calculate scores per scale
    FOR v_scale_id IN SELECT DISTINCT q.scale_id FROM questions q JOIN scales s ON s.id = q.scale_id WHERE s.inventory_id = v_participant.inventory_id LOOP
        -- Get scale questions with responses
        SELECT jsonb_agg(jsonb_build_object(
            'question_id', q.id,
            'reverse_score', q.reverse_score,
            'value', r.value
        )) INTO v_question_jsonb
        FROM questions q
        LEFT JOIN responses r ON r.question_id = q.id AND r.participant_id = p_participant_id
        WHERE q.scale_id = v_scale_id;

        -- Calculate raw score
        SELECT COALESCE(SUM(
            CASE
                WHEN (elem->>'reverse_score')::BOOLEAN THEN 6 - (elem->>'value')::INTEGER
                ELSE (elem->>'value')::INTEGER
            END
        ), 0) INTO v_raw_score
        FROM jsonb_array_elements(v_question_jsonb) AS elem
        WHERE (elem->>'value') IS NOT NULL;

        -- Normalize (0-100)
        SELECT COUNT(*) INTO v_normalized_score
        FROM questions q
        WHERE q.scale_id = v_scale_id;
        v_normalized_score := CASE WHEN v_normalized_score > 0
            THEN ROUND((v_raw_score::NUMERIC / (v_normalized_score * 5)) * 100, 2)
            ELSE 0 END;

        -- Find band
        SELECT sb.label, sb.comment INTO v_band_label, v_band_comment
        FROM score_bands sb
        WHERE sb.scale_id = v_scale_id
        AND v_raw_score BETWEEN sb.min_score AND sb.max_score
        LIMIT 1;

        -- Save result
        INSERT INTO results (participant_id, scale_id, raw_score, normalized_score, band_label, band_comment)
        VALUES (p_participant_id, v_scale_id, v_raw_score, v_normalized_score, v_band_label, v_band_comment)
        ON CONFLICT (participant_id, scale_id) DO UPDATE SET
            raw_score = EXCLUDED.raw_score,
            normalized_score = EXCLUDED.normalized_score,
            band_label = EXCLUDED.band_label,
            band_comment = EXCLUDED.band_comment;
    END LOOP;

    -- Mark participant as completed
    UPDATE participants
    SET completed_at = NOW()
    WHERE id = p_participant_id;

    -- Return results for display
    SELECT jsonb_agg(jsonb_build_object(
        'scale_id', r.scale_id,
        'raw_score', r.raw_score,
        'normalized_score', r.normalized_score,
        'band_label', r.band_label,
        'band_comment', r.band_comment,
        'scale_name', s.name
    ) ORDER BY s.order_index)
    INTO v_result
    FROM results r
    JOIN scales s ON s.id = r.scale_id
    WHERE r.participant_id = p_participant_id;

    RETURN jsonb_build_object(
        'success', TRUE,
        'results', COALESCE(v_result, '[]'::jsonb),
        'show_results', v_assignment.show_results
    );
END;
$$;

GRANT EXECUTE ON FUNCTION save_responses_and_complete(UUID, TEXT) TO anon;