DROP POLICY IF EXISTS "Anyone can read quiz questions" ON public.cms_quiz_questions;
CREATE POLICY "Signed-in users can read quiz questions" ON public.cms_quiz_questions FOR SELECT TO authenticated USING ((select auth.uid()) IS NOT NULL);
DROP POLICY IF EXISTS "Anyone can view lesson images" ON storage.objects;