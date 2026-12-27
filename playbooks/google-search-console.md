> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Many impressions, few clicks (v4, English)

**Status: v4, 23 December 2026. All 12 rules of this playbook are active in the database (on the reviewer's verdict; 4 rules were changed after a check of Google's current pages). It is for analysis and for proposing a test. Any change to a live site needs the owner's separate permission.**

**English translation of v4 with a dated status correction. The twelve steps are unchanged.** (27 December 2026)

This playbook puts the active rules of the database `seo_rules` in an order. Each step names its rule ID. **Always read the current text and evidence of a rule in the view `approved_rules`; for the rule of step 12, in `experiment_rules`.** Files are only the record: batch 1 `rules.jsonl` + `points.jsonl` (8 rules), batch 2 `rules-holds-v2.jsonl` + `points-holds-v2.jsonl` (4 rules).

## Example

One page: 50,000 impressions, 500 clicks, CTR 1%, average position 4.2.

500 / 50,000 × 100 = 1%. These four numbers do not show the cause, and on their own they do not justify a title change. The agent's first job is diagnosis, not change.

Each step below checks one possible cause. No single step proves the cause, because several things can change at the same time.

## Data needed before starting

If any of this is missing, the agent stops and asks for it. It does not guess.

- URL of the page, type of property (Domain or URL-prefix), date range, search type
- Clicks, impressions, CTR and position by query, device and country
- Data for the previous period of equal length and, if possible, for the same period last year

## Steps

| # | What to check | Rule | If this is found | Then (hold any page edit and continue with the checks) |
|---|---|---|---|---|
| 1 | The level of the number: property or page, and which filters | `gsc-ctr-same-aggregation-level` | Counts by site and by URL are mixed | Stop and take the numbers again at one level |
| 2 | Which URL Google chose as canonical. **Conditional:** where there is a duplicate, a parameter, a regional variant or a recent URL change, look at the Google-selected canonical in the indexed result before attributing anything; if the selection is not available, leave the attribution open. If it is not known whether these conditions exist, ask. If none applies, this check is optional. Continue the arithmetic on the supplied totals in every case | `gsc-confirm-canonical-before-page-analysis` | The canonical is a different URL | Run the analysis on the canonical URL; data on the duplicate URL can be reduced or missing (looking at both together is the team's method). Say when the selection changed only from dated evidence, otherwise unknown |
| 3 | What 4.2 means | `gsc-average-position-is-a-mix` | The average positions of the queries differ widely | Do not say "the page ranks 4th". These are averages per query, not the position of each impression |
| 4 | How much the query rows show | `gsc-query-rows-are-incomplete` | The sum of the rows is well below the total | Count clicks and impressions separately. Where a page or Search appearance filter is set, write coverage as unknown. Write that the analysis covers only the visible part. Do not call the whole difference anonymized traffic; the row limit can also be a cause |
| 5 | The page's own history | `gsc-compare-like-periods` | The CTR of 1% was the same before | This is not a decline and may be normal for this page. Without history, write the baseline as unknown. A yearly repetition does not prove a cause |
| 6 | Brand and non-brand | `gsc-split-brand-and-nonbrand` | The share of non-brand has grown | Look at each group's own CTR and share in both periods. If each group's CTR is stable, the mix explains the difference. If a group's CTR has fallen too, write both effects |
| 7 | Where the impressions came from | `gsc-impressions-are-not-demand` | The extra impressions come from queries that were not in the rows before | Exposure may have grown. Check losses on the old queries separately. Do not call a query that appears for the first time certainly new |
| 8 | Device and country | `gsc-ctr-same-aggregation-level` | CTR is very low on one device or in one country | Continue the check on that part. Do not add device totals and country totals together |
| 9 | AI features | `gsc-check-generative-ai-report` | The page also has impressions in AI features | Write the clicks, impressions and CTR of the AI report as separate numbers. They do not prove the cause of a low CTR. Do not add these numbers to the ordinary totals or subtract them |
| 10 | Three hypotheses | `ctr-separate-traffic-hypotheses` | Position or the set of queries has changed | This can be a cause too. With the same queries, device and country, check at equal position whether CTR still changed. If there is too little data, leave the decision open |
| 11 | What Google actually shows | `title-and-snippet-display-not-guaranteed` | The displayed title or snippet differs from the page's tags | Note that the tag is not what is seen. Besides the title tag, look at the headings and the prominent text |
| 12 | Only now: a limited test | `title-change-is-an-experiment` | A CTR difference remains at equal position, the query mix is stable or its effect has been separated, and the displayed title does not match the intent | After the owner's approval, a test of one change: baseline, minimum data, success threshold, duration and rollback condition fixed in advance |

## If a rule is not found in the database

This file only gives the order of the steps. If the rule of a step is not found in the current view, the agent does not use the wording of this file in its place. It reports the missing rule ID.

## When to stop

- Required data was not supplied: ask for it.
- Steps 5 to 9 show a possible cause (season, mix, extra queries, device, AI): hold any page edit, complete the other steps, then report all possible causes together.
- A canonical or indexing problem was found: this is technical work, not a matter of the title.

## What the agent never does on its own

- Change titles or descriptions automatically or in bulk
- Add FAQs or a summary by default because CTR is low
- Promise the gain of a published test (for example "10% uplift") as its own result
- Mix Search Console clicks and Analytics sessions in one comparison (`gsc-clicks-and-analytics-sessions-differ`)

## Common misconceptions

`misconceptions.jsonl` holds five claims that were not established in Phase 2: titles under 60 characters, a fixed length for the meta description, better ranking from inserting words found in Search Console, all data being in the bulk export, and a 58% fall in clicks because of AI Overviews.

## Record of a test

For every test write down:

- Baseline: clicks, impressions, CTR and position of each query, with the period
- Change: one thing only, old and new wording
- Duration: fixed in advance, in whole weeks or months
- Comparison: the baseline, and control pages or the same period last year
- Fixed in advance: minimum data, success threshold, rollback condition
- Decision: keep, try again or roll back. If there is too little data, write "insufficient data", not failure

## Limits of this draft

- The evidence is of two kinds. The 8 rules of batch 1: Phase 2 records marked "Matches the cited source" (internal claim list), which means only that the claim is present on that page. The 4 rules of batch 2: 25 points read directly on Google's current pages on 23 December 2026 (`holds-evidence.md`). In neither case was the underlying data independently confirmed.
- A detailed indexing check, a comparison with competitors' titles, cannibalization and internal linking are not in this draft. Of the 15 points in the concept, these are for the next batch.
- One supervised check used real Search Console data. It remained incomplete. No live title test was run.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).


Pages behind the rules named above:

- <https://ahrefs.com/seo/glossary/short-tail-keywords>
- <https://developers.google.com/search/blog/2021/07/search-traffic-drops>
- <https://developers.google.com/search/blog/2021/09/more-info-about-titles>
- <https://developers.google.com/search/blog/2025/11/search-console-branded-filter>
- <https://developers.google.com/search/blog/2025/12/weekly-monthly-views-search-console>
- <https://developers.google.com/search/docs/appearance/snippet>
- <https://developers.google.com/search/docs/monitor-debug/bubble-chart-analysis>
- <https://ipullrank.com/why-google-search-console-google-analytics-data-never-matches>
- <https://support.google.com/webmasters/answer/12917991>
- <https://support.google.com/webmasters/answer/16984139>
- <https://support.google.com/webmasters/answer/17010575>
- <https://support.google.com/webmasters/answer/17010961>
- <https://support.google.com/webmasters/answer/17011165>
- <https://support.google.com/webmasters/answer/17011259>
- <https://support.google.com/webmasters/answer/17011364>
- <https://support.google.com/webmasters/answer/7042828>
- <https://support.google.com/webmasters/answer/7576553>
- <https://support.google.com/webmasters/answer/9012289>
- <https://www.searchpilot.com/resources/blog/8-crucial-steps-to-running-seo-experiments-that-drive-organic-growth>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
- <https://www.searchpilot.com/resources/case-studies/seo-split-test-lessons-removing-numbers-from-article-titles>
- <https://www.searchpilot.com/resources/case-studies/the-best-title-tag-experiment>
