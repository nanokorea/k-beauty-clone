DROP POLICY IF EXISTS products_public_read ON public.products;
CREATE POLICY products_public_read ON public.products FOR SELECT TO anon USING (is_active);
CREATE POLICY products_auth_read ON public.products FOR SELECT TO authenticated
USING (is_active OR (select public.has_role((select auth.uid()), 'admin'::public.app_role)));

DROP POLICY IF EXISTS inquiries_insert_anyone ON public.inquiries;
CREATE POLICY inquiries_insert_anon ON public.inquiries FOR INSERT TO anon
WITH CHECK (user_id IS NULL AND status = 'new' AND admin_note IS NULL
  AND length(name) BETWEEN 1 AND 100 AND length(email) BETWEEN 3 AND 255 AND length(message) BETWEEN 1 AND 5000);
CREATE POLICY inquiries_insert_auth ON public.inquiries FOR INSERT TO authenticated
WITH CHECK ((user_id IS NULL OR user_id = (select auth.uid())) AND status = 'new' AND admin_note IS NULL
  AND length(name) BETWEEN 1 AND 100 AND length(email) BETWEEN 3 AND 255 AND length(message) BETWEEN 1 AND 5000);