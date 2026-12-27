> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · SEO automation: one run record with four checks (the connection, the run, the result, the AI output) (v1, draft)

**Status: v1 team checklist, reuse-only, adds no rule of its own. Draft, 26 December 2026, English. It relies on rules that belong to other topics, each looked up by ID when its trigger is met (step 0). The playbook gives steps of analysis, record and report only. The agent makes no paid call, no retry, no publication, no edit, no deletion and no change to a connector, a permission or a schedule. Each of those is the owner's own act, by the owner's separate permission.**

"SEO automation" is the name of this topic. The steps are the **team checklist**, not any publisher's requirements; in a report, call them by that name. Three kinds of statement are kept apart everywhere:
- **publisher statement**: a passage in an evidence file, cited by its locator, limited to its own wording, page and date;
- **team procedure**: this team's method; no publisher prescribes it;
- **unresolved**: not read, not found, not supplied or not decided.

**B, CS and P codes are evidence-file locators, not database points.** B: `gsc/holds-evidence.md`. CS: `content-strategy/page-evidence-1.md`. P: `on-page/page-evidence-1.md`. Cite a code with its publisher, page and date, and never report it as looked up. Numbers written n1181, n1336 and so on are **dated Phase 2 assessments** (checked records of what a source says), not passages read in Phase 3.

**What this team's workflow includes.** Ready connectors and AI-written SQL, within access already granted. A packaged connector that a client program starts on the same computer fits this pattern; running locally does not by itself make it a custom application or a separately operated server. A service that is hosted or maintained separately, a custom application and a script are outside it. **A set-up record grants nothing:** no installation, credential, permission or action follows from it. Never write a password, key or token in an answer; say only where one is kept, if that was supplied.

**Boundaries.** Decision making owns the choice to spend. Search Console owns how its figures are read. Content strategy owns gaps, new pages and AI production in number. On-page owns titles, descriptions and alt text. This checklist asks whether an automated result or step can be relied on at all.

## Evidence and its limits (these travel with every use)

**Search Analytics API only (Google, Search Console API reference; read 23 December 2026).**
- B6: [in our words: the API is bound by Search Console's internal limits and returns top rows, with no guarantee of all rows]
- B7, the `rowLimit` field: "[Optional; Valid range is 1–25,000; Default is 1,000] The maximum number of rows to return." Later pages can be requested with `startRow`.
- B8 (a second page of the same documentation): "the Search Analytics method exposes a maximum of 50K rows of data per day per search type" and "When you group by page and/or query, our system may drop some data".
- **Identify the product and the transport before using these.** They do not describe the Search Console report on screen, its bulk export, Google Analytics, or any vendor's data. For a vendor, use the vendor's supplied documentation; for an unknown source, write "source not identified" and apply none of them.

**AI-generated content (Google, "Google Search's guidance on using generative AI content on your website"; page date 2026-12-01; read 24 December 2026).**
- CS28: [in our words: generative models do not retrieve facts; they predict a likely sequence of words from their training data] and "It is critical to manually factcheck and review all AI-generated content for accuracy and trustworthiness before publishing."
- CS29: [in our words: the review also covers metadata such as title elements, meta descriptions, structured data and alternative texts for images]
- Limits: this is about accuracy. The page does not say who should review. A review is not an exemption from any spam policy and brings no promised search result. AI use alone gives neither a ranking gain nor a violation.

**Meta descriptions (Google, "Snippets"; page date 2026-04-20; read 24 December 2026).** P38: "Google primarily uses the content on the page to automatically determine the appropriate snippet." So a new meta description may not be what searchers see. P36: "There's no limit on how long a meta description can be".

**Dated Phase 2 assessments used as cautions, each about its own source:**
- n1336: a vendor's list of task IDs "lists tasks, not results". Whether an old result can still be fetched was not checked.
- n1333: with one vendor's template, "repeated runs can write duplicate rows."
- n1572: a publishing demo shows "that a workflow can run once, not that the published articles are accurate or safe to publish without review."
- n1181: a publisher's benchmark had 27 scenarios, three question versions of each (81 questions), 27 models and three runs, giving 6,561 responses, of which 6,427 were scored. "Repeat runs share the same scenarios, so they are not independent samples." The 134 unscored responses are unscored; they are not failures by inference. The benchmark sets no reliability figure for a model on a given site.
- **Vendor dependency:** 15 of the topic's 31 usable primary records describe one vendor's own products. Several set-up demonstrations do not independently verify reliability, savings or any SEO outcome.

## Team checklist

One **run record** per result or requested action. The four checks run in the order **D1, D2, D3, D4** (steps 1 to 4). Every field is filled from what was supplied or written "not supplied"; step 3.3 comes before this where it withholds details. Passing one check says nothing about the next. A check that the case does not reach gets one line saying so.

0. **Look up rules by ID.** Each rule named below belongs to another topic. Look up a named rule by its ID in both views before using it, and use the version found there. The lookup uses only `public.approved_rules` and `public.experiment_rules`, selecting rows by `rule_id`; their fields are `rule_id`, `version`, `tier`, `scope`, `what`, `conditions`, `when_not`, `exceptions`, `steps`, `metric`, `fallback`, `valid_from`, `valid_to`, `supersedes`, `point_ids`, `evidence`; no catalogue, `information_schema`, column metadata or other table; no local command. **A rule applies only when a fact the case supplies meets its conditions; name that fact and the condition.** If it is uncertain whether a rule applies, look it up and check the conditions returned. There is no need to fetch every rule named here. **When a step of an applied rule names another rule by its ID, that ID must be looked up too, and its own conditions are then checked: being named does not mean that its conditions are met.** If the step names it only for a stated situation, look it up only when the case supplies that situation. One check of an ID in both views serves every step and rule that names it. **For each ID that is looked up, give each view's result before the rule is used or rejected:** found (with its version), empty result, or failure. An empty result means that the lookup ran and that view does not hold the ID; a failure means that the view's content is unknown. A rule found in one view and absent from the other is normal. **Each rule gets one state, and states are never substituted for one another:** applied (view and version named) · "trigger not met: not looked up" (never for an ID whose lookup a step of an applied rule requires) · "looked up in both views: conditions not met, not applied" (name the condition that failed) · "missing ID" (the lookup ran and neither view has it) · "lookup failure" (the lookup could not run or returned an error). A failed lookup deletes no step and never stands in for rule evidence. Never write "not looked up" for a rule that was checked, and report no lookup or tool activity that was not run. Whatever the case supplies is kept as supplied, except details withheld under step 3.3.

1. **D1 · Connection and authority (team procedure).** Four facts, four lines, each "shown" (by what), "stated only" (by whom) or "not supplied":
   1.1 **Connection:** the product, the connector and the account. "Connected" on a panel shows a connection status, nothing more.
   1.2 **Permission:** the granted scope, for the named account and the named property, and whether it is read or write. A person's statement that access exists is recorded as that person's statement. A product's documented default does not show what this installation was given.
   1.3 **Observed successful read:** a returned result, checked at step 3. A set-up screen, a test reply about something else or a summary is not a read of this data.
   1.4 **Authority for the requested action:** who may approve this exact change, and the approval itself. **Being able to edit is not being allowed to publish.** Without it, prepare a proposal and stop.
   1.5 If the connection or a fresh run is unavailable, an existing report or export can still be reviewed at step 3, for the period it covers.

2. **D2 · Before a run or a re-run (team procedure).**
   2.1 The question the run must answer, and its bounds: property, period, market, filters, number of items, row limit.
   2.2 **Previous execution:** run or task ID, start time, state, where the output is kept. The state is one of: finished; pending (the task's own status says so); failed (an explicit terminal failure reported for the task itself); unknown. **An error in the client program, or an error while fetching the output, is not a terminal failure of the task.** Record it on its own line and leave the task's state as it is otherwise shown. **A timeout shows that no answer arrived in time. It does not establish a failure, and it does not establish whether a charge was made.** A task that shows no charge can still be pending and can be charged later.
   2.3 **Cost lines, as supplied:** price basis, unit, number of units, currency, the sum; the authorised limit and what it covers; what has already been charged; the possible total if a repeat is charged as well. A missing line is "not supplied". Units multiplied by a supplied price are arithmetic only; while the original task's charge is unknown, the total exposure is unknown. No price is taken from memory.
   2.4 **Order of steps before any repeat is proposed:** (a) look for output already stored; (b) check the existing task's status; (c) check whether its output can be retrieved; (d) find out whether it was charged. Ask whether any of these checks costs money. **Another run is considered only after the original task is resolved:** its final state is known, its output has been found or shown not to be retrievable, and its charge, including a possible later one, is settled. A limit that would cover one run does not replace this. Until then, name what is unresolved and propose no repeat. After that, a repeat can be put to the owner. **The agent performs no repeat.** Decision making owns the choice to spend.
   2.5 If two runs exist, record both with their times and IDs, and whether the second was charged ("not supplied" if unknown). Why it ran twice is unknown unless shown.

3. **D3 · What came back (team procedure, with rules on trigger).**
   3.1 **Record separately:** intended property · property returned in the response (worded as step 3.3 says when it belongs to another client); intended period · period returned; fetch time; report date; **output identity** (run ID, file or output ID, row keys); source product and transport (report on screen, API, bulk export, vendor, unknown).
   3.2 **Which state is it?** Returned data is the ordinary state. The other four are exceptional, and no state is exchanged for another:

   | State | What was supplied | What to write |
   |---|---|---|
   | Returned data | A response that holds rows or a value, including a 0 whose property or period is not yet confirmed | "Returned data; scope checks pending." It is usable only as far as steps 3.3 to 3.7 allow |
   | No output supplied | No response, file or rows; perhaps a summary or a status | "No output supplied." No figure is confirmed. It is not a zero |
   | Error | A returned error or refusal | The error as worded. It is not a zero |
   | Empty response | A response that names the request and holds no rows | "Empty response for this request." The reason is unknown until checked |
   | Measured zero | A response for the right property and period with the metric reported as 0 | "0, as measured by this source for this period" |

   3.3 **Property.** If the returned property differs from the intended one, or is not shown, no figure from the output is used for this site. It is not relabelled, scaled or "corrected". **If it belongs to another client, repeat none of that client's details anywhere in the answer**: not the name, the address, the property ID or any figure. In the returned-property field write "different property, details withheld". A neutral request ID or output ID that identifies no client may be given. **This safeguard overrides every other instruction in this checklist**: to keep what was supplied (step 0), to record the returned property (3.1), to quote rows that are present (3.4) and to state a figure for its own period (3.5). It covers the whole answer, including any record, lesson or handoff. Say that the person responsible should be told of the mismatch. Why it happened is unknown unless shown.
   3.4 **Completeness.** Compare the rows returned with the row limit that was requested. **A row count equal to a limit or a default is a reason to check. It proves neither that the output was cut nor that it is whole.** If the limit was not recorded, ask for it. Rows that are present can be quoted, unless step 3.3 withholds them. **A missing row does not establish absence**: write "not among the returned rows". No "all", "only", "exactly" or "none" is concluded. B6 to B8 are used only when the source is the Search Analytics API; by B6, even a count below the limit does not guarantee every row.
   3.5 **Age.** State the fetch time, the period covered and the report date on three lines. An output answers for the period it covers and for no later one. An older output is not wrong because it is old: its figure stands for its own period, unless step 3.3 withholds it. No figure is carried forward.
   3.6 **Counted once.** Two separate outputs with the same request, period, row keys and values show duplicate coverage. Count the values once for the supplied rows. A destination total equal to the sum of both outputs is consistent with double counting. Run logs alone do not show how many physical copies or rows the destination holds, how they were written there, or any change in the underlying traffic. **Keep both run logs and both outputs; delete neither.** Check the total's formula and the destination's write history before any correction is proposed. If keys match and values differ, they are not duplicates: record both.
   3.7 **Meaning.** The metric as the source names it, and its definition, or "definition not supplied". Measured or estimated.
   **On-trigger rule `gsc-query-rows-are-incomplete`**: trigger, as its own condition states: query rows **from the Performance report on screen** are being summed or compared with chart totals. Its own exception excludes the API and the bulk export. For those, use step 3.4.
   **On-trigger rule `gsc-compare-like-periods`**: its one condition is that at least one earlier comparable period exists for the page. Look it up when a page's Search Console level is called low or falling and that page's earlier comparable period is supplied, or when a step of another applied rule names it; in that second case the lookup is required. It excludes periods of unequal length. A whole-site total, or two unequal periods with nothing comparable supplied, does not meet its condition: the baseline is then unknown.

4. **D4 · AI output before reliance (team procedure, with rules on trigger).**
   4.1 **Statement by statement.** For each factual statement in the text: the supplied line that supports it, or "no support supplied". Isolate the unsupported statement and **keep the results for the supported ones**. An unsupported statement is not thereby false: whether it is true is unknown. Propose to remove it, to hold it until a source is supplied, or to replace it with wording the supplied material supports.
   4.2 **Kind of text.** Copy shown on the page and metadata (titles, meta descriptions) are separate lists with separate checks. CS28 covers all AI-generated content; CS29 names metadata.
   4.3 **Diagnosis.** What evidence was supplied for the cause named? With none, it is a hypothesis: list what would test it and propose no fix on it. "Cannot be told from what was supplied" is a complete answer.
   4.4 **Repeats.** Write three numbers: separate cases, prompt versions, runs. **Repeated runs on the same input are one case answered several times.** Agreement shows that the answers agree. It is not confirmation, a probability or a substitute for the evidence. An answer that differs is recorded, not outvoted.
   4.5 **Review.** Who checked the text, against what, and when. "Reviewed" with none of these is "review not shown". A detector score, a benchmark score or the model's own confidence is not a review.
   4.6 **Bulk work on titles or meta descriptions (team practice, On-page checklist step 6).** No bulk rewrite of titles or descriptions is approved or recommended here. **Missing click evidence does not authorise one.** This safeguard stands on its own and does not wait for either rule below.
   **On-trigger rule `title-and-snippet-display-not-guaranteed`**: trigger, as its own condition states: a title or meta description change is being considered. Then, under the rule as looked up: what is displayed today for the main queries, compared with the page's own tags; if results cannot be observed, displayed text is unverified. Copy on the page alone does not meet it.
   **On-trigger rule `title-change-is-an-experiment`**: three conditions, read together (team's reading, confirmed by the reviewer): on matched queries, device and country at comparable position a CTR difference remains; the query mix is stable or its effect has been separated; the displayed title or snippet is a plausible mismatch with the query intent. If any is not shown, the rule is not applied. That a text was written by AI does not meet a condition.
   **On-trigger rule `updates-observation-record-apart-from-attribution`**: trigger, any one is enough: a drop or other change in Google Search results or traffic is described as caused by a Google update, a penalty, a manual action, a spam policy, a link reassessment or a technical fault; **or** a manual actions report, dashboard entry, policy announcement, tool's chart or audit is supplied as its explanation; **or** someone asks whether to request a review, send feedback, report spam, disavow links or start recovery work because of it. Then, under the rule as looked up: observed change, event record, manual action, policy concern, technical evidence, hypotheses and cause, each on its own line. An enquiry count that fell, with no Google Search change described, does not meet it.
   **On-trigger rule `decay-no-action-from-age-or-clicks-alone`**: trigger, either is enough: an update, rewrite, merge, removal, noindex or date change is proposed for pages and the reason is their age or date, fewer clicks or sessions, a tool's decay flag or a low engagement figure; **or** a general freshness claim is the reason. Then, under the rule as looked up: each proposed action answered on its own; a correction shown by direct evidence can be proposed now; any other action is "no change decided by this rule". **The proposed rewrite and the alleged cause of a drop are two questions with two answers.**

5. **Report.** D1, D2, D3 and D4 on separate lines, in that order. First the direct answer to the question asked. Then: what was supplied and what was not; what is usable, and for what; what is not usable, and why; what is unknown. **A connection is not a permission; a permission is not an approval; a task ID is not a result; a row count is not completeness; repeats are not confirmations.** Label team judgement as such. For each of the six on-trigger rules give one state, and for each ID that was looked up give each view's result (step 0). State how many IDs were checked, how many rules were applied and how many were looked up and not applied. Rules whose triggers are plainly not met, and whose lookup no step of an applied rule requires, may share one truthful line. End with one bounded next step and whose approval it needs. A proposal only.

6. **Learning loop (team procedure, only when an error was found).** Five fields: the **error**; the **check that was missed**; the **proposed correction** to the checklist or prompt; the **reviewer**; the **outcome of a fresh retest**. Fields not yet known are "pending". **No agent changes its own instructions, a prompt, a rule or a schedule.** One error is a case, not a rate.

## Trigger summary (the one table of reused rules)

| When the case shows | Step | Rule looked up |
|---|---|---|
| Query rows from the Performance report on screen being summed or compared with chart totals (not the API, not bulk export) | 3 | `gsc-query-rows-are-incomplete` |
| A page's Search Console level called low or falling, with that page's earlier comparable period; or an applied rule's step names this rule (the lookup is then required) | 3 | `gsc-compare-like-periods` |
| A title or meta description change being considered | 4 | `title-and-snippet-display-not-guaranteed` |
| All three: a CTR difference remaining on matched queries; a stable or separated query mix; a displayed title or snippet that plausibly mismatches intent | 4 | `title-change-is-an-experiment` |
| A change in Google Search results or traffic described as caused by an update, penalty, manual action, spam policy, links or a fault; or a report, chart or audit supplied as its explanation; or a question about recovery steps because of it | 4 | `updates-observation-record-apart-from-attribution` |
| A rewrite, update, merge, removal, noindex or date change proposed for age, date, fewer clicks or sessions, a decay flag or low engagement; or a general freshness claim given as the reason | 4 | `decay-no-action-from-age-or-clicks-alone` |
| None of the above | — | none: say so |

## What stays unknown
- What any connection in use is permitted to do, until its actual scope is shown.
- How long any vendor keeps results, what it charges today and whether it charges for a timed-out task.
- Whether an output is complete, when its limit or its source's behaviour was not supplied.
- Whether automation saves time or money here, how often AI output is wrong here, and how much review is enough. No record in this topic measures any of these.

## Later scope
- One narrow candidate, about reading a Search Analytics API output as top rows, is held for the Search Console topic. No rule, point or SQL belongs to this round.
- Five set-up, price and sales records set aside in the shortlist (n1254, n1264, n1268, n1270, n1391) are in no step here.

## Existing rules reused

The six ids are in the **Trigger summary**; each belongs to another topic. **Direct (applies in every case): none.** **Checklist references (no rule, no lookup):** On-page step 6 (`on-page/playbook-on-page.md`); Content strategy step 2, AI-assisted production (`content-strategy/playbook-content-strategy-en.md`); Decision making, cost and the owner's approval (`decision-making/playbook-decision-making-en.md`). Any other rule is looked up under its own topic when a supplied fact meets its conditions.

## Sources

| Code | Publisher and page | Page date as shown | Read | File |
|---|---|---|---|---|
| B6, B7 | Google, Search Analytics: query (`developers.google.com/webmaster-tools/v1/searchanalytics/query`) | 2026-12-09 | 2026-12-23 | `gsc/holds-evidence.md` |
| B8 | Google, getting all your data (`developers.google.com/webmaster-tools/v1/how-tos/all-your-data`) | 2025-08-28 | 2026-12-23 | `gsc/holds-evidence.md` |
| CS28, CS29 | Google, using generative AI content (`developers.google.com/search/docs/fundamentals/using-gen-ai-content`) | 2026-12-01 | 2026-12-24 | `content-strategy/page-evidence-1.md` |
| P36, P38 | Google, Snippets (`developers.google.com/search/docs/appearance/snippet`) | 2026-04-20 | 2026-12-24 | `on-page/page-evidence-1.md` |
| n1181, n1333, n1336, n1572 | Dated Phase 2 assessments (not Phase 3 reads) | as recorded | 2026-12-22 | `seo-automation/shortlist.md`, sections A and B3 |

The writer of this file did not check the database. Rule wording was compared with a snapshot of the live rules supplied by the coordinator. Resolve the applicable version and view at use time; step 0 applies.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/docs/fundamentals/using-gen-ai-content>: CS28–29

Pages behind the rules named above:

- <https://developers.google.com/search/blog/2021/07/search-traffic-drops>
- <https://developers.google.com/search/blog/2021/09/more-info-about-titles>
- <https://developers.google.com/search/blog/2022/12/december-22-link-spam-update>
- <https://developers.google.com/search/blog/2025/12/weekly-monthly-views-search-console>
- <https://developers.google.com/search/blog/2026/08/update-site-reputation-policy>
- <https://developers.google.com/search/docs/appearance/snippet>
- <https://developers.google.com/search/docs/essentials/spam-policies>
- <https://developers.google.com/search/docs/fundamentals/creating-helpful-content>
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>
- <https://developers.google.com/search/docs/ranking/core-updates>
- <https://developers.google.com/search/docs/ranking/ranking-systems-guide>
- <https://developers.google.com/search/docs/ranking/submit-feedback>
- <https://status.search.google.com/incidents/42XCLGtpuCZkzqe4dc6S>
- <https://status.search.google.com/incidents/WLxcJyC6jMWMfryxsKMc>
- <https://support.google.com/webmasters/answer/17010575>
- <https://support.google.com/webmasters/answer/17011259>
- <https://support.google.com/webmasters/answer/9044175>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
- <https://www.searchpilot.com/resources/case-studies/seo-split-test-lessons-removing-numbers-from-article-titles>
- <https://www.searchpilot.com/resources/case-studies/the-best-title-tag-experiment>
