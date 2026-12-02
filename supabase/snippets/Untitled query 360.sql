INSERT INTO public.admin_profiles (id, email)
SELECT id, email FROM auth.users WHERE email = 'admin@izgorenakademi.com'
ON CONFLICT (id) DO NOTHING;