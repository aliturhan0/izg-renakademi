INSERT INTO public.admin_profiles (id, email, full_name)
VALUES ('b0687617-e234-45c9-9b5d-0fcea3a77ca6', 'admin@izgorenakademi.com', 'Admin Kullanıcı')
ON CONFLICT (id) DO UPDATE
SET email = EXCLUDED.email,
    full_name = COALESCE(public.admin_profiles.full_name, EXCLUDED.full_name);