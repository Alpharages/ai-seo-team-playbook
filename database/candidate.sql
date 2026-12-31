-- Optional, session-local helper for the trusted operator. No grants or automatic approval.
-- Use bound parameters and an explicit transaction. See ../docs/supervised-lessons.md.
CREATE FUNCTION pg_temp.submit_candidate(
  candidate_id learning.slug, origin_id learning.slug, project learning.slug,
  verified_author learning.actor, lesson_owner learning.actor, draft jsonb
) RETURNS void LANGUAGE plpgsql SECURITY INVOKER SET search_path = pg_catalog AS $$
DECLARE
 scalar_fields constant text[] := ARRAY['lesson','suspected_cause','reversal_plan','gaps'];
 list_fields constant text[] := ARRAY['alternatives','affected_uses','unaffected_uses'];
 k text;
BEGIN
 IF jsonb_typeof(draft) IS DISTINCT FROM 'object' THEN
  RAISE EXCEPTION 'expected a draft object' USING ERRCODE='22023';
 END IF;
 IF draft - scalar_fields - list_fields <> '{}'::jsonb THEN
  RAISE EXCEPTION 'unexpected draft field' USING ERRCODE='22023';
 END IF;
 FOREACH k IN ARRAY scalar_fields LOOP
  IF jsonb_typeof(draft->k) IS DISTINCT FROM 'string' OR (draft->>k) !~ '[^[:space:]]' THEN
   RAISE EXCEPTION 'expected nonblank text for %', k USING ERRCODE='22023';
  END IF;
 END LOOP;
 FOREACH k IN ARRAY list_fields LOOP
  IF jsonb_typeof(draft->k) IS DISTINCT FROM 'array' THEN
   RAISE EXCEPTION 'expected a list for %', k USING ERRCODE='22023';
  END IF;
  IF jsonb_array_length(draft->k)=0 OR EXISTS (
    SELECT FROM jsonb_array_elements(draft->k) AS item(v)
    WHERE jsonb_typeof(v)<>'string' OR (v #>> '{}') !~ '[^[:space:]]'
  ) THEN RAISE EXCEPTION 'expected a nonempty list of nonblank strings for %', k USING ERRCODE='22023'; END IF;
 END LOOP;

 PERFORM 1 FROM learning.attempts a WHERE a.attempt_id=origin_id AND a.purpose='original'
   AND a.scope=project AND a.performer=verified_author;
 IF NOT FOUND THEN RAISE EXCEPTION 'no matching original attempt' USING ERRCODE='P0002'; END IF;

 INSERT INTO learning.lessons(lesson_id,version,scope_level,applies_to,author,owner,lesson,
   suspected_cause,alternatives,affected_uses,unaffected_uses,reversal_plan,gaps)
 VALUES (candidate_id,1,'role',project||':'||verified_author,verified_author,lesson_owner,
   draft->>'lesson',draft->>'suspected_cause',ARRAY(SELECT jsonb_array_elements_text(draft->'alternatives')),
   ARRAY(SELECT jsonb_array_elements_text(draft->'affected_uses')),
   ARRAY(SELECT jsonb_array_elements_text(draft->'unaffected_uses')),draft->>'reversal_plan',draft->>'gaps');
 INSERT INTO learning.refs(lesson_id,lesson_version,purpose,target_attempt_id)
 VALUES (candidate_id,1,'origin',origin_id);
END $$;
