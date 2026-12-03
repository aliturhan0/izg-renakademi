INSERT INTO public.admin_profiles (id, email, full_name)
SELECT id, email, 'Admin Kullanıcı'
FROM auth.users
WHERE email = 'admin@izgorenakademi.com'
ON CONFLICT (id) DO UPDATE
SET email = EXCLUDED.email,
    full_name = COALESCE(public.admin_profiles.full_name, EXCLUDED.full_name);