SELECT id, full_name, completed_at, assignment_id
FROM public.participants
ORDER BY created_at DESC
LIMIT 5;

SELECT participant_id, scale_id, raw_score, normalized_score, band_label
FROM public.results
LIMIT 10;