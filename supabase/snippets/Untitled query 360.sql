INSERT INTO public.admin_profiles (id, email)
VALUES ('01823457-b309-4d7e-82bb-1e4dae7c7abc', 'admin@izgorenakademi.com')
ON CONFLICT (id) DO UPDATE SET email = EXCLUDED.email;