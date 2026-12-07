ALTER TABLE public.patients ADD COLUMN IF NOT EXISTS horario_fim text;
ALTER TABLE public.patients ADD COLUMN IF NOT EXISTS anexos jsonb NOT NULL DEFAULT '[]'::jsonb;
INSERT INTO storage.buckets (id, name, public) VALUES ('patient-files', 'patient-files', false) ON CONFLICT (id) DO UPDATE SET public = false;
DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname='storage' AND tablename='objects' AND policyname='patient-files-select-own') THEN EXECUTE 'CREATE POLICY "patient-files-select-own" ON storage.objects FOR SELECT TO authenticated USING (bucket_id = ''patient-files'' AND (storage.foldername(name))[1] = auth.uid()::text)'; END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname='storage' AND tablename='objects' AND policyname='patient-files-insert-own') THEN EXECUTE 'CREATE POLICY "patient-files-insert-own" ON storage.objects FOR INSERT TO authenticated WITH CHECK (bucket_id = ''patient-files'' AND (storage.foldername(name))[1] = auth.uid()::text)'; END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname='storage' AND tablename='objects' AND policyname='patient-files-update-own') THEN EXECUTE 'CREATE POLICY "patient-files-update-own" ON storage.objects FOR UPDATE TO authenticated USING (bucket_id = ''patient-files'' AND (storage.foldername(name))[1] = auth.uid()::text) WITH CHECK (bucket_id = ''patient-files'' AND (storage.foldername(name))[1] = auth.uid()::text)'; END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname='storage' AND tablename='objects' AND policyname='patient-files-delete-own') THEN EXECUTE 'CREATE POLICY "patient-files-delete-own" ON storage.objects FOR DELETE TO authenticated USING (bucket_id = ''patient-files'' AND (storage.foldername(name))[1] = auth.uid()::text)'; END IF;
END $$;

ALTER TABLE public.patients ADD COLUMN IF NOT EXISTS paciente_vinculado_id uuid REFERENCES public.patients(id) ON DELETE SET NULL;
