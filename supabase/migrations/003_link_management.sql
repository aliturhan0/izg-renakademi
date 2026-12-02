-- Link Management Features
-- Add max_participants and show_results columns to assignments table

ALTER TABLE assignments
ADD COLUMN IF NOT EXISTS max_participants INTEGER,
ADD COLUMN IF NOT EXISTS show_results BOOLEAN DEFAULT FALSE;

-- Index for participant count queries
CREATE INDEX IF NOT EXISTS idx_assignments_max_participants ON assignments(max_participants);

-- Update existing assignments to have show_results = FALSE by default
UPDATE assignments SET show_results = FALSE WHERE show_results IS NULL;