-- Migration: 007_admin_otp.sql
-- OTP table for admin phone verification (dev/test mode without SMS)

CREATE TABLE admin_otp_codes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    code TEXT NOT NULL, -- 6-digit code
    phone TEXT NOT NULL, -- phone number (for dev: any string)
    expires_at TIMESTAMPTZ NOT NULL,
    attempts INTEGER DEFAULT 0,
    max_attempts INTEGER DEFAULT 3,
    verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_admin_otp_user ON admin_otp_codes(user_id);
CREATE INDEX idx_admin_otp_expires ON admin_otp_codes(expires_at);

ALTER TABLE admin_otp_codes ENABLE ROW LEVEL SECURITY;

-- Admin can manage OTP codes
CREATE POLICY admin_all_otp ON admin_otp_codes FOR ALL TO authenticated
    USING (EXISTS (SELECT 1 FROM admin_profiles WHERE id = auth.uid()));

-- Function to create OTP code (SECURITY DEFINER for anon/dev use)
CREATE OR REPLACE FUNCTION create_admin_otp(
    p_user_id UUID,
    p_phone TEXT,
    p_code TEXT,
    p_expires_minutes INTEGER DEFAULT 3
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_expires_at TIMESTAMPTZ := NOW() + (p_expires_minutes || ' minutes')::INTERVAL;
BEGIN
    -- Delete any existing unverified codes for this user
    DELETE FROM admin_otp_codes
    WHERE user_id = p_user_id AND verified = FALSE;

    -- Insert new code
    INSERT INTO admin_otp_codes (user_id, code, phone, expires_at, max_attempts)
    VALUES (p_user_id, p_code, p_phone, v_expires_at, 3);

    RETURN jsonb_build_object('success', TRUE, 'expires_at', v_expires_at);
END;
$$;

GRANT EXECUTE ON FUNCTION create_admin_otp(UUID, TEXT, TEXT, INTEGER) TO anon;

-- Function to verify OTP code
CREATE OR REPLACE FUNCTION verify_admin_otp(
    p_user_id UUID,
    p_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_otp RECORD;
BEGIN
    SELECT * INTO v_otp
    FROM admin_otp_codes
    WHERE user_id = p_user_id AND verified = FALSE
    ORDER BY created_at DESC
    LIMIT 1;

    IF NOT FOUND THEN
        RETURN jsonb_build_object('success', FALSE, 'error', 'Kod bulunamadı veya süresi dolmuş');
    END IF;

    -- Check expiry
    IF v_otp.expires_at < NOW() THEN
        RETURN jsonb_build_object('success', FALSE, 'error', 'Kod süresi dolmuş');
    END IF;

    -- Check attempts
    IF v_otp.attempts >= v_otp.max_attempts THEN
        RETURN jsonb_build_object('success', FALSE, 'error', 'Maksimum deneme hakkı aşıldı');
    END IF;

    -- Increment attempts
    UPDATE admin_otp_codes SET attempts = attempts + 1 WHERE id = v_otp.id;

    -- Check code
    IF v_otp.code <> p_code THEN
        RETURN jsonb_build_object('success', FALSE, 'error', 'Geçersiz kod', 'remaining_attempts', v_otp.max_attempts - v_otp.attempts - 1);
    END IF;

    -- Mark verified
    UPDATE admin_otp_codes SET verified = TRUE WHERE id = v_otp.id;

    RETURN jsonb_build_object('success', TRUE);
END;
$$;

GRANT EXECUTE ON FUNCTION verify_admin_otp(UUID, TEXT) TO anon;

-- Function to resend OTP
CREATE OR REPLACE FUNCTION resend_admin_otp(
    p_user_id UUID,
    p_phone TEXT,
    p_expires_minutes INTEGER DEFAULT 3
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    v_code TEXT := LPAD(FLOOR(RANDOM() * 1000000)::TEXT, 6, '0');
BEGIN
    -- In dev mode, return the code for testing
    IF current_setting('app.dev_mode', TRUE) = 'true' THEN
        RETURN jsonb_build_object('success', TRUE, 'dev_code', v_code);
    END IF;

    -- Production: send SMS here
    -- For now, just create the code
    RETURN create_admin_otp(p_user_id, p_phone, v_code, p_expires_minutes);
END;
$$;

GRANT EXECUTE ON FUNCTION resend_admin_otp(UUID, TEXT, INTEGER) TO anon;