-- Fails with an error if the library is incomplete or the reader role reaches more than the two rule views.
SET search_path = pg_catalog;
DO $$
DECLARE bad text;
BEGIN
 IF (SELECT count(*) FROM public.approved_rules) <> 47 OR (SELECT count(*) FROM public.experiment_rules) <> 2
  OR (SELECT count(*) FROM public.points) <> 373 THEN RAISE EXCEPTION 'expected 47 approved rules, 2 experiment rules and 373 points'; END IF;
 SELECT string_agg(c.oid::regclass::text, ', ') INTO bad
 FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
 WHERE n.nspname IN ('public', 'learning') AND c.relkind IN ('r', 'v', 'm', 'p', 'f')
  AND has_table_privilege('seo_rules_reader', c.oid, 'SELECT') <> (n.nspname = 'public' AND c.relname IN ('approved_rules', 'experiment_rules'));
 IF bad IS NOT NULL THEN RAISE EXCEPTION 'wrong read access for the reader: %', bad; END IF;
 SELECT string_agg(c.oid::regclass::text, ', ') INTO bad
 FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
 WHERE n.nspname IN ('public', 'learning') AND c.relkind IN ('r', 'v', 'm', 'p', 'f')
  AND has_table_privilege('seo_rules_reader', c.oid, 'INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER');
 IF bad IS NOT NULL THEN RAISE EXCEPTION 'the reader can write to: %', bad; END IF;
 IF has_schema_privilege('seo_rules_reader', 'learning', 'USAGE') OR has_schema_privilege('seo_rules_reader', 'public', 'CREATE')
 THEN RAISE EXCEPTION 'the reader has a schema right it must not have'; END IF;
END $$;

-- The same limits, tried as the reader itself.
SET ROLE seo_rules_reader;
DO $$
DECLARE t text;
BEGIN
 IF (SELECT count(*) FROM public.approved_rules) <> 47 OR (SELECT count(*) FROM public.experiment_rules) <> 2
 THEN RAISE EXCEPTION 'the reader does not see all rules'; END IF;
 FOREACH t IN ARRAY ARRAY['public.rules', 'public.reviews', 'public.points', 'public.sources', 'public.current_rule_evidence', 'learning.events'] LOOP
  BEGIN
   EXECUTE 'SELECT 1 FROM ' || t || ' LIMIT 1';
  EXCEPTION WHEN insufficient_privilege THEN CONTINUE;
  END;
  RAISE EXCEPTION 'the reader can read %', t;
 END LOOP;
 FOREACH t IN ARRAY ARRAY['public.approved_rules', 'public.experiment_rules'] LOOP
  BEGIN
   EXECUTE 'DELETE FROM ' || t;
  EXCEPTION WHEN insufficient_privilege THEN CONTINUE;
   WHEN object_not_in_prerequisite_state THEN CONTINUE;
  END;
  RAISE EXCEPTION 'the reader can delete from %', t;
 END LOOP;
END $$;
RESET ROLE;
\echo database check passed
