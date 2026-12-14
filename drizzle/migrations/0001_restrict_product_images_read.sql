DROP POLICY IF EXISTS "Public read product images" ON storage.objects;
CREATE POLICY "Admins read product images" ON storage.objects FOR SELECT TO authenticated
USING (bucket_id = 'product-images' AND (select public.has_role((select auth.uid()), 'admin'::public.app_role)));