# From a mistake to a reusable lesson

This is a team practice, not a search engine requirement. It adds no permission to the [agent instructions](../agents/README.md). In training mode, handoffs stay in the chat as **DRAFT — NOT SENT**. A person controls what moves between sessions and what gets recorded. Never paste private cases into a public issue or commit.

## 1. Show how knowledge affected the work

For each contributor, including the lead and reviewer, record the case, role, date, rule ID and version, and the decision it changed. Follow the role’s lookup rules. Distinguish a direct check, guidance supplied by the lead, a successful lookup with no match, a lookup that failed and a lookup the role cannot make. Never count a supplied excerpt as a direct check. An experiment is not approved guidance.

Compare the prediction and success criterion recorded **before** work with the observed result. Label a reconstructed expectation and name missing observations. A missing outcome is not a pass. Classify the likely problem: evidence, retrieval, procedure or execution. Record an alternative explanation and what would distinguish it.

## 2. Submit a draft, not a decision

The author supplies only these fields. This fictional example concerns two guides for the same task:

```json
{
  "lesson": "Compare the task against the existing guide first.",
  "suspected_cause": "Inventory not checked.",
  "alternatives": ["Inventory incomplete"],
  "affected_uses": ["Proposing another guide"],
  "unaffected_uses": ["Different buyer task"],
  "reversal_plan": "Suspend and review if distinct tasks are suppressed.",
  "gaps": "Fixture only"
}
```

The lead checks attribution and removes identifiers, credentials, private URLs, raw prompts and answer keys. The operator checks the redaction again. The database validates structure, not confidentiality or truth. Reject duplicate JSON keys before conversion to `jsonb`. Keep evidence and identifiers in a separate controlled record.

## 3. Operator intake

Use one trusted operator at a time. Never connect an agent to this session. Verify the original attempt, performer, project and supporting evidence first. If the attempt is missing, stop. Do not invent an attempt or use a different actor to make a draft fit. This example uses a project slug as the exact attempt `scope` and `project:role` as `applies_to`. These labels are not access controls.

In a fresh PostgreSQL 16 session, start a transaction and load [candidate.sql](../database/candidate.sql). Use your database client’s bound parameters for this statement, not string substitution:

```sql
SELECT pg_temp.submit_candidate($1, $2, $3, $4, $5, $6::jsonb);
```

The operator supplies (1) a stable, globally unique lesson ID, (2) the original attempt ID, (3) the project slug, (4) the verified author, (5) the accountable owner and (6) the screened JSON. The helper runs with the caller’s permissions. It writes only a role-level version 1 and its `origin` link. It does not record a review, decide retention, change a rule or grant access. A repeated ID fails. Reconcile an uncertain submission before trying again.

Check both rows and roll back rehearsals. Commit only with authorization. After a real commit, verify the exact ID, version, scope, author and origin in a fresh operator session before reporting a save. See the [disposable test](../database/check-learning.sql) for concrete inputs. It tests intake, rejected inputs, self-review refusal and retest links, not the quality of a correction.

## 4. Review and retest the exact version

1. Ask an independent reviewer to check the cause, evidence, limits and reversal trigger. Keep a dated copy of the exact wording reviewed. Any edit needs a new version, review and tests. Never overwrite the old entry.
2. Freeze criteria before each run. Compare the old and proposed instructions on the original case (`replay`, same case ID, new attempt number) and an unseen related case (`regression`, different case ID). For the example, the replay should avoid a duplicate. The fresh case should preserve a genuinely different buyer task. Hide the instruction version from the scorer.
3. Link each run to the exact lesson version with a `retest` reference. Record its `result` and an independent `review` with disposition. Attach the relative evidence path and verified SHA-256 to each event. A link is not a passing result. A replay earns no new qualification credit.
4. Require passing evidence for both cases and a separate passing `evidence_review` before a retention decision. In this schema the decision actor is Vera. Record the authorized decision, rationale, effective date and, for retention, the next review date. Missing, failed, disputed or simulated evidence cannot justify reuse. A decision label does not authenticate the person who entered it.

**These are operator checks.** The schema rejects self-review but does not enforce both retests for role lessons. `current_lessons` alone is not sufficient. A retained lesson is not a new approved rule.

## 5. Check reuse

Before supplying a screened lesson to an authorized role, verify current version, project, role, evidence, decision and review date. Withhold overdue, failed, corrected, withdrawn or reversed guidance until resolved. Test in a fresh session and record the decision before and after the lesson. Track repeat errors and false alarms as counts over eligible tasks, with unknown outcomes separate. Report missing evidence and blockers to the lead. Do not describe a better draft as a ranking or traffic improvement.
