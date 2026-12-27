-- Loads the 49 rules, the evidence points behind them and their sources. Run from the database folder.
BEGIN;
\copy public.sources(id,url,title,status,claim_records) FROM 'seed/sources.csv' WITH (FORMAT csv, HEADER)
\copy public.points FROM 'seed/points.csv' WITH (FORMAT csv, HEADER)
\copy public.rules FROM 'seed/rules.csv' WITH (FORMAT csv, HEADER)
INSERT INTO public.reviews (rule_id, version, verdict, reviewer, reason)
SELECT rule_id, version, 'approved', 'project-review',
 CASE rule_id WHEN 'tech-canonical-is-a-signal'
  THEN 'Publication revision: version 1 of the original project plus a team exception for regional pages. Not part of the original agent tests'
  ELSE 'Approved for supervised use in the original project, December 2026' END
FROM public.rules;
COMMIT;
