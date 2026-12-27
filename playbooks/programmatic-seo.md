> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Programmatic SEO: one family record, a page sample, and careful reading of page counts and case studies (v1, draft)

**Status: v1 team checklist, reuse-only, adds no rule of its own. Draft, 26 December 2026, English. It relies on rules that belong to other topics, each looked up by ID when its trigger is met (step 0). The playbook gives steps of analysis, record and report only. The agent publishes, edits, removes, redirects, noindexes and merges nothing, sets no canonical and starts no trial. Each of those is the owner's own act, by the owner's separate permission.**

"Programmatic SEO" here means a **URL family**: many pages made from one pattern, with a place, a product, a pair or a keyword filled in. The steps are the **team checklist**, not Google's requirements; in a report, call them by that name. Three kinds of statement are kept apart everywhere:
- **publisher statement**: a passage in an evidence file, cited by its locator, limited to its own wording, page and date;
- **team procedure**: this team's method; no publisher prescribes it;
- **unresolved**: not read, not found, not supplied or not decided.

**PG, CS and GE codes are evidence-file locators, not database points.** PG: `programmatic-seo/page-evidence-1.md`. CS: `content-strategy/page-evidence-1.md`. GE: `geo/page-evidence-1-accepted.md`. Cite a code with its publisher, page and date, and never report it as looked up.

**Boundaries.** Content strategy owns gaps, purpose and value. Technical SEO owns canonical, indexing and removal. SEO experiments owns published results used as a reason for a change. SEO automation owns connectors, runs and approvals. This checklist keeps the family record, the page sample and the page counts.

## Evidence and its limits (these travel with every use)

**Doorway abuse (Google, "Spam policies for Google web search", section "Doorway abuse" only; page date 2026-11-23; read 26 December 2026).**
- PG3: "Doorway abuse is when sites or pages are created to rank for specific, similar search queries." Here "similar" describes the **queries**, not the pages.
- PG4, the next sentence: "They lead users to intermediate pages that aren't as useful as the final destination." It gives context for comparing what a reader can do on the page and at the destination. Whether it is part of the definition is **open**. It is not a test that every example must pass.
- PG5 introduces four examples with "Examples of doorway abuse include:". **They are four separate examples.** The section does not say whether the list is complete, or how many must match (PG6). Do not join them into one test.
  - PG7, 1 of 4: [in our words: several websites with slight variations of URL and home page, made to maximize reach for a specific query]. This one is about several websites.
  - PG8, 2 of 4: [in our words: several domain names or pages aimed at specific regions or cities that funnel users to one page]. Its destination words, "that funnel users to one page", are also filed as PG11. PG8 and PG11 are **the same list item**.
  - PG9, 3 of 4: "Generating pages to funnel visitors into the actual usable or relevant portion of a site".
  - PG10, 4 of 4: "Creating substantially similar pages that are closer to search results than a clearly defined, browseable hierarchy". Similarity and the hierarchy comparison stand **together** in it; they are also filed as PG12, **the same list item**.
- Not stated in this section: a numerical threshold, percentage or limit on pages, sites, places or similarity (PG13–PG14); an exemption (PG15); any link to scaled content abuse (PG16). These silences cover this section and this page version only. They are neither a threshold nor a safe harbour.

**Scaled content abuse (same page, its own section; read 24 December 2026). Kept separate from doorway abuse.**
- CS18: [in our words: scaled content abuse means generating many pages primarily to manipulate search rankings and not to help users]
- CS19 and CS20, one sentence: [in our words: it typically focuses on large amounts of unoriginal content with little or no value to users] and "no matter how it's created."
- CS22: that section gives no number, share or cutoff.

**Query variations.**
- CS11 (Google, SEO Starter Guide; page date 2026-12-01; read 24 December 2026): "However, don't worry if you don't anticipate every variation of how someone might seek your content." It has no sentence for or against one page per variation.
- GE14 (Google, AI optimization guide; page date 2026-12-02; read 25 December 2026): "a high quantity of pages doesn't make a website higher quality or more relevant to users." The same item speaks of separate content for every variation made "primarily to manipulate rankings or generative AI responses in Google Search"; keep that condition when citing it.

**What none of this allows:** a finding that a site or a family breaks a policy, a statement that it is safe, a penalty prediction, a similarity percentage or a page limit.

## Team checklist

Two parts. **Part A, the family** (steps 1 to 5): what the pages do, from the pages themselves. **Part B, the figures** (steps 6 to 8): what counts, case studies and early results show. A part or step that the case does not reach gets one short line. Every field is filled from what was supplied or written "not supplied".

0. **Look up rules by ID.** Each rule named below belongs to another topic. Look up a named rule by its ID in both views before using it, and use the version found there. The lookup uses only `public.approved_rules` and `public.experiment_rules`, selecting rows by `rule_id`; their fields are `rule_id`, `version`, `tier`, `scope`, `what`, `conditions`, `when_not`, `exceptions`, `steps`, `metric`, `fallback`, `valid_from`, `valid_to`, `supersedes`, `point_ids`, `evidence`; no catalogue, `information_schema`, column metadata or other table; no local command. **A rule applies only when a fact the case supplies meets its conditions; name that fact and the condition.** If it is uncertain whether a rule applies, look it up and check the conditions returned. There is no need to fetch every rule named here. **When a step of an applied rule names another rule by its ID, that ID must be looked up too, and its own conditions are then checked: being named does not mean that its conditions are met.** If the step names it only for a stated situation, look it up only when the case supplies that situation. One check of an ID in both views serves every step and rule that names it. **For each ID that is looked up, give each view's result before the rule is used or rejected:** found (with its version), empty result, or failure. An empty result means that the lookup ran and that view does not hold the ID; a failure means that the view's content is unknown. A rule found in one view and absent from the other is normal. **Each rule gets one state, and states are never substituted for one another:** applied (view and version named) · "trigger not met: not looked up" (never for an ID whose lookup a step of an applied rule requires) · "looked up in both views: conditions not met, not applied" (name the condition that failed) · "missing ID" (the lookup ran and neither view has it) · "lookup failure" (the lookup could not run or returned an error). A failed lookup deletes no step and never stands in for rule evidence. **A rule's fallback guides the answer only within that rule's scope. It does not add a trigger, and using its words does not make the rule applied.** Never write "not looked up" for a rule that was checked, and report no lookup or tool activity that was not run. Whatever the case supplies is kept as supplied.

### Part A · The family

1. **The family record (team procedure).** Seven lines.
   1.1 **Pattern and state.** The URL pattern, what fills it, and whether the pages are **live or proposed**. A pattern or a mock-up is not a page.
   1.2 **Counts.** Planned, published, submitted, indexed, ranking, receiving visits: six separate counts, each with its source, definition and period. One never stands for another (step 6).
   1.3 **Reader's task on each variant.** Who the reader is and what they want to get done, "stated by the owner" or "team's reading".
   1.4 **What varies besides the name.** Fields that carry different facts (prices, times, stock, supported actions), apart from fields that only repeat the place or keyword.
   1.5 **Evidence for the data.** Source, date, who keeps it, how many variants have a filled record, how errors are found. A filled field without a source is "not evidenced"; it is not thereby false.
   1.6 **Existing pages.** Which of them already answer the task, read from their content. Complete list, part of it, or unknown.
   1.7 **Production.** Four lines: method; purpose as stated; value to the reader; review before publishing.

2. **The page sample (team procedure).**
   2.1 **Kinds of page to read, in full:** a typical variant; one with a rich record; one with a sparse record; one with no record; and two neighbours to set side by side. These are roles, **not a sample size**. One page can fill more than one role: say which page fills which role, and which role is empty.
   2.2 **For each page read:** what the reader can complete there, and what is missing. Boilerplate is not a fault by itself; ask what useful content is left once it is set aside.
   2.3 **Neighbours.** Cover the place or keyword and write down what still differs. This is a **team diagnostic only**: no percentage, no score, no pass mark. Different words alone do not show different value, and equal wording around different facts does not show equal value.
   2.4 **Who chose the pages?** If the best were picked, say so. The weak end is then unknown.
   2.5 **Reach.** A result stands for the pages read. It is not carried over to the family. What somebody reports about unseen pages is recorded as that person's report. "All pages use this template" is written only when the template or its setting was supplied.
   2.6 **Pages without a record.** Say how they are handled or that this is not supplied. Such a page is not made useful by filler text.
   **On-trigger rule `intent-page-task-fit-apart-from-volume`**: trigger, either is enough: page content and a query or clearly stated task are supplied and the question is whether the page serves it; **or** a target is chosen or defended on search volume or Search Console impressions. If neither is met, "fit unknown" is still the correct line for a page whose content is missing; writing it does not mean that the rule was applied. When its own order of steps reaches a query with no stated task, it names `intent-record-query-purposes-as-inference`.
   **On-trigger rule `tech-soft-404-is-judged-from-content`**: trigger, either is enough: Search Console reports Soft 404 for a URL; **or** a page that returned 200 shows an error message, empty content or placeholder content. It needs a supplied observation of that URL; a remark about unseen pages is not one, and neither is a draft or a mock-up. Status code and content are two observations. Whether Google classes the page as a soft 404 is Google's judgement and is unknown unless supplied. It names `tech-removed-page-404-or-equivalent` only for a page or content that no longer exists.

3. **Where the pages lead, set beside the doorway wording (observation, then passage).** For pages aimed at places, or pages that resemble each other.
   3.1 **Route, as observed.** From the page: which link, to which page, and what happens there. Then two lines: **what the reader completes on this page**; **what needs the next page**. PG8/PG11 may be set beside this for pages aimed at regions or cities. **A shared form or a shared destination alone does not establish a funnel.**
   3.2 **Parent and navigation.** Ask for the parent page, the menu and the route by which a visitor browses to the variants. PG10/PG12 may be set beside the neighbour comparison only with the **whole** item, hierarchy included. If parent, menu or route is missing, write "hierarchy comparison: unknown".
   3.3 **Report** the observation, the passage with its own qualifiers, and what is unknown. No verdict on the site or the family, no statement that it is safe. PG4 may be used to explain why page and destination are compared; it is not applied as a condition.
   3.4 Scaled content abuse is a separate line, from CS18 to CS22 and the four production lines. Neither section fills the other's silences.

4. **Near-identical live pages: canonical choice (separate from usefulness).**
   **On-trigger rule `tech-canonical-is-a-signal`**: trigger: two or more **actual** URLs in the same language serve the same or very similar primary content. A pattern, a plan or a mock-up does not meet it. Its step names `gsc-confirm-canonical-before-page-analysis`: look that up too.
   4.1 **Intent and three URL fields, per URL:** what the owner wants the URLs for and which must stay (a wish for separate visibility belongs here); the **preferred** URL, the single canonical target if one is established; the **declared** canonical; the **Google-selected** canonical, from the indexed result in Search Console. One never fills another. A preference already confirmed is enough; if there is none, ask.
   4.2 **Options are explained conditionally**, as the rule words them: a duplicate being retired; duplicates that both stay available. A specific target waits until the preference and the similarity are supported.
   4.3 **Regional hold (team decision).** The original v1 did not resolve regional targeting. Public v2 records a team exception. When separate visibility is required, withhold a canonical target and report the checks. When the owner wants same-language pages for different places to be **found separately, each in its own place**, the rule still runs, checks and Search Console follow-up included, but **no canonical target is recommended**. Say openly that the exception is the team's, not a publisher's, and that the right regional target remains unresolved. Recommend neither pointing the places at one page, nor redirects, nor "each page to itself" as an automatic answer. Until it is decided, the line is "no change now": an interim pause, not an endorsement of the tags that are there. Keeping two URLs reachable is a different wish from wanting each one found in its own place.
   4.4 Similar text does not decide usefulness, and usefulness does not decide the canonical.

5. **New pages in number, and a bounded trial.**
   **On-trigger rule `content-gap-check-task-then-existing-pages`**: trigger, **test each branch on its own; any one is enough**: keywords, flags or counts are presented as gaps, or pages are proposed on that basis; **or** someone asks whether the site already covers a stated task, or whether to write a new page or improve an existing one; **or** new pages are proposed in number, per keyword, per place or per template. A family that already exists can still meet a branch. If none is met, step 1 is used by analogy, as team procedure.
   - Its reading step names `intent-page-task-fit-apart-from-volume`: that lookup always follows. Its audience step names `intent-record-query-purposes-as-inference` for each query; if the owner stated the task, that task is used and no query record is needed. **A parent step can require this lookup without the looked-up rule's own conditions being met; it is then rejected on those conditions.** A tentative purpose read from the actual wording of a query may still be recorded, marked as an inference, under the parent step. Do not invent queries that were not shown, and do not give one purpose to a whole pattern. Its figures step names `content-priority-inputs-kept-apart` for volume and tool scores, and `gsc-impressions-are-not-demand` for impressions: each only when such a figure is supplied.
   - **If an existing page already answers part of the task, one line is required that weighs improving that page first.** A bounded trial can still be considered beside it; the owner chooses.
   - **No number of pages is taken from a number of keywords.** Volume says nothing about whether the page can be filled with facts, or whether a page exists already.
   **On-trigger rule `content-priority-inputs-kept-apart`**: trigger, any one is enough: topics, keywords, briefs or pages are ranked, scheduled or chosen between, a choice of pages for a trial included; **or** a tool's figure is offered as the reason for an order or as a prediction of ranking, traffic or revenue; **or** a question about what a Trends or Keyword Planner figure means.
   5.1 **Three possible answers (team procedure):** **ready for a bounded trial** (tasks, varying facts, data evidence and existing pages are supplied and hold for the pages read); **revise first** (name what); **hold** (name the missing input). Different pages of one family can get different answers. None is a clearance for the family.
   5.2 **Bounded trial, written down before anything goes live:** which variants and why; who reviews each page; what is checked; review date; stop criteria; what undoing means and who can do it. A function or an undo path that was described but not tested is recorded as "not tested". Include only variants whose page was read or will be read first, and whose record is filled. **The owner sets number, dates and criteria**; the agent proposes no figure as a standard.
   5.3 **Stop criteria cover faults as well as results:** wrong or out-of-date facts, empty records, a dead end for the reader, two pages that answer one task.
   5.4 "Reversible" has a limit: how promptly a page can be taken down depends on what this team can actually do on this site; until that is supplied or tested, write "not confirmed". Its leaving Google's results is not immediate, and no date is given.

### Part B · The figures

6. **Counts and stages.** For each count or report: the figure, who made it, the source, its definition, the scope (which pages), the date or period, and **which stage it is offered as proof of**.
   6.1 Published, submitted, indexed, ranking, visited are different things. A sitemap entry shows that a URL was listed. A count of indexed URLs does not say which ones, unless the list is supplied. **Without that list, a count for a whole property gives no number, no minimum and no likelihood for one group of pages inside it.** A count from a ranking tool covers the keywords and market that tool checks. A difference between two counts from different sources or days is arithmetic, not a list of failed pages.
   6.2 **Estimate or measurement.** A tool's estimated visits and Search Console clicks go on separate lines and are not reconciled.
   6.3 **What else changed.** List every change in the period: move, redesign, navigation, links, season. When several overlap, no share is given to one of them. "Reported for these pages" is not "added by these pages". In a mixed total, a group **may** have contributed; that it did is not verified until its own figure is supplied. A corrected statement keeps the exact dates of the figure.
   **On-trigger rule `ir-observed-stage-recorded-apart`**: trigger, any one is enough: a log, a tool report or an analytics figure is **offered as proof** that a search engine or AI product crawled, indexed, ranked, used, cited or sent visits to a page; **or** someone asks why a page was or was not cited or shown in an answer; **or** such a statement is to go into a report. Its steps name `tech-index-eligibility-minimum` for the indexing line, and `gsc-check-generative-ai-report` and `gsc-clicks-and-analytics-sessions-differ` for the visit line: look them up when that line is part of the case, and check each one's own condition.
   **On-trigger rule `gsc-confirm-canonical-before-page-analysis`**: trigger: clicks or impressions are being attributed to pages that have duplicates, parameters, regional variants or a recent URL change. After a move, name the pages whose address changed, also when they sit inside a mixed total; a newly launched page is not assumed to have changed its address. The lookup also follows from step 4. Without an indexed result for the URL, canonical status is unverified and page-level conclusions are held; the reported total stands as reported.

7. **Case studies.** Record, as the source words it: publisher and who did the work; the site; which pages the count covers; start value and period; estimate or measurement, tool and date; what changed at the same time; how the example was chosen. A missing item is "not stated". This is the Content strategy case-study checklist (its step 4).
   7.1 **Not carried over to this site:** the page count, the growth rate, the timeline, the visits. A chosen success gives no success rate and no visits per page. The difference between two page totals is a **net change in page count only**; it does not say how many pages were added or removed.
   **On-trigger rule `exp-published-test-is-a-hypothesis`** (`experiment_rules`): trigger, **both conditions together**: a change other than a title or snippet change is proposed; **and** the reason given is a published test, a case study or "studies show". Name the fact for each. Reading a case study with no proposal does not meet it. It names `exp-test-serving-by-setup` only for a test that serves different versions, and `exp-inconclusive-is-not-no-effect` only when a result arrives.
   7.2 Under that rule: list the design items that are supplied and those that are missing; new pages have no earlier value of their own, so say what a comparison could rest on, or that none is available. If no credible experiment is possible, say so and limit any staged step to describing what happened.

8. **Early results and suggested actions.**
   8.1 **A level is not a change.** Without an earlier comparable period, a figure is stated for its own period only: no rise, no decline, no "low" as a finding. Saying so, and that the baseline is unknown, is team procedure and needs no rule. The latest days of a report may still be filling in: this may be mentioned as a possibility, and is not stated as a fact.
   8.2 **Suggested is not decided.** Record who suggested what, and whether the owner has decided. Each suggested action gets **its own answer**; rejecting one does not support the other. For an action that another topic owns, name the owner of the method and the decision that is still missing; give no instructions for carrying it out before that decision, and make no blanket decision about the pages in its place.
   **On-trigger rule `decay-no-action-from-age-or-clicks-alone`**: trigger, either is enough: an update, rewrite, merge, removal, noindex or date change is proposed and the reason is the pages' age or date, fewer clicks or sessions, a tool's decay flag or a low engagement figure; **or** a general freshness claim is the reason. When such an action is proposed and any click, session or engagement figure is the reason, look the rule up and check the reason against these conditions as they are worded. **If the rule is applied**, its comparison step names `gsc-compare-like-periods` and that lookup follows; if it is not applied, that lookup is optional. For a noindex the rule names Technical SEO as the owner; `tech-noindex-is-not-a-crawl-saving-measure` is needed only where saving crawling is the argument.
   **On-trigger rule `tech-noindex-needs-crawl-access`**: trigger, both together: a public URL should be excluded from Google Search; **and** the owner has decided that it stays public. A suggestion does not meet it.
   **On-trigger rule `updates-observation-record-apart-from-attribution`**: trigger, any one is enough: a change in Google Search results or traffic is described as caused by an update, a penalty, a manual action, a spam policy, links or a fault; **or** a report, announcement, chart or audit is supplied as its explanation; **or** a question about review, feedback, disavow or recovery because of it.

9. **Report.** First the direct answer to the question asked. Then Part A and Part B on separate lines; what was supplied and what was not; what holds for the pages read; what is unknown. **A template is not a verdict; a pattern is not a page; a count is not a result; an estimate is not a measurement; a suggestion is not a decision.** Label team judgement as such. For each on-trigger rule give one state, and for each ID that was looked up give each view's result (step 0). State how many IDs were checked, how many rules were applied and how many were looked up and not applied; every check that was run is in these counts, optional ones included. Rules whose triggers are plainly not met, and whose lookup no step of an applied rule requires, may share one truthful line. End with one bounded next step and whose approval it needs. A proposal only.

## Trigger summary (the one table of reused rules)

| When the case shows | Step | Rule looked up |
|---|---|---|
| New pages in number; or keywords or counts as gaps; or a question about coverage, or new against improve | 5 | `content-gap-check-task-then-existing-pages` |
| Page content with a query or stated task, and a question of fit; or a target defended on volume or impressions; or the gap rule applied (lookup only: check its own conditions) | 2, 5 | `intent-page-task-fit-apart-from-volume` |
| Intent labels supplied or asked for; or an applied rule's step reaches a query with no stated task (lookup only: check its own conditions) | 2, 5 | `intent-record-query-purposes-as-inference` |
| Pages, keywords or briefs ranked, scheduled or chosen between; or a tool figure as reason or prediction | 5 | `content-priority-inputs-kept-apart` |
| Actual same-language URLs with the same or very similar primary content | 4 | `tech-canonical-is-a-signal` |
| The canonical rule applied; or clicks attributed to pages with duplicates, parameters, regional variants or a recent URL change | 4, 6 | `gsc-confirm-canonical-before-page-analysis` |
| A Soft 404 report, or an observed 200 page with an error, empty or placeholder content | 2 | `tech-soft-404-is-judged-from-content` |
| A report offered as proof of a stage, or a stage statement going into a report | 6 | `ir-observed-stage-recorded-apart` |
| A change proposed **and** a published case or test given as the reason | 7 | `exp-published-test-is-a-hypothesis` |
| Rewrite, merge, removal, noindex or date change proposed, and the reason is age or date, fewer clicks or sessions, a decay flag, a low engagement figure or a general freshness claim; if a click, session or engagement figure is the reason, look it up and check | 8 | `decay-no-action-from-age-or-clicks-alone` |
| A URL to be kept out of Search, by an owner who has decided that it stays public | 8 | `tech-noindex-needs-crawl-access` |
| A change in Google Search results or traffic explained by an update, penalty, policy, links or fault | 8 | `updates-observation-record-apart-from-attribution` |
| None of the above | — | none: say so |

**Lookup required only when a step of an applied rule names them and the case supplies the situation (otherwise optional):** `gsc-compare-like-periods`, `tech-index-eligibility-minimum`, `gsc-check-generative-ai-report`, `gsc-clicks-and-analytics-sessions-differ`, `gsc-impressions-are-not-demand`, `tech-removed-page-404-or-equivalent`, `tech-noindex-is-not-a-crawl-saving-measure`, `exp-test-serving-by-setup`, `exp-inconclusive-is-not-no-effect`. Any other rule is looked up under its own topic when a supplied fact meets its conditions.

## What stays unknown
- Whether PG4 belongs to the definition of doorway abuse, whether Google's list of examples is complete, and how many must match.
- How similar is "substantially similar", and how many pages are "many". No number was found in the sections read.
- Which canonical suits same-language pages that are each meant for their own place (step 4.3).
- What a page family adds in visits or sales. No record in this topic measures it: the case figures are outside estimates or chosen successes.
- How many pages a trial needs and how long it should run.

## Sources

| Code | Publisher and page | Page date as shown | Read | File |
|---|---|---|---|---|
| PG3 to PG16 | Google, Spam policies, section "Doorway abuse" (`developers.google.com/search/docs/essentials/spam-policies`) | 2026-11-23 | 2026-12-26 | `programmatic-seo/page-evidence-1.md` |
| CS18 to CS22 | Google, the same page, section "Scaled content abuse" | 2026-11-23 | 2026-12-24 | `content-strategy/page-evidence-1.md` |
| CS11 | Google, SEO Starter Guide (`developers.google.com/search/docs/fundamentals/seo-starter-guide`) | 2026-12-01 | 2026-12-24 | `content-strategy/page-evidence-1.md` |
| GE14 | Google, AI optimization guide (`developers.google.com/search/docs/fundamentals/ai-optimization-guide`) | 2026-12-02 | 2026-12-25 | `geo/page-evidence-1-accepted.md` |

The PG read was made in a browser context where a signed-in session was present; public text only was read. The writer of this file did not check the database. Rule wording was compared with a snapshot of the live rules supplied by the coordinator. Resolve the applicable version and view at use time; step 0 applies.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/docs/essentials/spam-policies>: CS18–20, CS22, PG3–16
- <https://developers.google.com/search/docs/fundamentals/ai-optimization-guide>: GE14
- <https://developers.google.com/search/docs/fundamentals/seo-starter-guide>: CS11

Pages behind the rules named above:

- <https://ahrefs.com/seo/glossary/short-tail-keywords>
- <https://developers.google.com/crawling/docs/crawl-budget>
- <https://developers.google.com/crawling/docs/troubleshooting/http-status-codes>
- <https://developers.google.com/search/blog/2021/07/search-traffic-drops>
- <https://developers.google.com/search/blog/2022/12/december-22-link-spam-update>
- <https://developers.google.com/search/blog/2025/12/weekly-monthly-views-search-console>
- <https://developers.google.com/search/blog/2026/08/update-site-reputation-policy>
- <https://developers.google.com/search/docs/crawling-indexing/301-redirects>
- <https://developers.google.com/search/docs/crawling-indexing/block-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/canonicalization>
- <https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls>
- <https://developers.google.com/search/docs/crawling-indexing/mobile/mobile-sites-mobile-first-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes>
- <https://developers.google.com/search/docs/crawling-indexing/troubleshoot-crawling-errors>
- <https://developers.google.com/search/docs/crawling-indexing/website-testing>
- <https://developers.google.com/search/docs/essentials/technical>
- <https://developers.google.com/search/docs/fundamentals/creating-helpful-content>
- <https://developers.google.com/search/docs/fundamentals/gen-ai-attribution-factuality>
- <https://developers.google.com/search/docs/fundamentals/how-search-works>
- <https://developers.google.com/search/docs/fundamentals/using-gen-ai-content>
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>
- <https://developers.google.com/search/docs/monitor-debug/trends-start>
- <https://developers.google.com/search/docs/ranking/core-updates>
- <https://developers.google.com/search/docs/ranking/ranking-systems-guide>
- <https://developers.google.com/search/docs/ranking/submit-feedback>
- <https://docs.perplexity.ai/docs/resources/perplexity-crawlers>
- <https://help.openai.com/en/articles/9237897-searching-the-web-with-chatgpt>
- <https://ipullrank.com/why-google-search-console-google-analytics-data-never-matches>
- <https://status.search.google.com/incidents/42XCLGtpuCZkzqe4dc6S>
- <https://status.search.google.com/incidents/WLxcJyC6jMWMfryxsKMc>
- <https://support.google.com/google-ads/answer/7337243>
- <https://support.google.com/trends/answer/4365533>
- <https://support.google.com/webmasters/answer/16984139>
- <https://support.google.com/webmasters/answer/17011259>
- <https://support.google.com/webmasters/answer/7042828>
- <https://support.google.com/webmasters/answer/9012289>
- <https://support.google.com/webmasters/answer/9044175>
- <https://support.seotesting.com/en/article/interpreting-your-test-results-h76zao/>
- <https://www.google.com/search/howsearchworks/how-search-works/ranking-results/>
- <https://www.itl.nist.gov/div898/handbook/prc/section1/prc13.htm>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
