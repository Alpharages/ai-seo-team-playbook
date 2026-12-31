-- Synthetic example for a disposable, freshly seeded PostgreSQL 16 database only.
-- Run in a new psql session. ROLLBACK does not rewind identity sequences.
\set ON_ERROR_STOP on
BEGIN;
SET LOCAL search_path = pg_catalog;
SET LOCAL lock_timeout = '2s';
DO $$ BEGIN
 IF current_database() <> 'seo_rules' OR EXISTS (SELECT FROM learning.attempts)
    OR EXISTS (SELECT FROM learning.lessons) OR EXISTS (SELECT FROM learning.events)
    OR EXISTS (SELECT FROM learning.refs) THEN
  RAISE EXCEPTION 'Use an empty learning record in a disposable seo_rules database';
 END IF;
END $$;
\ir candidate.sql

INSERT INTO learning.attempts
 (attempt_id, case_id, attempt_no, purpose, performer, scope, reconstructed_expectation, decision_criterion, gaps)
VALUES ('demo-first', 'case-one', 1, 'original', 'o07-eden', 'sample', false, 'Name the missing task.', 'Synthetic fixture only');

DO $$
DECLARE
 draft jsonb := '{"lesson":"Compare the task against the existing guide first.",
   "suspected_cause":"Inventory not checked.","alternatives":["Inventory incomplete"],
   "affected_uses":["Proposing another guide"],"unaffected_uses":["Different buyer task"],
   "reversal_plan":"Suspend and review if distinct tasks are suppressed.","gaps":"Fixture only"}';
 bad jsonb;
 failed_constraint text;
BEGIN
 FOREACH bad IN ARRAY ARRAY[draft || '{"decision":"retain"}'::jsonb, draft || '{"author":"vera"}'::jsonb,
    draft - 'lesson', jsonb_set(draft,'{alternatives}','[null]'), jsonb_set(draft,'{lesson}','42')] LOOP
  BEGIN
   PERFORM pg_temp.submit_candidate('demo','demo-first','sample','o07-eden','miles',bad);
   RAISE EXCEPTION 'accepted an invalid draft';
  EXCEPTION WHEN invalid_parameter_value THEN NULL;
  END;
 END LOOP;
 BEGIN
  PERFORM pg_temp.submit_candidate('demo','demo-first','other','o07-eden','miles',draft);
  RAISE EXCEPTION 'accepted the wrong project';
 EXCEPTION WHEN no_data_found THEN NULL;
 END;
 BEGIN
  PERFORM pg_temp.submit_candidate('demo','demo-first','sample','o01-aria','miles',draft);
  RAISE EXCEPTION 'accepted the wrong author';
 EXCEPTION WHEN no_data_found THEN NULL;
 END;
 PERFORM pg_temp.submit_candidate('demo','demo-first','sample','o07-eden','miles',draft);
 BEGIN
  PERFORM pg_temp.submit_candidate('demo','demo-first','sample','o07-eden','miles',draft);
  RAISE EXCEPTION 'duplicate accepted';
 EXCEPTION WHEN unique_violation THEN NULL;
 END;
 IF NOT EXISTS (SELECT FROM learning.lessons l JOIN learning.refs r ON (l.lesson_id,l.version)=(r.lesson_id,r.lesson_version)
    WHERE l.lesson_id='demo' AND l.version=1 AND l.scope_level='role' AND l.applies_to='sample:o07-eden'
    AND r.purpose='origin' AND r.target_attempt_id='demo-first')
    OR EXISTS (SELECT FROM learning.current_lessons) OR EXISTS (SELECT FROM learning.events) THEN
  RAISE EXCEPTION 'wrong scope, missing origin or premature approval';
 END IF;
 BEGIN
  INSERT INTO learning.events(event_id,lesson_id,lesson_version,subject_author,kind,actor,occurred_at,outcome,missing_observation,simulated_outcome)
  VALUES ('demo-self','demo',1,'o07-eden','evidence_review','o07-eden',now(),'pass',false,true);
  RAISE EXCEPTION 'self-review accepted';
 EXCEPTION WHEN check_violation THEN
  GET STACKED DIAGNOSTICS failed_constraint = CONSTRAINT_NAME;
  IF failed_constraint <> 'events_independent' THEN RAISE; END IF;
 END;
END $$;

-- Demonstrate the two different links. A link alone is NOT evidence of a passing test.
INSERT INTO learning.attempts
 (attempt_id,case_id,attempt_no,purpose,performer,scope,predicted_outcome,reconstructed_expectation,
  decision_criterion,criterion_frozen_at,started_at,gaps)
VALUES ('demo-replay','case-one',2,'replay','o07-eden','sample','Reuse the guide.',false,
        'No duplicate proposed.',now(),now(),'Synthetic fixture only'),
       ('demo-fresh','case-two',1,'regression','o07-eden','sample','Identify a different task.',false,
        'Do not suppress the new task.',now(),now(),'Synthetic fixture only');
INSERT INTO learning.refs(lesson_id,lesson_version,purpose,target_attempt_id)
VALUES ('demo',1,'retest','demo-replay'),('demo',1,'retest','demo-fresh');
SET CONSTRAINTS ALL IMMEDIATE;
DO $$ BEGIN
 IF (SELECT count(*) FROM learning.refs WHERE purpose='retest' AND lesson_id='demo') <> 2
   OR EXISTS (SELECT FROM learning.current_lessons) THEN RAISE EXCEPTION 'unexpected retest state'; END IF;
END $$;
ROLLBACK;
\echo learning intake check passed
