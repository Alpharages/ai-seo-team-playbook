> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Cannibalization: record and comparison of overlap (v1.2)

**Status: v1.2, 25 December 2026 (team checklist correction in steps 4, 5 and 6, English edition; the database rule version is unchanged; v1 activation date 24 December 2026). Rule `cannib-overlap-record-apart-from-combined-clicks` (v1, platform `search`) is active in the database's `approved_rules` (on Codex's verdict). The result of the agents' tests is a separate thing. This playbook gives only the steps of analysis and record. The overlap of two URLs does not itself decide merge, redirect, canonical or noindex; every such thing is by a separate check, a separate rule and the owner's separate permission.**

The things below are the **team checklist**, not Google's requirements; in the report, call them by this name. Evidence: `page-evidence-1.md` (CN1–CN31; one Google page: Search Console Help, "Performance report (Search results): About the data") and `real/content-decay/page-evidence-1.md#CD7` (ranking systems guide, "Site diversity system"). "Cannibalization" is not Google's word: on the Help page this word was **not found documented** (CN31); it describes several pages of one site appearing in the results only as a difference in counting (CN9). Here it means only this much: two or more URLs of one site being reported on one query.

## Team checklist (in order)

0. **Look up rules by ID.** Look up each step's rule by its ID in both `approved_rules` and `experiment_rules`. Report any ID that is not found as a "missing ID" and do not take this file's wording in place of the rule. The status recorded above is that of the time of activation. In every run, check the current status from both views.

1. **D1 · Record of the overlap (not a decision)** · `cannib-overlap-record-apart-from-combined-clicks`
   - **Three separate observations; write which one was given:** (a) a tool's flag; (b) Search Console rows of two URLs on one query in one period; (c) both URLs appearing together in one and the same search result. (b) does not prove (c). None of the three, nor all three together, decides harm or cause; nor benefit either.
   - **Exact query and query set separate.** Write whether the rows are of **one exact query** or of a **query set** (for example a prefix or "contains" filter, which can take in several queries). Finding rows of both URLs inside a set **does not prove even one shared exact query**: write "overlap of the exact query: unknown" until rows of one exact query have been given. D4's calculation can still be done on the set. Appearing together in one and the same search (c) is a separate thing from both of these.
   - **Three or more URLs:** a record of all. D4 only for the **nominated pair**. If no pair is nominated, ask; do not pick the first two on your own.
   - Record: the query (or set, with the filter) as written, every URL, source, property, search type, country, device, period, filters, grouping. Whatever is not found is "not given".
   - If both URLs were **really seen in one and the same search**, that observation stands as given (with date, country, device); that too does not decide harm or cause.
   - A tool's flag or "clicks at risk" is a **reason to investigate**, not a measurement. If the method was not given, "method not given"; do not guess. The tool's intent label: `intent-record-query-purposes-as-inference`.
   - **Site diversity (CD7).** Google's guide: under the system Google "generally" does not show more than two web page listings of one site in the top results. **Not a hard limit.** The exception in the guide's own words: if "especially relevant" for a particular search, more than two as well. Subdomains are "generally" part of the root domain, "sometimes" separate sites. The definition of "Top results": not found documented. This part says nothing about any particular query or site: do not conclude from it that two URLs appeared together or did not appear, or that anyone was harmed.
   - **D1's record stands even if D4's comparison is unknown.**

2. **D2 · Are both URLs for the same job? (record)**
   - One intent record for the query: `intent-record-query-purposes-as-inference` ("mixed" and "unknown" accepted).
   - A separate task-fit record for each URL: `intent-page-task-fit-apart-from-volume`. If the content was not given, fit is unknown; no decision from the title, slug or similar words.
   - Result: the same job / different jobs / unknown, with the basis. No recommendation of merge or split comes out of this step. Do not say either "every keyword variant has its own page" or "always combine variants": there is no passage on this (HOLD).

3. **D3 · The URL that appears over time (record)**
   - For each observation: date or period, query, the URL shown, country, device, source.
   - **Three separate fields:** the tracker's reading; Search Console's rows; canonical (declared and the one Google selected, for each URL, on which date it was read). The tracker's reading is not a Search Console record.
   - **Today's canonical is not confirmation of the past period.** `gsc-confirm-canonical-before-page-analysis`; `tech-canonical-is-a-signal`. The Help page does not say which address gets the data when one page has several addresses (CN29: not found documented).
   - An address with a parameter is a **possible variant** of the same page until confirmed. A difference of country, device or period is not a change of URL.
   - Do not say "Google is confused" or "the structure is bad" from the pattern alone. Do not put any cost on a changing URL without D4.

4. **D4 · Each URL and the combined total of both (comparison; the team's method)** · `cannib-overlap-record-apart-from-combined-clicks`
   - **First see what is comparable:** complete periods of equal length (`gsc-compare-like-periods`); the same property, search type, query or query set, country, device, filters and grouping. For whatever is different or missing, **only the lines that depend on it** are "not comparable" or "unknown", with the name of the thing; the remaining lines stand.
   - **Write the status of every number; keep three statuses separate:** missing row; unavailable value (`~` or `-` in the report); confirmed zero. Google's page (CN27): the report's `~` or `-` values become **zero** in the download. So the export's zero is "confirmation pending" until the report's value is found. A missing number is not zero. For the shortfall of query rows, `gsc-query-rows-are-incomplete` (v2), only within its own scope.
   - **Check each difference separately (five lines).** (i) Each URL's difference: from that same URL's own two confirmed, comparable numbers; if either one is missing or unconfirmed, both the difference and the percentage for that URL are unknown. (ii) Each period's sum: from that period's two different, non-duplicate page rows, both confirmed; otherwise that period's sum is unknown. (iii) The difference of the sums: only from the known and comparable sums of both periods; otherwise unknown. Give the **actual number** of every known difference. A percentage only when the baseline is confirmed and greater than zero; if the **baseline is a confirmed zero**, the actual difference is known, the percentage undefined; if the **baseline is missing**, both the difference and the percentage of that line are unknown. One unknown line does not erase another known line. Do not call a small difference "flat" or "no decrease".
   - **When a line cannot be worked out:** write that a decrease or increase **could not be determined**, with the name of the missing thing; the difference that is known stands. Cause, and a claim of harm from overlap, are separate things from the numbers.
   - **The combined total is the team's reading.** Do not call it the property's clicks, the result of the whole property, unique visitors or the traffic that would be gained by merging. Google's page does not say that pages' numbers can be added together or how the sum of page rows relates to the property's total (CN18: not found documented); a separate count of users is not described on this page (CN30).
   - **The difference in counting clicks (CN2, CN7).** One scenario described by the page: a user clicks a link, comes back, then clicks another link of the same property: by property, **one click**. By page, if the second URL is **different**, **two clicks**. The same URL again, a new tab, three or more links, or any other sequence: **unknown** (CN17; the Exceptions line of CN2). Do not turn "Counted once in total" (CN1) into one click of one query in the whole period.
   - **Impressions (CN3, CN6).** By property, if the property appears twice on the results page, one impression; by page, each unique page separately. **The sum of page impressions is not property impressions**, and do not derive CTR from that sum. Give each URL's impressions separately.
   - **An example is not a formula (CN11–CN16).** The table of the page's example (three results, one user, a click on every link) has no row for clicks. "33% per URL" and "2 for each URL" are cells of that same example: not a general formula, a click count or each URL's position.
   - **Chart versus table (CN19, CN20).** Data is aggregated in two ways: by property or by page. The chart's data is by property; the table's data is by page **"if grouping by page or Search appearance"**. Do not extend this sentence to every filtered chart, grouping by both query and page, or the breakdown by country and device: filters (CN22), query grouping (CN23), country and device (CN28) were not found documented on this page. In such a place write "unknown".
   - **Position and CTR.** `pt-p3-A5`: by property, CTR and average position are "generally" higher, when several pages of one site are in the results. Do not compare numbers of the two levels: `gsc-average-position-is-a-mix`, `gsc-ctr-same-aggregation-level`.
   - **The limits on adding and dividing apply to everyone's arithmetic.** They apply when checking a figure someone else has given, too. When a figure is marked as not to be computed, or would need the sum of page impressions, do not compute it even to test it; give each URL's own figures and write the combined figure as unknown.
   - **`pt-p3-A5`: when to report it, and in full.** Report it whenever the analysis evaluates a pooled CTR made from page rows, or compares property-level figures with page-level figures. What it says: when several pages of one site appear in the same results, CTR and average position by property are "generally" higher than the page-level figures. Keep the word "generally" and that condition; do not turn it into "always" or apply it to a single page's figures. Whether the pages appeared together in the same results stays unknown unless the data shows it. Keep each URL's own CTR and do not derive a pooled CTR.
   - **Cause.** A decline of one URL, of both, or of the combined total does not prove overlap to be the reason (`ctr-separate-traffic-hypotheses`). Do not mix Search Console clicks and analytics sessions in one comparison (`gsc-clicks-and-analytics-sessions-differ`).

5. **D5 · A separate check before any action (no action is decided here)**
   - Overlap (D1), the same job (D2), that period's canonical (D3) and the comparison (D4, or its "unknown") should be in the record; even then **overlap does not itself decide merge, redirect, canonical or noindex**, and a decline of both pages does not prove overlap to be the reason.
   - **The four actions are not alternatives to one another.** Each one is a separate action; do not present them as "try them one by one" or as parts of one test. Look up the related rules by ID where they exist (merge has been given no rule ID of its own): canonical: `tech-canonical-is-a-signal` (identical or very similar content; hint); redirect: `tech-redirect-type-and-chain`, `tech-removed-page-404-or-equivalent`; noindex: `tech-noindex-needs-crawl-access`.
   - If noindex is described as a means of **saving crawl**, then, and only on that claim, a lookup of `tech-noindex-is-not-a-crawl-saving-measure`.
   - If another site's published result is the reason, a lookup of `exp-published-test-is-a-hypothesis` before answering; the calculation recorded as it was given, not a forecast for here. Do not make a claim about the details inside a source that was not given.
   - When a question of action comes up, ask for: the query set (or exact query), each URL's own baseline in both periods, and which **one** action is under consideration.
   - **For each proposed action, show the support for its check.** Write the rule ID that was looked up and the condition in that rule that the given facts support; or write plainly that the lookup was not possible or that the rule does not cover the point. Do not state a check as done without one of these. Keep a rule's statement inside the scope its own text gives.
   - The agent itself does not merge, redirect, canonical or noindex anything. A real change is by the owner's permission.

6. **Report.** The site as supplied, the property type (or "property type: not confirmed"), the query scope and the period must appear in the record, and the same query scope and period must also be in any wording drafted for the client or owner. With every result: the publisher (Google Search Console Help or Google Search documentation, which page), source and period, what was not given, and whatever is the "team's reading" or the "team's method" under that name.

## What stays unknown

- **Adding pages' numbers together; the relation of the sum of page rows to the property's total.** Not found documented (CN18).
- **Clicking the same result again, a new tab, three or more links.** Not found documented (CN17; CN2).
- **The number of clicks in the example; the calculation of "33% per URL".** Not found documented (CN16, CN13).
- **Aggregation on filters, query grouping, country and device.** Not found documented (CN22, CN23, CN28). The "Dimensions and data groupings" article was not opened (CN21).
- **Rows being left out of the table.** Not found documented on this page (CN24); `gsc-query-rows-are-incomplete` on its own evidence.
- **When `~` or `-` appears in the report.** Not found documented (CN27).
- **Which address gets the data when one page has several addresses.** Not found documented on this page (CN29).
- **The definition of "Top results"; when "especially relevant".** Not found documented (CD7).
- **Two distinct pages appearing by turns over time, and its cost.** No evidence (HOLD).
- **One page or several (D2's question).** No passage (HOLD).

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/docs/ranking/ranking-systems-guide>: CD7
- <https://support.google.com/webmasters/answer/17011364>: CN1–3, CN6–7, CN9, CN11, CN13, CN16–24, CN27–31

Pages behind the rules named above:

- <https://developers.google.com/crawling/docs/crawl-budget>
- <https://developers.google.com/crawling/docs/troubleshooting/http-status-codes>
- <https://developers.google.com/search/blog/2021/07/search-traffic-drops>
- <https://developers.google.com/search/blog/2025/12/weekly-monthly-views-search-console>
- <https://developers.google.com/search/docs/crawling-indexing/301-redirects>
- <https://developers.google.com/search/docs/crawling-indexing/block-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/canonicalization>
- <https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls>
- <https://developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes>
- <https://developers.google.com/search/docs/crawling-indexing/troubleshoot-crawling-errors>
- <https://developers.google.com/search/docs/crawling-indexing/website-testing>
- <https://developers.google.com/search/docs/fundamentals/creating-helpful-content>
- <https://developers.google.com/search/docs/monitor-debug/bubble-chart-analysis>
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>
- <https://ipullrank.com/why-google-search-console-google-analytics-data-never-matches>
- <https://support.google.com/webmasters/answer/12917991>
- <https://support.google.com/webmasters/answer/17010575>
- <https://support.google.com/webmasters/answer/17010961>
- <https://support.google.com/webmasters/answer/17011259>
- <https://support.google.com/webmasters/answer/7042828>
- <https://support.google.com/webmasters/answer/7576553>
- <https://support.google.com/webmasters/answer/9012289>
- <https://www.google.com/search/howsearchworks/how-search-works/ranking-results/>
- <https://www.searchpilot.com/resources/blog/8-crucial-steps-to-running-seo-experiments-that-drive-organic-growth>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
