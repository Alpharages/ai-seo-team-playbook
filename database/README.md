# Database

PostgreSQL 16 schema with two parts:

| Schema | Purpose | Agents may read it |
|---|---|---|
| `public` | Sources, evidence points, versioned rules and reviews | Only the views `approved_rules` and `experiment_rules` |
| `learning` | Append-only history of test attempts, results, lessons, reviews and reversals | No |

## Set up

Use a separate, fresh PostgreSQL 16 server and an administrator account. The role `seo_rules_reader` belongs to the whole server, not to one database, so the setup stops if that name already exists.

```sh
createdb seo_rules
cd database
psql -X -d seo_rules -v ON_ERROR_STOP=1 -f schema.sql -f seed.sql -f check.sql
```

The last line must read `database check passed`.

## Connect an agent

Create a login that inherits only the reader role. `\password` asks for the password without showing it:

```sql
CREATE ROLE seo_agent LOGIN;
GRANT seo_rules_reader TO seo_agent;
ALTER ROLE seo_agent SET default_transaction_read_only = on;
\password seo_agent
```

Connect it with a PostgreSQL MCP connector that offers a read-only mode, and name the connector `gsc-rules`, as in [the agent files](../agents/README.md). Never give an agent the administrator account.

Ask for one rule at a time, once in each view. A rule is in one of the two:

```sql
SELECT rule_id, version, tier, scope, what, conditions, when_not, exceptions, steps, metric, fallback, valid_from, valid_to, supersedes, point_ids, evidence
FROM public.approved_rules WHERE rule_id = 'gsc-query-rows-are-incomplete';

SELECT rule_id, version, tier, scope, what, conditions, when_not, exceptions, steps, metric, fallback, valid_from, valid_to, supersedes, point_ids, evidence
FROM public.experiment_rules WHERE rule_id = 'gsc-query-rows-are-incomplete';
```

These columns are the field list that the agent files mention. `experiment_rules` permits a planned test, never a direct change.

## Record a lesson without giving agents write access

Follow the [operator workflow and draft template](../docs/supervised-lessons.md). On a **disposable** `seo_rules` database with the seed loaded and an empty learning record, run this from `database/` in a fresh session:

```sh
psql -X -d seo_rules -v ON_ERROR_STOP=1 -f check-learning.sql
```

Expect `learning intake check passed`. The test rolls back its rows, but sequence numbers can advance. It is not a production migration.

## Good to know

- `status` is `draft` on every stored rule. A rule becomes visible only through an approving entry in `reviews` and a valid date.
- Change a rule by adding a new version with a new review. Do not edit the old one.
- The `learning` schema starts empty. It contains no lesson, and nothing reminds you of due reviews. It refuses updates and deletions and checks the order of events. An administrator can still remove these protections, so keep backups.
- Actor names in `learning` are fixed to the 29 roles and a few operators. Change the domain `learning.actor` if yours differ.
- The review rows in `seed.sql` are a summary for this copy, not the original review history.
- `phase2_record` and `phase3_record` in the evidence points are reference labels for notes that are not published.
- The seed holds the 373 points used by the 49 rules, out of 466 in the original project.
