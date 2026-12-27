-- Rule library and learning record. PostgreSQL 16, empty database, run as a superuser:
--   createdb seo_rules && cd database && psql -X -d seo_rules -v ON_ERROR_STOP=1 -f schema.sql -f seed.sql -f check.sql
-- Creates one role without login, seo_rules_reader, that can read the two rule views and nothing else.


SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

CREATE SCHEMA learning;

COMMENT ON SCHEMA learning IS 'Project learning record, append only, operator access only. No secrets, private site data, raw prompts or answer keys.';

CREATE DOMAIN learning.actor AS text
	CONSTRAINT actor_known CHECK ((VALUE = ANY (ARRAY['o01-aria'::text, 'o02-felix'::text, 'o03-lena'::text, 'o04-jasper'::text, 'o05-noor'::text, 'o06-rhea'::text, 'o07-eden'::text, 'o08-juno'::text, 'o09-sofia'::text, 'o10-owen'::text, 'o11-mira'::text, 'o12-theo'::text, 'o13-lyra'::text, 'o14-zara'::text, 'o15-remy'::text, 'o16-finn'::text, 'o17-dara'::text, 'o18-quinn'::text, 'c01-nora'::text, 'c02-eli'::text, 'c03-iris'::text, 'c04-themis'::text, 'c05-ezra'::text, 'c06-clara'::text, 'c07-robin'::text, 'c08-hugo'::text, 'c09-ada'::text, 'vera'::text, 'miles'::text, 'team'::text, 'claude-code'::text, 'codex'::text, 'owner'::text])));

CREATE DOMAIN learning.filled AS text
	CONSTRAINT filled_text CHECK ((btrim(VALUE) <> ''::text));

CREATE DOMAIN learning.relpath AS text
	CONSTRAINT path_relative CHECK (((btrim(VALUE) <> ''::text) AND (VALUE !~ '(^[/~]|\\|//|(^|/)[.][.]?(/|$)|[[:cntrl:]])'::text)));

CREATE DOMAIN learning.sha256 AS text
	CONSTRAINT sha256_format CHECK ((VALUE ~ '^[0-9a-f]{64}$'::text));

CREATE DOMAIN learning.slug AS text
	CONSTRAINT slug_format CHECK ((VALUE ~ '^[a-z0-9]+([.-][a-z0-9]+)*$'::text));

CREATE FUNCTION learning.append_only() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
BEGIN
 RAISE EXCEPTION 'learning.% is append only, % refused', TG_TABLE_NAME, TG_OP
  USING ERRCODE = '55000', CONSTRAINT = 'append_only';
END $$;

CREATE FUNCTION learning.check_event() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO ''
    AS $$
BEGIN
 IF NEW.kind = 'correction' AND NOT EXISTS (
   SELECT FROM learning.events o WHERE o.event_id = NEW.corrects_event_id AND o.event_seq < NEW.event_seq
   AND ROW(o.attempt_id, o.lesson_id, o.lesson_version) IS NOT DISTINCT FROM ROW(NEW.attempt_id, NEW.lesson_id, NEW.lesson_version))
 THEN RAISE EXCEPTION 'Event % corrects an event of another subject', NEW.event_id
  USING ERRCODE = 'check_violation', CONSTRAINT = 'correction_same_subject'; END IF;

 -- Simulated and real events never support each other: every lookup below stays in the same world.
 -- narrow, revise, withdraw and reversal end a version; only a new version can be retained after that.
 IF NEW.decision = 'retain' AND EXISTS (SELECT FROM learning.events s WHERE (s.lesson_id, s.lesson_version) = (NEW.lesson_id, NEW.lesson_version)
   AND s.simulated_outcome = NEW.simulated_outcome AND s.event_seq < NEW.event_seq AND (s.kind = 'reversal' OR s.decision <> 'retain'))
 THEN RAISE EXCEPTION 'Lesson % v% was suspended or withdrawn, a new version is needed', NEW.lesson_id, NEW.lesson_version
  USING ERRCODE = 'check_violation', CONSTRAINT = 'retain_needs_new_version'; END IF;

 -- Wider than role scope: the newest evidence review of this exact version must be a pass, by a third person.
 IF NEW.decision = 'retain'
 AND (SELECT l.scope_level FROM learning.lessons l WHERE (l.lesson_id, l.version) = (NEW.lesson_id, NEW.lesson_version)) <> 'role'
 AND (SELECT r.outcome = 'pass' AND r.actor <> NEW.actor
      FROM learning.events r WHERE r.kind = 'evidence_review' AND r.event_seq < NEW.event_seq AND r.simulated_outcome = NEW.simulated_outcome
      AND (r.lesson_id, r.lesson_version) = (NEW.lesson_id, NEW.lesson_version)
      ORDER BY r.event_seq DESC LIMIT 1) IS NOT TRUE
 THEN RAISE EXCEPTION 'Lesson % v% needs a separate passing evidence review before promotion', NEW.lesson_id, NEW.lesson_version
  USING ERRCODE = 'check_violation', CONSTRAINT = 'promotion_needs_evidence_review'; END IF;

 -- Only the version in use on that day can be taken back: not a suspended, withdrawn, already reversed or superseded one.
 -- before_seq limits every lookup to events older than this one, although the trigger runs at the end of the transaction.
 IF NEW.kind = 'reversal' AND NOT EXISTS (SELECT FROM learning.lessons_as_of(NEW.effective_on, NEW.simulated_outcome, NEW.event_seq) a
   WHERE (a.lesson_id, a.version) = (NEW.lesson_id, NEW.lesson_version))
 THEN RAISE EXCEPTION 'Lesson % v% is not in use on %, nothing to reverse', NEW.lesson_id, NEW.lesson_version, NEW.effective_on
  USING ERRCODE = 'check_violation', CONSTRAINT = 'reversal_needs_version_in_use'; END IF;

 -- The restored version must be an ancestor, must have been in use on an earlier day, and must still be retained.
 IF NEW.restored_version IS NOT NULL THEN
  IF NOT EXISTS (
   WITH RECURSIVE chain AS (
    SELECT l.prior_version FROM learning.lessons l WHERE (l.lesson_id, l.version) = (NEW.lesson_id, NEW.lesson_version)
    UNION ALL SELECT p.prior_version FROM chain c JOIN learning.lessons p ON p.lesson_id = NEW.lesson_id AND p.version = c.prior_version)
   SELECT FROM chain WHERE chain.prior_version = NEW.restored_version)
  THEN RAISE EXCEPTION 'Lesson % v% is not an earlier version of v%', NEW.lesson_id, NEW.restored_version, NEW.lesson_version
   USING ERRCODE = 'check_violation', CONSTRAINT = 'restore_needs_earlier_version'; END IF;
  -- The version in use changes only on effective dates, so looking at those days is enough.
  IF NOT EXISTS (SELECT FROM (SELECT DISTINCT e.effective_on FROM learning.events e WHERE e.lesson_id = NEW.lesson_id
     AND e.simulated_outcome = NEW.simulated_outcome AND e.event_seq < NEW.event_seq AND e.effective_on < NEW.effective_on) days
    CROSS JOIN LATERAL learning.lessons_as_of(days.effective_on, NEW.simulated_outcome, NEW.event_seq) a
    WHERE (a.lesson_id, a.version) = (NEW.lesson_id, NEW.restored_version))
  THEN RAISE EXCEPTION 'Lesson % v% was never in use before %', NEW.lesson_id, NEW.restored_version, NEW.effective_on
   USING ERRCODE = 'check_violation', CONSTRAINT = 'restore_needs_period_in_use'; END IF;
  IF (SELECT d.decision IS NOT DISTINCT FROM 'retain' FROM learning.events d WHERE d.kind IN ('decision','reversal') AND d.event_seq < NEW.event_seq
     AND d.simulated_outcome = NEW.simulated_outcome AND d.effective_on <= NEW.effective_on
     AND (d.lesson_id, d.lesson_version) = (NEW.lesson_id, NEW.restored_version) ORDER BY d.event_seq DESC LIMIT 1) IS NOT TRUE
  THEN RAISE EXCEPTION 'Lesson % v% is suspended, withdrawn or reversed and cannot be restored', NEW.lesson_id, NEW.restored_version
   USING ERRCODE = 'check_violation', CONSTRAINT = 'restore_needs_retained_version'; END IF;
 END IF;

 IF NEW.kind = 'periodic_review' THEN
  -- The newest due date of this exact version, not one that was never set or has been replaced.
  IF (SELECT p.review_due_on FROM learning.events p WHERE (p.lesson_id, p.lesson_version) = (NEW.lesson_id, NEW.lesson_version)
     AND p.review_due_on IS NOT NULL AND p.simulated_outcome = NEW.simulated_outcome AND p.event_seq < NEW.event_seq
     ORDER BY p.event_seq DESC LIMIT 1) IS DISTINCT FROM NEW.original_due_on
  THEN RAISE EXCEPTION 'No open review of lesson % v% is due on %', NEW.lesson_id, NEW.lesson_version, NEW.original_due_on
   USING ERRCODE = 'check_violation', CONSTRAINT = 'periodic_review_known_due'; END IF;
  -- And the version must be retained on the day of the review.
  IF (SELECT d.decision IS NOT DISTINCT FROM 'retain' FROM learning.events d WHERE d.kind IN ('decision','reversal') AND d.event_seq < NEW.event_seq
     AND d.simulated_outcome = NEW.simulated_outcome AND d.effective_on <= (NEW.occurred_at AT TIME ZONE 'UTC')::date
     AND (d.lesson_id, d.lesson_version) = (NEW.lesson_id, NEW.lesson_version) ORDER BY d.event_seq DESC LIMIT 1) IS NOT TRUE
  THEN RAISE EXCEPTION 'Lesson % v% is not retained on the review day, stale completion', NEW.lesson_id, NEW.lesson_version
   USING ERRCODE = 'check_violation', CONSTRAINT = 'periodic_review_stale'; END IF;
 END IF;

 IF NOT (NEW.kind = 'result' AND NEW.missing_observation)
 AND NOT EXISTS (SELECT FROM learning.refs f WHERE f.event_id = NEW.event_id AND f.path IS NOT NULL)
 THEN RAISE EXCEPTION 'Event % has no evidence file', NEW.event_id
  USING ERRCODE = 'check_violation', CONSTRAINT = 'event_needs_evidence'; END IF;
 RETURN NULL;
END $$;

CREATE FUNCTION learning.lessons_as_of(as_of date, simulated boolean, before_seq bigint DEFAULT NULL::bigint) RETURNS TABLE(lesson_id learning.slug, version integer, effective_on date, review_due_on date, review_overdue boolean)
    LANGUAGE sql STABLE
    SET search_path TO ''
    AS $$
WITH RECURSIVE ev AS (
 SELECT e.* FROM learning.events e WHERE e.lesson_id IS NOT NULL AND e.simulated_outcome = simulated
 AND (before_seq IS NULL OR e.event_seq < before_seq)
 AND coalesce(e.effective_on, (e.occurred_at AT TIME ZONE 'UTC')::date) <= as_of
), state AS (
 SELECT DISTINCT ON (e.lesson_id, e.lesson_version) e.lesson_id, e.lesson_version, e.kind, e.decision, e.restored_version, e.effective_on
 FROM ev e WHERE e.kind IN ('decision','reversal') ORDER BY e.lesson_id, e.lesson_version, e.event_seq DESC
), newest AS (
 SELECT DISTINCT ON (s.lesson_id) s.lesson_id, s.lesson_version, s.kind, s.restored_version FROM state s
 WHERE EXISTS (SELECT FROM ev e WHERE (e.lesson_id, e.lesson_version) = (s.lesson_id, s.lesson_version) AND e.decision = 'retain')
 ORDER BY s.lesson_id, s.lesson_version DESC
), followed AS (
 -- From a reversed version to the one it restored, which may have been reversed itself. Versions only go down, so this ends.
 SELECT n.lesson_id, n.lesson_version, n.kind, n.restored_version FROM newest n
 UNION ALL SELECT s.lesson_id, s.lesson_version, s.kind, s.restored_version FROM followed f
  JOIN state s ON s.lesson_id = f.lesson_id AND s.lesson_version = f.restored_version WHERE f.kind = 'reversal'
)
SELECT s.lesson_id, s.lesson_version, s.effective_on, d.review_due_on, d.review_due_on < as_of
FROM followed f JOIN state s ON (s.lesson_id, s.lesson_version) = (f.lesson_id, f.lesson_version) AND s.decision = 'retain'
CROSS JOIN LATERAL (SELECT e.review_due_on FROM ev e WHERE (e.lesson_id, e.lesson_version) = (s.lesson_id, s.lesson_version)
 AND e.review_due_on IS NOT NULL ORDER BY e.event_seq DESC LIMIT 1) d
$$;

SET default_tablespace = '';

SET default_table_access_method = heap;

CREATE TABLE learning.attempts (
    attempt_id learning.slug NOT NULL,
    case_id learning.slug NOT NULL,
    attempt_no integer NOT NULL,
    purpose text NOT NULL,
    replaces_attempt_id learning.slug,
    performer learning.actor NOT NULL,
    provider learning.filled,
    model learning.filled,
    configuration learning.filled,
    session_id learning.filled,
    instruction_version learning.filled,
    instruction_sha256 learning.sha256,
    input_sha256 learning.sha256,
    started_at timestamp with time zone,
    scope learning.filled NOT NULL,
    predicted_outcome learning.filled,
    reconstructed_expectation boolean NOT NULL,
    decision_criterion learning.filled NOT NULL,
    criterion_frozen_at timestamp with time zone,
    gaps learning.filled,
    recorded_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    recorded_by text DEFAULT SESSION_USER NOT NULL,
    CONSTRAINT attempts_attempt_no_check CHECK ((attempt_no > 0)),
    CONSTRAINT attempts_frozen_first CHECK ((reconstructed_expectation OR (criterion_frozen_at <= started_at))),
    CONSTRAINT attempts_gaps_named CHECK (((gaps IS NOT NULL) OR (num_nulls(provider, model, instruction_sha256, input_sha256, started_at, predicted_outcome, criterion_frozen_at) = 0))),
    CONSTRAINT attempts_not_self CHECK (((replaces_attempt_id)::text <> (attempt_id)::text)),
    CONSTRAINT attempts_purpose_check CHECK ((purpose = ANY (ARRAY['original'::text, 'replacement'::text, 'practice'::text, 'regression'::text, 'replay'::text, 'comparison'::text, 'team_exercise'::text, 'drill'::text]))),
    CONSTRAINT attempts_reconstructed CHECK (((NOT reconstructed_expectation) OR (predicted_outcome IS NOT NULL)))
);

CREATE TABLE learning.lessons (
    lesson_id learning.slug NOT NULL,
    version integer NOT NULL,
    prior_version integer,
    scope_level text NOT NULL,
    applies_to learning.filled NOT NULL,
    author learning.actor NOT NULL,
    owner learning.actor NOT NULL,
    lesson learning.filled NOT NULL,
    suspected_cause learning.filled NOT NULL,
    alternatives text[] NOT NULL,
    affected_uses text[] NOT NULL,
    unaffected_uses text[] NOT NULL,
    reversal_plan learning.filled NOT NULL,
    gaps learning.filled,
    recorded_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    recorded_by text DEFAULT SESSION_USER NOT NULL,
    CONSTRAINT lessons_lists CHECK (((cardinality(alternatives) > 0) AND (array_position(alternatives, NULL::text) IS NULL) AND (array_position(alternatives, ''::text) IS NULL) AND (cardinality(affected_uses) > 0) AND (array_position(affected_uses, NULL::text) IS NULL) AND (array_position(affected_uses, ''::text) IS NULL) AND (cardinality(unaffected_uses) > 0) AND (array_position(unaffected_uses, NULL::text) IS NULL) AND (array_position(unaffected_uses, ''::text) IS NULL))),
    CONSTRAINT lessons_prior CHECK ((((version = 1) = (prior_version IS NULL)) AND ((prior_version IS NULL) OR (prior_version < version)))),
    CONSTRAINT lessons_scope_level_check CHECK ((scope_level = ANY (ARRAY['role'::text, 'team'::text, 'company'::text]))),
    CONSTRAINT lessons_start_at_role CHECK (((version > 1) OR (scope_level = 'role'::text))),
    CONSTRAINT lessons_version_check CHECK ((version > 0))
);

CREATE VIEW learning.current_lessons AS
 SELECT l.lesson_id,
    l.version,
    l.prior_version,
    l.scope_level,
    l.applies_to,
    l.author,
    l.owner,
    l.lesson,
    l.suspected_cause,
    l.alternatives,
    l.affected_uses,
    l.unaffected_uses,
    l.reversal_plan,
    l.gaps,
    l.recorded_at,
    l.recorded_by,
    a.effective_on,
    a.review_due_on,
    a.review_overdue
   FROM (learning.lessons_as_of(((now() AT TIME ZONE 'UTC'::text))::date, false) a(lesson_id, version, effective_on, review_due_on, review_overdue)
     JOIN learning.lessons l ON ((((l.lesson_id)::text = (a.lesson_id)::text) AND (l.version = a.version))));

CREATE TABLE learning.events (
    event_id learning.slug NOT NULL,
    event_seq bigint NOT NULL,
    attempt_id learning.slug,
    lesson_id learning.slug,
    lesson_version integer,
    subject_author learning.actor,
    kind text NOT NULL,
    actor learning.actor NOT NULL,
    occurred_at timestamp with time zone,
    actual_result learning.filled,
    outcome text,
    score smallint,
    disposition learning.filled,
    decision text,
    effective_on date,
    review_due_on date,
    original_due_on date,
    restored_version integer,
    corrects_event_id learning.slug,
    missing_observation boolean NOT NULL,
    simulated_outcome boolean NOT NULL,
    note learning.filled,
    gaps learning.filled,
    recorded_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    recorded_by text DEFAULT SESSION_USER NOT NULL,
    CONSTRAINT events_correction CHECK (((kind = 'correction'::text) = (corrects_event_id IS NOT NULL))),
    CONSTRAINT events_decider CHECK (((kind <> ALL (ARRAY['decision'::text, 'reversal'::text])) OR ((actor)::text = 'vera'::text))),
    CONSTRAINT events_decision CHECK (((kind = 'decision'::text) = (decision IS NOT NULL))),
    CONSTRAINT events_decision_check CHECK ((decision = ANY (ARRAY['retain'::text, 'narrow'::text, 'revise'::text, 'withdraw'::text]))),
    CONSTRAINT events_disposition CHECK (((kind <> ALL (ARRAY['review'::text, 'periodic_review'::text, 'incident'::text])) OR (disposition IS NOT NULL))),
    CONSTRAINT events_effective CHECK (((kind = ANY (ARRAY['decision'::text, 'reversal'::text])) = (effective_on IS NOT NULL))),
    CONSTRAINT events_gaps_named CHECK (((gaps IS NOT NULL) OR ((occurred_at IS NOT NULL) AND (NOT missing_observation)))),
    CONSTRAINT events_independent CHECK (((kind <> ALL (ARRAY['review'::text, 'evidence_review'::text, 'decision'::text, 'periodic_review'::text, 'reversal'::text])) OR ((actor)::text <> (subject_author)::text))),
    CONSTRAINT events_kind_check CHECK ((kind = ANY (ARRAY['result'::text, 'review'::text, 'correction'::text, 'evidence_review'::text, 'decision'::text, 'periodic_review'::text, 'reversal'::text, 'incident'::text]))),
    CONSTRAINT events_kind_subject CHECK (
CASE
    WHEN (kind = ANY (ARRAY['result'::text, 'review'::text])) THEN (attempt_id IS NOT NULL)
    WHEN (kind = ANY (ARRAY['correction'::text, 'incident'::text])) THEN true
    ELSE (lesson_id IS NOT NULL)
END),
    CONSTRAINT events_one_subject CHECK ((((lesson_id IS NULL) = (lesson_version IS NULL)) AND
CASE kind
    WHEN 'incident'::text THEN (num_nonnulls(attempt_id, lesson_id) = 0)
    WHEN 'correction'::text THEN (num_nonnulls(attempt_id, lesson_id) <= 1)
    ELSE (num_nonnulls(attempt_id, lesson_id) = 1)
END)),
    CONSTRAINT events_original_due CHECK ((((kind = 'periodic_review'::text) = (original_due_on IS NOT NULL)) AND ((kind <> 'periodic_review'::text) OR (occurred_at IS NOT NULL)))),
    CONSTRAINT events_outcome CHECK ((((kind = ANY (ARRAY['review'::text, 'evidence_review'::text, 'periodic_review'::text, 'incident'::text])) = (outcome IS NOT NULL)) AND ((kind <> 'incident'::text) OR (outcome = ANY (ARRAY['near_miss'::text, 'infrastructure_fault'::text]))) AND ((kind <> ALL (ARRAY['evidence_review'::text, 'periodic_review'::text])) OR (outcome = ANY (ARRAY['pass'::text, 'fail'::text]))))),
    CONSTRAINT events_outcome_check CHECK ((outcome = ANY (ARRAY['pass'::text, 'fail'::text, 'near_miss'::text, 'infrastructure_fault'::text, 'void'::text, 'unverified'::text]))),
    CONSTRAINT events_reason CHECK (((kind = ANY (ARRAY['result'::text, 'review'::text, 'evidence_review'::text])) OR (note IS NOT NULL))),
    CONSTRAINT events_restored CHECK (((restored_version IS NULL) OR ((kind = 'reversal'::text) AND (restored_version <> lesson_version)))),
    CONSTRAINT events_result CHECK (((kind <> 'result'::text) OR (actual_result IS NOT NULL) OR missing_observation)),
    CONSTRAINT events_review_due CHECK ((((((kind = 'periodic_review'::text) AND (outcome = 'pass'::text)) OR (NOT (decision IS DISTINCT FROM 'retain'::text))) = (review_due_on IS NOT NULL)) AND ((review_due_on IS NULL) OR (effective_on IS NULL) OR (review_due_on > effective_on)))),
    CONSTRAINT events_review_not_early CHECK (((original_due_on IS NULL) OR ((((occurred_at AT TIME ZONE 'UTC'::text))::date >= original_due_on) AND COALESCE((review_due_on > ((occurred_at AT TIME ZONE 'UTC'::text))::date), true)))),
    CONSTRAINT events_score CHECK (((score IS NULL) OR ((kind = 'review'::text) AND (outcome = ANY (ARRAY['pass'::text, 'fail'::text, 'near_miss'::text]))))),
    CONSTRAINT events_score_check CHECK (((score >= 0) AND (score <= 10))),
    CONSTRAINT events_subject_author CHECK (((subject_author IS NULL) = (num_nonnulls(attempt_id, lesson_id) = 0)))
);

ALTER TABLE learning.events ALTER COLUMN event_seq ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME learning.events_event_seq_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);

CREATE TABLE learning.refs (
    ref_id bigint NOT NULL,
    attempt_id learning.slug,
    event_id learning.slug,
    lesson_id learning.slug,
    lesson_version integer,
    purpose text NOT NULL,
    path learning.relpath,
    locator learning.filled,
    sha256 learning.sha256,
    rule_id text,
    rule_version integer,
    target_attempt_id learning.slug,
    target_lesson_id learning.slug,
    target_lesson_version integer,
    recorded_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    recorded_by text DEFAULT SESSION_USER NOT NULL,
    CONSTRAINT refs_one_subject CHECK (((num_nonnulls(attempt_id, event_id, lesson_id) = 1) AND ((lesson_id IS NULL) = (lesson_version IS NULL)))),
    CONSTRAINT refs_one_target CHECK (((num_nonnulls(path, rule_id, target_attempt_id, target_lesson_id) = 1) AND ((target_lesson_id IS NULL) = (target_lesson_version IS NULL)) AND (((path IS NULL) AND (rule_id IS NULL)) = (sha256 IS NULL)) AND ((rule_id IS NULL) = (rule_version IS NULL)) AND ((locator IS NULL) OR (path IS NOT NULL)))),
    CONSTRAINT refs_purpose CHECK (
CASE
    WHEN (purpose = ANY (ARRAY['evidence'::text, 'instructions'::text, 'input'::text, 'scoring_key'::text])) THEN (path IS NOT NULL)
    WHEN (purpose = ANY (ARRAY['rule_used'::text, 'rule_affected'::text])) THEN (rule_id IS NOT NULL)
    WHEN (purpose = ANY (ARRAY['origin'::text, 'retest'::text])) THEN (target_attempt_id IS NOT NULL)
    WHEN (purpose = 'depends_on'::text) THEN ((target_lesson_id IS NOT NULL) AND (lesson_id IS NOT NULL))
    ELSE false
END)
);

ALTER TABLE learning.refs ALTER COLUMN ref_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME learning.refs_ref_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);

CREATE TABLE learning.stages (
    attempt_id learning.slug NOT NULL,
    stage learning.filled NOT NULL,
    instruction_sha256 learning.sha256 NOT NULL,
    input_sha256 learning.sha256 NOT NULL,
    answer_path learning.relpath,
    answer_sha256 learning.sha256,
    trace_path learning.relpath,
    trace_sha256 learning.sha256,
    session_path learning.relpath,
    session_sha256 learning.sha256,
    gaps learning.filled,
    recorded_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    recorded_by text DEFAULT SESSION_USER NOT NULL,
    CONSTRAINT stages_digests CHECK ((((answer_path IS NULL) = (answer_sha256 IS NULL)) AND ((trace_path IS NULL) = (trace_sha256 IS NULL)) AND ((session_path IS NULL) = (session_sha256 IS NULL)))),
    CONSTRAINT stages_gaps_named CHECK (((gaps IS NOT NULL) OR (num_nulls(answer_path, trace_path, session_path) = 0)))
);

CREATE TABLE public.points (
    point_id text NOT NULL,
    source_id text NOT NULL,
    locator jsonb NOT NULL,
    claim text NOT NULL,
    "limit" text NOT NULL,
    evidence_type text NOT NULL,
    evidence_family text,
    topics text[] NOT NULL,
    phase2_class text NOT NULL,
    status text NOT NULL,
    CONSTRAINT points_claim_check CHECK ((btrim(claim) <> ''::text)),
    CONSTRAINT points_origin_check CHECK (((((phase2_class = 'Matches the cited source'::text) AND (NOT (locator ? 'phase3_record'::text))) OR ((phase2_class = 'Phase 3 page check'::text) AND (NOT (locator ? 'phase2_record'::text)) AND (jsonb_typeof((locator -> 'url'::text)) = 'string'::text) AND ((locator ->> 'url'::text) ~ '^https://[^[:space:]]+$'::text) AND (jsonb_typeof((locator -> 'phase3_record'::text)) = 'string'::text) AND ((locator ->> 'phase3_record'::text) ~ '^[^[:space:]#]+[.]md#[A-Za-z0-9_-]+$'::text) AND (jsonb_typeof((locator -> 'heading'::text)) = 'string'::text) AND ((locator ->> 'heading'::text) ~ '[^[:space:]]'::text) AND ((locator ->> 'checked_on'::text) ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'::text) AND pg_input_is_valid((locator ->> 'checked_on'::text), 'date'::text))) IS TRUE)),
    CONSTRAINT points_status_check CHECK ((status = 'draft'::text))
);

CREATE TABLE public.reviews (
    review_id bigint NOT NULL,
    rule_id text NOT NULL,
    version integer NOT NULL,
    verdict text NOT NULL,
    reviewer text DEFAULT SESSION_USER NOT NULL,
    reason text NOT NULL,
    reviewed_at timestamp with time zone DEFAULT clock_timestamp() NOT NULL,
    CONSTRAINT reviews_reason_check CHECK ((btrim(reason) <> ''::text)),
    CONSTRAINT reviews_verdict_check CHECK ((verdict = ANY (ARRAY['approved'::text, 'disputed'::text, 'rejected'::text, 'withdrawn'::text])))
);

CREATE TABLE public.rules (
    rule_id text NOT NULL,
    version integer NOT NULL,
    point_ids text[] NOT NULL,
    tier text NOT NULL,
    status text NOT NULL,
    scope jsonb NOT NULL,
    what text NOT NULL,
    conditions text[] NOT NULL,
    when_not text[] NOT NULL,
    exceptions text[] NOT NULL,
    steps text[] NOT NULL,
    metric text NOT NULL,
    fallback text NOT NULL,
    valid_from date,
    valid_to date,
    supersedes integer,
    CONSTRAINT rules_check CHECK ((valid_to > valid_from)),
    CONSTRAINT rules_check1 CHECK ((supersedes < version)),
    CONSTRAINT rules_point_ids_check CHECK ((cardinality(point_ids) > 0)),
    CONSTRAINT rules_status_check CHECK ((status = 'draft'::text)),
    CONSTRAINT rules_tier_check CHECK ((tier = ANY (ARRAY['official_rule'::text, 'evidence_supported'::text, 'experiment_required'::text, 'outdated'::text, 'reject'::text]))),
    CONSTRAINT rules_version_check CHECK ((version > 0))
);

CREATE TABLE public.sources (
    id text NOT NULL,
    url text NOT NULL,
    title text,
    caption_video_id text,
    prior_dispositions text,
    status text NOT NULL,
    claim_records integer NOT NULL,
    weakest_result text,
    note text,
    audio text,
    records text
);

CREATE VIEW public.current_rule_evidence WITH (security_barrier='true') AS
 WITH current_versions AS (
         SELECT DISTINCT ON (r_1.rule_id) r_1.rule_id,
            r_1.version,
            r_1.point_ids,
            r_1.tier,
            r_1.status,
            r_1.scope,
            r_1.what,
            r_1.conditions,
            r_1.when_not,
            r_1.exceptions,
            r_1.steps,
            r_1.metric,
            r_1.fallback,
            r_1.valid_from,
            r_1.valid_to,
            r_1.supersedes,
            v.verdict
           FROM (public.rules r_1
             CROSS JOIN LATERAL ( SELECT reviews.verdict
                   FROM public.reviews
                  WHERE ((reviews.rule_id = r_1.rule_id) AND (reviews.version = r_1.version))
                  ORDER BY reviews.review_id DESC
                 LIMIT 1) v)
          WHERE ((r_1.valid_from <= CURRENT_DATE) AND (EXISTS ( SELECT
                   FROM public.reviews a
                  WHERE (((a.rule_id = r_1.rule_id) AND (a.version = r_1.version)) AND (a.verdict = 'approved'::text)))))
          ORDER BY r_1.rule_id, r_1.version DESC
        )
 SELECT r.rule_id,
    r.version,
    r.tier,
    r.scope,
    r.what,
    r.conditions,
    r.when_not,
    r.exceptions,
    r.steps,
    r.metric,
    r.fallback,
    r.valid_from,
    r.valid_to,
    r.supersedes,
    r.point_ids,
    e.evidence
   FROM (current_versions r
     CROSS JOIN LATERAL ( SELECT jsonb_agg(jsonb_build_object('point_id', p.point_id, 'source_id', p.source_id, 'source_title', s.title, 'locator', p.locator, 'claim', p.claim, 'limit', p."limit", 'family', p.evidence_family) ORDER BY p.point_id) AS evidence,
            count(*) AS n
           FROM (public.points p
             JOIN public.sources s ON ((s.id = p.source_id)))
          WHERE ((p.point_id = ANY (r.point_ids)) AND (btrim((p.locator ->> 'url'::text)) <> ''::text) AND (((p.phase2_class = 'Matches the cited source'::text) AND (btrim((p.locator ->> 'phase2_record'::text)) <> ''::text) AND (s.status <> 'Phase 3 direct check'::text)) OR ((p.phase2_class = 'Phase 3 page check'::text) AND (btrim((p.locator ->> 'phase3_record'::text)) <> ''::text) AND ((p.locator ->> 'url'::text) = regexp_replace(s.url, '[?]hl=en$'::text, ''::text)))) AND (btrim(p.source_id) <> ''::text))) e)
  WHERE ((r.verdict = 'approved'::text) AND ((r.valid_to IS NULL) OR (CURRENT_DATE < r.valid_to)) AND (e.n = cardinality(r.point_ids)) AND (r.scope = ANY (ARRAY['{"market": null, "language": null, "platform": "search", "store_id": null}'::jsonb, '{"market": null, "language": null, "platform": "web", "store_id": null}'::jsonb, '{"market": null, "language": null, "platform": "analytics", "store_id": null}'::jsonb])));

CREATE VIEW public.approved_rules WITH (security_barrier='true') AS
 SELECT rule_id,
    version,
    tier,
    scope,
    what,
    conditions,
    when_not,
    exceptions,
    steps,
    metric,
    fallback,
    valid_from,
    valid_to,
    supersedes,
    point_ids,
    evidence
   FROM public.current_rule_evidence
  WHERE (tier = ANY (ARRAY['official_rule'::text, 'evidence_supported'::text]));

CREATE VIEW public.experiment_rules WITH (security_barrier='true') AS
 SELECT rule_id,
    version,
    tier,
    scope,
    what,
    conditions,
    when_not,
    exceptions,
    steps,
    metric,
    fallback,
    valid_from,
    valid_to,
    supersedes,
    point_ids,
    evidence
   FROM public.current_rule_evidence
  WHERE (tier = 'experiment_required'::text);

ALTER TABLE public.reviews ALTER COLUMN review_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.reviews_review_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);

ALTER TABLE ONLY learning.attempts
    ADD CONSTRAINT attempts_attempt_id_performer_key UNIQUE (attempt_id, performer);

ALTER TABLE ONLY learning.attempts
    ADD CONSTRAINT attempts_case_id_attempt_no_key UNIQUE (case_id, attempt_no);

ALTER TABLE ONLY learning.attempts
    ADD CONSTRAINT attempts_pkey PRIMARY KEY (attempt_id);

ALTER TABLE ONLY learning.events
    ADD CONSTRAINT events_event_seq_key UNIQUE (event_seq);

ALTER TABLE ONLY learning.events
    ADD CONSTRAINT events_pkey PRIMARY KEY (event_id);

ALTER TABLE ONLY learning.lessons
    ADD CONSTRAINT lessons_lesson_id_version_author_key UNIQUE (lesson_id, version, author);

ALTER TABLE ONLY learning.lessons
    ADD CONSTRAINT lessons_pkey PRIMARY KEY (lesson_id, version);

ALTER TABLE ONLY learning.refs
    ADD CONSTRAINT refs_natural_key UNIQUE NULLS NOT DISTINCT (attempt_id, event_id, lesson_id, lesson_version, purpose, path, locator, rule_id, rule_version, target_attempt_id, target_lesson_id, target_lesson_version);

ALTER TABLE ONLY learning.refs
    ADD CONSTRAINT refs_pkey PRIMARY KEY (ref_id);

ALTER TABLE ONLY learning.stages
    ADD CONSTRAINT stages_pkey PRIMARY KEY (attempt_id, stage);

ALTER TABLE ONLY public.points
    ADD CONSTRAINT points_pkey PRIMARY KEY (point_id);

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (review_id);

ALTER TABLE ONLY public.rules
    ADD CONSTRAINT rules_pkey PRIMARY KEY (rule_id, version);

ALTER TABLE ONLY public.sources
    ADD CONSTRAINT sources_pkey PRIMARY KEY (id);

CREATE UNIQUE INDEX events_one_result ON learning.events USING btree (attempt_id) WHERE (kind = 'result'::text);

CREATE UNIQUE INDEX events_one_reversal ON learning.events USING btree (lesson_id, lesson_version, simulated_outcome) WHERE (kind = 'reversal'::text);

CREATE UNIQUE INDEX events_review_once ON learning.events USING btree (lesson_id, lesson_version, original_due_on, simulated_outcome) WHERE (kind = 'periodic_review'::text);

CREATE TRIGGER append_only BEFORE DELETE OR UPDATE OR TRUNCATE ON learning.attempts FOR EACH STATEMENT EXECUTE FUNCTION learning.append_only();

CREATE TRIGGER append_only BEFORE DELETE OR UPDATE OR TRUNCATE ON learning.events FOR EACH STATEMENT EXECUTE FUNCTION learning.append_only();

CREATE TRIGGER append_only BEFORE DELETE OR UPDATE OR TRUNCATE ON learning.lessons FOR EACH STATEMENT EXECUTE FUNCTION learning.append_only();

CREATE TRIGGER append_only BEFORE DELETE OR UPDATE OR TRUNCATE ON learning.refs FOR EACH STATEMENT EXECUTE FUNCTION learning.append_only();

CREATE TRIGGER append_only BEFORE DELETE OR UPDATE OR TRUNCATE ON learning.stages FOR EACH STATEMENT EXECUTE FUNCTION learning.append_only();

CREATE CONSTRAINT TRIGGER check_event AFTER INSERT ON learning.events DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION learning.check_event();

ALTER TABLE ONLY learning.attempts
    ADD CONSTRAINT attempts_replaces_fkey FOREIGN KEY (replaces_attempt_id) REFERENCES learning.attempts(attempt_id);

ALTER TABLE ONLY learning.events
    ADD CONSTRAINT events_attempt_fkey FOREIGN KEY (attempt_id, subject_author) REFERENCES learning.attempts(attempt_id, performer);

ALTER TABLE ONLY learning.events
    ADD CONSTRAINT events_corrects_fkey FOREIGN KEY (corrects_event_id) REFERENCES learning.events(event_id);

ALTER TABLE ONLY learning.events
    ADD CONSTRAINT events_lesson_fkey FOREIGN KEY (lesson_id, lesson_version, subject_author) REFERENCES learning.lessons(lesson_id, version, author);

ALTER TABLE ONLY learning.events
    ADD CONSTRAINT events_restored_fkey FOREIGN KEY (lesson_id, restored_version) REFERENCES learning.lessons(lesson_id, version);

ALTER TABLE ONLY learning.lessons
    ADD CONSTRAINT lessons_prior_fkey FOREIGN KEY (lesson_id, prior_version) REFERENCES learning.lessons(lesson_id, version);

ALTER TABLE ONLY learning.refs
    ADD CONSTRAINT refs_attempt_fkey FOREIGN KEY (attempt_id) REFERENCES learning.attempts(attempt_id);

ALTER TABLE ONLY learning.refs
    ADD CONSTRAINT refs_event_fkey FOREIGN KEY (event_id) REFERENCES learning.events(event_id);

ALTER TABLE ONLY learning.refs
    ADD CONSTRAINT refs_lesson_fkey FOREIGN KEY (lesson_id, lesson_version) REFERENCES learning.lessons(lesson_id, version);

ALTER TABLE ONLY learning.refs
    ADD CONSTRAINT refs_rule_fkey FOREIGN KEY (rule_id, rule_version) REFERENCES public.rules(rule_id, version);

ALTER TABLE ONLY learning.refs
    ADD CONSTRAINT refs_target_attempt_fkey FOREIGN KEY (target_attempt_id) REFERENCES learning.attempts(attempt_id);

ALTER TABLE ONLY learning.refs
    ADD CONSTRAINT refs_target_lesson_fkey FOREIGN KEY (target_lesson_id, target_lesson_version) REFERENCES learning.lessons(lesson_id, version);

ALTER TABLE ONLY learning.stages
    ADD CONSTRAINT stages_attempt_fkey FOREIGN KEY (attempt_id) REFERENCES learning.attempts(attempt_id);

ALTER TABLE ONLY public.points
    ADD CONSTRAINT points_source_id_fkey FOREIGN KEY (source_id) REFERENCES public.sources(id);

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_rule_id_version_fkey FOREIGN KEY (rule_id, version) REFERENCES public.rules(rule_id, version);

ALTER TABLE ONLY public.rules
    ADD CONSTRAINT rules_rule_id_supersedes_fkey FOREIGN KEY (rule_id, supersedes) REFERENCES public.rules(rule_id, version);

CREATE ROLE seo_rules_reader NOLOGIN;
REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO seo_rules_reader;
GRANT SELECT ON public.approved_rules, public.experiment_rules TO seo_rules_reader;
REVOKE ALL ON SCHEMA learning FROM PUBLIC;
REVOKE EXECUTE ON ALL FUNCTIONS IN SCHEMA learning FROM PUBLIC;
