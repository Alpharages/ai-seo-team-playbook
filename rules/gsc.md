# Rules: Google Search Console

[All rules](README.md) · Generated from [rules.json](rules.json).

## ctr-separate-traffic-hypotheses

**Version 2** · `evidence_supported` · approved list · valid from 2026-12-23

For each possible explanation of the traffic pattern (position changed, the query set changed, CTR at the same position changed), state the evidence for and against it before proposing a change. More than one explanation, or an inconclusive result, is an acceptable outcome.

**Use it when**

- A page's clicks are lower than expected or have changed.

**Do not**

- Do not propose a title or snippet change on the strength of the page-level numbers alone.
- Do not rule CTR in or out when position and query set also changed; several can change together.

**Exceptions**

- Position and CTR can change together; if so, say both.

**Steps**

1. Check position by query over time.
2. Check whether the query set changed.
3. On matched queries, device and country at comparable position, check whether CTR still changed (residual CTR).

**Record:** Per-query position, impressions and CTR across two periods

**If something is missing:** If the hypotheses cannot be separated with the data given, leave the diagnosis open and ask for the query and date breakdown.

**Sources:** [1](https://www.searchpilot.com/resources/blog/8-crucial-steps-to-running-seo-experiments-that-drive-organic-growth)

## gsc-average-position-is-a-mix

**Version 2** · `official_rule` · approved list · valid from 2026-12-23

Read average position as an average of the topmost positions of the property or page, not as the page's rank. Google's help describes the average both over impressions and over queries; in the bulk export site table it is weighted by impressions.

**Use it when**

- Any analysis that quotes an average position from Search Console.

**Do not**

- Do not state that a page 'ranks at' its average position.
- Do not compare average positions taken at different grouping levels (property versus page).

**Exceptions**

- Google states these methods are subject to change.

**Steps**

1. State the grouping level and filters behind the number.
2. Break the average down by query; each table row is the average for that row's dimension, not a distribution of individual positions.
3. In the bulk export site table (searchdata_site_impression), compute average position as SUM(sum_top_position)/SUM(impressions)+1; sum_top_position is zero-based. In the URL table (searchdata_url_impression) the field is sum_position with the same form of formula. Aggregate before dividing, never mix the two tables, and if SUM(impressions) is zero report average position as unavailable.

**Record:** Average position per query with its impressions (query averages; the impression-level distribution is not available from an aggregate)

**If something is missing:** If query-level data is unavailable, report the average as unexplained and request the query breakdown.

**Sources:** [1](https://support.google.com/webmasters/answer/7042828) · [2](https://support.google.com/webmasters/answer/17011364) · [3](https://support.google.com/webmasters/answer/7576553) · [4](https://support.google.com/webmasters/answer/12917991)

## gsc-check-generative-ai-report

**Version 2** · `evidence_supported` · approved list · valid from 2026-12-23

When impressions are high and clicks low, check the Search generative AI performance report for the same page and period before blaming the title or snippet.

**Use it when**

- The property has access to the generative AI performance report.

**Do not**

- Do not infer why users did not click from clicks and impressions alone.
- Do not compare its dates with other data without matching date boundaries: daily dates are in Pacific time, while the 24-hour view is in local time.
- Do not treat the presence of generative AI impressions as the cause of low CTR.
- Do not add generative AI figures to the standard totals, subtract them, or compute a share: Google says only that the report includes data from the Web search type, and the size of the overlap is not documented. This is a team precaution.

**Exceptions**

- Covers AI Overviews and AI Mode; excludes Search Labs experiments and the Gemini app. Google expects the list to change.
- The report can be missing, usually because the property has too few generative AI impressions.
- The Help page checked lists no query dimension and no average position metric for this report.
- The 1,000-row table limit applies, and data is mostly assigned to the canonical URL.

**Steps**

1. Open the generative AI report for the same date range.
2. With a URL filter for the page, read clicks, impressions and CTR in the generative AI report and report them beside the standard Web figures as separate numbers. Do not compute a difference, a share or a remainder.

**Record:** Clicks, impressions and CTR in generative AI features for the page, reported separately

**If something is missing:** If the report is missing, record AI exposure as unknown.

**Sources:** [1](https://support.google.com/webmasters/answer/16984139) · [2](https://support.google.com/webmasters/answer/17011259)

## gsc-clicks-and-analytics-sessions-differ

**Version 2** · `evidence_supported` · approved list · valid from 2026-12-23

Use Search Console clicks for CTR and Analytics sessions for on-site behaviour, and do not reconcile one to the other as if they should match.

**Use it when**

- Both Search Console and Analytics figures are used in the same analysis.

**Do not**

- Do not report the difference as lost visits.
- Do not mix the two sources inside one before/after comparison.

**Exceptions**

- A side-by-side comparison over matched windows is allowed, as long as equality is not expected.

**Steps**

1. Name the source next to every number.
2. Keep the same source on both sides of any comparison.

**Record:** Search Console clicks; Analytics organic sessions (reported separately)

**If something is missing:** If only one source is available, say which conclusions it cannot support.

**Sources:** [1](https://ipullrank.com/why-google-search-console-google-analytics-data-never-matches)

## gsc-compare-like-periods

**Version 2** · `evidence_supported` · approved list · valid from 2026-12-23

Before calling a CTR or click level low or falling, compare it with the same page's own history over full periods of equal length, including the same period a year earlier where available.

**Use it when**

- At least one earlier comparable period exists for the page.

**Do not**

- Do not compare periods of unequal length.
- Do not include the most recent partial days.
- Do not treat a repeat seasonal dip as a cause.

**Exceptions**

- Pages younger than the comparison window: use the longest equal-length periods available and say so.

**Steps**

1. Pick complete weeks or months of equal length.
2. Compare with the previous period and with the same period one year earlier.
3. Note whether the pattern repeats annually.

**Record:** Period-over-period and year-over-year change in clicks, impressions and CTR

**If something is missing:** With no comparable history, state that the baseline is unknown and collect data before acting.

**Sources:** [1](https://developers.google.com/search/blog/2021/07/search-traffic-drops) · [2](https://developers.google.com/search/blog/2025/12/weekly-monthly-views-search-console)

## gsc-confirm-canonical-before-page-analysis

**Version 2** · `evidence_supported` · approved list · valid from 2026-12-23

Confirm which URL Google selected as canonical before attributing clicks and impressions to a page.

**Use it when**

- The page has duplicates, parameters, regional variants or a recent URL change.

**Do not**

- Do not use a live test to predict canonical selection.
- Do not read a shift of credit between duplicate URLs as lost visits.
- Do not treat the last crawl date as the date the canonical selection changed.

**Exceptions**

- Google says most, not all, data is assigned to the canonical URL, and that in some cases it is assigned to the actual URL; which cases is not documented.
- If the inspected URL redirects, the result describes the inspected URL, not the redirect target.
- Canonical details are shown only when the canonical version is in a property you own.
- The canonical URL is not always the one shown in Search results.

**Steps**

1. Inspect the URL and read the Google-selected canonical from the indexed result.
2. If it differs from the analysed URL, analyse the page under the canonical URL and expect the duplicate URL to show little or no data. Looking at both URLs side by side is this team's method, not Google guidance.
3. Record the date the selection changed only if dated evidence exists; otherwise record it as unknown.

**Record:** Google-selected canonical versus analysed URL (match or mismatch)

**If something is missing:** Without property access, flag canonical status as unverified and hold page-level conclusions.

**Sources:** [1](https://support.google.com/webmasters/answer/17011259) · [2](https://support.google.com/webmasters/answer/7042828) · [3](https://support.google.com/webmasters/answer/9012289)

## gsc-ctr-same-aggregation-level

**Version 2** · `evidence_supported` · approved list · valid from 2026-12-23

Compute and compare CTR as total clicks divided by total impressions for one page, one date range and one aggregation level, then segment by query, device and country.

**Use it when**

- Clicks and impressions are available for the same page, date range and aggregation level.

**Do not**

- Do not mix site-level and URL-level counts.
- Do not compute CTR for a segment with zero impressions.
- Do not judge a page's CTR from the page total alone.
- Do not add device totals and country totals together; they are separate cuts of the same traffic.

**Steps**

1. Fix the page, date range, search type and aggregation level.
2. Compute CTR per query, per device and per country.
3. Rank segments by impressions and flag high-impression, low-CTR segments.
4. Optionally plot CTR against average position with clicks as size and device as color.

**Record:** CTR (%) per segment, with impressions

**If something is missing:** If a breakdown is missing, show N/A with the reason and ask for the export.

**Sources:** [1](https://support.google.com/webmasters/answer/12917991?hl=en) · [2](https://support.google.com/webmasters/answer/17010961) · [3](https://developers.google.com/search/docs/monitor-debug/bubble-chart-analysis)

## gsc-impressions-are-not-demand

**Version 2** · `evidence_supported` · approved list · valid from 2026-12-23

Treat Search Console impressions as the property's exposure, not as market search volume.

**Use it when**

- Impressions are used to size an opportunity or to explain a CTR change.

**Do not**

- Do not forecast demand from impressions alone.
- Do not read rising impressions as rising demand without checking whether the page started appearing for more or lower-ranked queries.
- Do not call a query new only because it is newly visible in the rows; it may have been anonymized or below the row limit before.

**Steps**

1. Split the impression change into queries visible in both periods and queries visible in only one.
2. Check the positions at which the added impressions occur.
3. Separately check whether queries present in both periods lost clicks or position.

**Record:** Impressions by query, split into new and existing queries

**If something is missing:** If the query split is unavailable, state that the source of the impression change is unknown.

**Sources:** [1](https://ahrefs.com/seo/glossary/short-tail-keywords)

## gsc-query-rows-are-incomplete

**Version 2** · `official_rule` · approved list · valid from 2026-12-23

In the Performance report, treat the query table as a partial view: anonymized queries are left out of the table and the table shows at most 1,000 rows, so the rows can sum to less than the chart totals.

**Use it when**

- Query rows from the Performance report UI are being summed or compared with chart totals.

**Do not**

- Do not report the gap as lost traffic.
- Do not apply a fixed hidden-query percentage from any published example.
- Do not attribute the whole gap to anonymized queries; the 1,000-row limit and aggregation differences also contribute.

**Exceptions**

- This rule applies only to the Performance report UI. Do not apply its row limit or gap calculation to the API or bulk export.

**Steps**

1. Record which filters are applied. With a query filter, anonymized queries leave the chart totals too; with a page or Search appearance filter, chart and table are aggregated differently.
2. Count clicks and impressions separately: sum the query rows and read the chart total for the same filters.
3. Compute the uncovered share only when chart and table use the same aggregation, the chart total is positive and the row sum does not exceed it. Otherwise show both numbers and their difference and record coverage as unknown.

**Record:** Share of clicks and share of impressions covered by itemized query rows, each computed separately, or unknown

**If something is missing:** If coverage is low or unknown, say the query analysis describes only the visible rows.

**Sources:** [1](https://support.google.com/webmasters/answer/17011259) · [2](https://support.google.com/webmasters/answer/17010575)

## gsc-split-brand-and-nonbrand

**Version 2** · `evidence_supported` · approved list · valid from 2026-12-23

Separate branded and non-branded queries before interpreting a page's CTR.

**Use it when**

- The page receives both branded and non-branded impressions.

**Do not**

- Do not treat the branded filter as exact; Google acknowledges misclassification.
- Do not use it when the property has too few queries or impressions for the filter.
- Do not conclude that query mix explains a CTR change from a rising non-brand share alone.

**Exceptions**

- If the built-in filter is unavailable, use a regex include and exclude on brand terms.

**Steps**

1. Apply the branded filter or a brand regex.
2. For each of the two periods, compute each group's CTR and its share of impressions.
3. Check whether each group's own CTR is stable. Only then can a shift in impression share account for the blended CTR change.
4. If a group's own CTR also fell, report both effects.

**Record:** CTR and impression share for branded versus non-branded queries

**If something is missing:** If the split cannot be made, report the page CTR as a blended figure.

**Sources:** [1](https://developers.google.com/search/blog/2025/11/search-console-branded-filter) · [2](https://support.google.com/webmasters/answer/17011165)

## title-and-snippet-display-not-guaranteed

**Version 2** · `evidence_supported` · approved list · valid from 2026-12-23

Check what Google actually displays as the title link and snippet for the main queries before editing the title tag or meta description.

**Use it when**

- A title or meta description change is being considered.

**Do not**

- Do not assume the title tag or meta description is what searchers see.
- Do not apply a fixed character limit as a guarantee of full display.
- Do not use the 2021 figure of about 87% as a current probability.
- Do not conclude that a rewritten title link makes the title tag irrelevant.

**Steps**

1. Search the main queries and record the displayed title link and snippet.
2. Compare them with the page's title tag and meta description.
3. If they differ, record that the tag is not what is shown and review the title tag together with headings and prominent page text.

**Record:** Displayed title link and snippet versus the page's own tags, per main query

**If something is missing:** If results cannot be observed, mark displayed text as unverified.

**Sources:** [1](https://developers.google.com/search/docs/appearance/snippet) · [2](https://developers.google.com/search/blog/2021/09/more-info-about-titles)

## title-change-is-an-experiment

**Version 2** · `experiment_required` · experiment list · valid from 2026-12-23

Treat any title or snippet change as a test with a baseline, a metric, an observation window and a rollback, because published tests show both gains and losses.

**Use it when**

- On matched queries, device and country at comparable position, a CTR difference remains.
- The query mix is stable across the compared periods, or its effect has been separated.
- The displayed title or snippet is a plausible mismatch with the query intent.

**Do not**

- Do not rewrite titles automatically or in bulk.
- Do not add FAQs or summaries as a default response to low CTR.
- Do not quote a published uplift as the expected result.
- Do not read a published traffic outcome as proof that CTR was the mechanism.

**Exceptions**

- Where enough similar pages exist, test on a subset with untouched control pages instead of a single page.

**Steps**

1. Get the owner's approval for the exact change, page and window.
2. Set in advance the minimum usable observations, the success threshold and the rollback condition.
3. Record baseline clicks, impressions, CTR and position per query for the page.
4. Change one thing.
5. Observe for the agreed window, using full periods.
6. Compare with the baseline and with control pages or the prior-year period.
7. Keep, iterate or roll back.

**Record:** Change in clicks and CTR at comparable position versus baseline and control

**If something is missing:** If the minimum observations are not reached, record the test as insufficient data, not as a failure. If the rollback condition is met, restore the previous title and record the outcome.

**Sources:** [1](https://www.searchpilot.com/resources/case-studies/the-best-title-tag-experiment) · [2](https://www.searchpilot.com/resources/case-studies/seo-split-test-lessons-removing-numbers-from-article-titles) · [3](https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments)
