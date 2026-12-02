# KARARLAR

1. Supabase local CLI (Docker) - veritabanı ve auth lokal
2. Admin auth: Supabase Auth email/password + RLS
3. PDF: @react-pdf/renderer (client-side)
4. Excel: xlsx (sheetjs)
5. Token: nanoid 21-char URL-safe
6. Auto-save: localStorage + Supabase sync (debounced 500ms)
7. Single-use link: assignments.is_single_use + participant exists check
8. Sample inventory: 30 questions, 5 scales, 5-point Likert, "ÖRNEK" tag
9. Color palette: CSS variables + Tailwind config, dark mode via class strategy
10. No external deploy - only local dev
11. question_count trigger: reads inventory_id from scales table via scale_id (handles INSERT/UPDATE/DELETE)
12. Seed: fixed UUIDs for idempotency, ON CONFLICT (id) DO NOTHING
13. score_bands: gen_random_uuid() - acceptable duplicate on re-seed
14. Unused Supabase services stopped: Auth, Realtime, Storage, Studio, Pooler, Imgproxy
15. Tailwind v4 PostCSS plugin has ECANCELED errors - using Tailwind v3 instead
16. CSS variables for background/foreground defined in :root and .dark, mapped in tailwind.config.js
17. Participant flow: 4 screens (Welcome → InfoForm → Question → Complete)
18. Auto-save to localStorage on every answer, sync to Supabase in background
19. Scoring: reverse_score handled (6-value), normalized to 0-100, band matching