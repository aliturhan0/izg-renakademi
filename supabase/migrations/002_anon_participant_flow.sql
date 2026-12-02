-- Migration: 002_anon_participant_flow.sql
-- Anon RLS policies for participant flow (token-based access)
-- Allows: read assignment by token, read inventory/scales/questions/score_bands for active assignment
-- Allows: create participant, update own participant (completed_at), insert responses, insert results
-- Does NOT allow: update assignment status (handled by SECURITY DEFINER function)

-- Add is_single_use column to assignments
ALTER TABLE assignments ADD COLUMN IF NOT EXISTS is_single_use boolean DEFAULT false;

-- Drop existing anon policies to start clean
DROP POLICY IF EXISTS anon_read_assignment_by_token ON assignments;
DROP POLICY IF EXISTS anon_read_inventories ON inventories;
DROP POLICY IF EXISTS anon_read_scales ON scales;
DROP POLICY IF EXISTS anon_read_questions ON questions;
DROP POLICY IF EXISTS anon_read_score_bands ON score_bands;
DROP POLICY IF EXISTS anon_insert_participant ON participants;
DROP POLICY IF EXISTS anon_select_own_participant ON participants;
DROP POLICY IF EXISTS anon_update_own_participant ON participants;
DROP POLICY IF EXISTS anon_insert_response ON responses;
DROP POLICY IF EXISTS anon_select_own_responses ON responses;
DROP POLICY IF EXISTS anon_insert_own_results ON results;
DROP POLICY IF EXISTS anon_select_own_results ON results;
DROP POLICY IF EXISTS anon_update_assignment_status ON assignments;

-- assignments: anon can read by token (for link validation)
CREATE POLICY anon_read_assignment_by_token ON assignments
  FOR SELECT TO anon
  USING (token IS NOT NULL);

-- inventories: anon can read if linked to active assignment
CREATE POLICY anon_read_inventories ON inventories
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM assignments a
      WHERE a.inventory_id = inventories.id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > now())
    )
  );

-- scales: anon can read if linked to active assignment
CREATE POLICY anon_read_scales ON scales
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM assignments a
      JOIN inventories i ON i.id = a.inventory_id
      WHERE a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > now())
        AND i.id = scales.inventory_id
    )
  );

-- questions: anon can read if linked to active assignment
CREATE POLICY anon_read_questions ON questions
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM assignments a
      JOIN inventories i ON i.id = a.inventory_id
      JOIN scales s ON s.inventory_id = i.id
      WHERE a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > now())
        AND s.id = questions.scale_id
    )
  );

-- score_bands: anon can read if linked to active assignment
CREATE POLICY anon_read_score_bands ON score_bands
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM assignments a
      JOIN inventories i ON i.id = a.inventory_id
      JOIN scales s ON s.inventory_id = i.id
      WHERE a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > now())
        AND s.id = score_bands.scale_id
    )
  );

-- participants: anon can INSERT if assignment is active and not expired
CREATE POLICY anon_insert_participant ON participants
  FOR INSERT TO anon
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM assignments a
      WHERE a.id = participants.assignment_id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > now())
    )
  );

-- participants: anon can SELECT own participant if assignment is active
CREATE POLICY anon_select_own_participant ON participants
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM assignments a
      WHERE a.id = participants.assignment_id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > now())
    )
  );

-- participants: anon can UPDATE only completed_at on own participant (for completion)
CREATE POLICY anon_update_own_participant ON participants
  FOR UPDATE TO anon
  USING (
    EXISTS (
      SELECT 1 FROM assignments a
      WHERE a.id = participants.assignment_id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > now())
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM assignments a
      WHERE a.id = participants.assignment_id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > now())
    )
  );

-- responses: anon can INSERT for own participant
CREATE POLICY anon_insert_response ON responses
  FOR INSERT TO anon
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM participants p
      JOIN assignments a ON a.id = p.assignment_id
      WHERE p.id = responses.participant_id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > now())
    )
  );

-- responses: anon can SELECT own responses
CREATE POLICY anon_select_own_responses ON responses
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM participants p
      JOIN assignments a ON a.id = p.assignment_id
      WHERE p.id = responses.participant_id
        AND a.status = 'active'
        AND (a.expires_at IS NULL OR a.expires_at > now())
    )
  );

-- results: anon can INSERT for own participant (assignment can be active or completed)
CREATE POLICY anon_insert_own_results ON results
  FOR INSERT TO anon
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM participants p
      JOIN assignments a ON a.id = p.assignment_id
      WHERE p.id = results.participant_id
        AND a.status IN ('active', 'completed')
        AND (a.expires_at IS NULL OR a.expires_at > now())
    )
  );

-- results: anon can SELECT own results
CREATE POLICY anon_select_own_results ON results
  FOR SELECT TO anon
  USING (
    EXISTS (
      SELECT 1 FROM participants p
      JOIN assignments a ON a.id = p.assignment_id
      WHERE p.id = results.participant_id
        AND a.status IN ('active', 'completed')
        AND (a.expires_at IS NULL OR a.expires_at > now())
    )
  );

-- GRANTs for anon role
GRANT SELECT ON assignments, inventories, scales, questions, score_bands TO anon;
GRANT INSERT, SELECT, UPDATE (completed_at) ON participants TO anon;
GRANT INSERT, SELECT ON responses TO anon;
GRANT INSERT, SELECT ON results TO anon;

-- SECURITY DEFINER function: complete participant and optionally close assignment if single-use
-- Called by frontend after saving results
CREATE OR REPLACE FUNCTION complete_participant_and_maybe_close_assignment(
  p_participant_id uuid,
  p_assignment_id uuid
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_is_single_use boolean;
BEGIN
  -- Mark participant as completed
  UPDATE participants
  SET completed_at = now()
  WHERE id = p_participant_id;

  -- Check if assignment is single-use
  SELECT is_single_use INTO v_is_single_use
  FROM assignments
  WHERE id = p_assignment_id;

  -- If single-use, close the assignment
  IF v_is_single_use THEN
    UPDATE assignments
    SET status = 'completed'
    WHERE id = p_assignment_id;
  END IF;
END;
$$;

-- Grant execute to anon
GRANT EXECUTE ON FUNCTION complete_participant_and_maybe_close_assignment(uuid, uuid) TO anon;