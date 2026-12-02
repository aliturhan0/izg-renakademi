SELECT p.id, p.full_name, p.completed_at, a.token, i.title AS envanter, c.name AS sirket
FROM public.participants p
LEFT JOIN public.assignments a ON a.id = p.assignment_id
LEFT JOIN public.inventories i ON i.id = a.inventory_id
LEFT JOIN public.companies c ON c.id = a.company_id
ORDER BY p.created_at DESC
LIMIT 5;