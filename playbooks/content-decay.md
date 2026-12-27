> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Content decay: check and record of the decline (v1.3)

**Status: v1.3, 25 December 2026 (team checklist correction in steps 3 and 4, English edition; the database rule version is unchanged; v1 activation date 24 December 2026). One rule of this topic, `decay-no-action-from-age-or-clicks-alone`, is active in the database's `approved_rules` (on Codex's verdict). The result of the agents' tests is a separate thing. For diagnosis and record only. In this playbook there is no recommendation to remove a page, merge it, noindex it or change its date; every such thing is only by the owner's own decision and separate permission.**

The things below are the **team checklist**, not Google's requirements; in the report, call them by this name. Evidence: `page-evidence-1.md` (CD1–CD20; three Google pages: ranking systems guide, "Creating helpful, reliable, people-first content", "Debugging drops in Google Search traffic"). "Content decay" is not Google's word: on the traffic drops page, "decay" and words about old content were **not found documented** (CD20). Here it means only this much: a confirmed decline of a page across equal periods, whose reason is not yet decided.

## Team checklist (in order)

0. **Look up rules by ID.** Look up each step's rule by its ID in both `approved_rules` and `experiment_rules`; do not assume from applying only one filter that the rule does not exist. Report any ID that is not found as a "missing ID" and do not take this file's wording in place of the rule. `decay-no-action-from-age-or-clicks-alone` (platform `search`, v1) is active.

1. **D1 · Is the decline real? (record, not a decision)**
   - `gsc-compare-like-periods`: complete periods of equal length, the previous period and the same period of the previous year; the last incomplete days not included.
   - `gsc-clicks-and-analytics-sessions-differ`: the source with every number; one and the same source on both sides of the comparison.
   - Source, canonical URL, country, device and complete periods should be the same on both sides. Whatever is not found is "not given".
   - **Three separate fields:** decline (confirmed / not / unknown), yearly pattern (is repeated / not / unknown), reason (not yet decided). Decline and seasonality can occur together; they do not rule each other out.
   - If there is less than a year of data (for example nine months), the **year-over-year baseline is unknown**; the remaining known comparisons (for example the previous equal period) stand in their own place.
   - A tool's "decaying pages" list or flag is a **reason to investigate**, not a result. If the flag's method was not given, write "method not given"; do not guess yourself.
   - Google's page (CD19): compare two periods in Search Console and see whether or not the change happened only in particular queries, URLs, countries, devices or search appearances. Existing points: `pt-p3-EX17` (eight reasons for a decline; a mistake in data processing or logging), `pt-p3-EX18` (seasonality; 16 months).
   - **Record in three separate fields, not combined into one result:** (1) **each comparison on its own line:** source, both periods, whether or not they are complete and equal, the measured difference, and that comparison's baseline (known / unknown / not given); if one comparison's baseline is unknown, the other known comparison stands. (2) **yearly pattern:** this same seasonal movement is seen in previous years / not / unknown / not given. (3) **cause:** unknown, until evidence of it has been given. The yearly pattern is not itself the cause (`gsc-compare-like-periods`).

2. **D2 · Which branches were looked at? (more than one or unknown accepted)**

   **The name of a branch is not confirmation of the cause.** Each branch below is only a record of what was looked at and what evidence was found for or against it. Writing "Tracking", "demand" or "query mix" does not prove the cause; the cause stays unknown in D1's third field until there is evidence.

   | Branch | What to look at | Rule / playbook | Evidence |
   |---|---|---|---|
   | Tracking / reporting | The difference between two sources; any change in measurement | `gsc-clicks-and-analytics-sessions-differ`; `playbook-ga4.md` and its `ga4-` rules | `pt-p3-EX17` |
   | Indexing, which URL | The indexed result of URL Inspection; the canonical Google selected | `playbook-indexing.md` (cases A / B / C); `gsc-confirm-canonical-before-page-analysis` | — |
   | Demand and seasonality | The same period of the previous year; Google Trends | `gsc-compare-like-periods`; `gsc-impressions-are-not-demand` | `pt-p3-EX18`; CD14, CD15 |
   | Query mix | Queries that appear in both periods versus those of only one period | `gsc-impressions-are-not-demand`; `gsc-query-rows-are-incomplete`; `ctr-separate-traffic-hypotheses` | CD19 (only as far as "particular queries") |
   | Position / CTR | Position by query; impressions the same and clicks fewer | `ctr-separate-traffic-hypotheses`; `gsc-average-position-is-a-mix`; `gsc-check-generative-ai-report` | SE18 (`seo-experiments/page-evidence-1.md`) |

   - **Tracking.** Some change in measurement (for example a consent banner) and the decline happening at one time **does not prove the reason**; write "possible reason, confirmation pending". Do not call the difference "lost visits".
   - **Indexing.** If the canonical has changed, look at the data of both URLs; credit moving from one URL to another is not lost visits. Today's canonical is not confirmation of the past period.
   - **Trends (CD14, CD15).** Google's page says: take the queries whose clicks and impressions fell, one query at a time and those with the most traffic, out of the Performance report and look at them on Google Trends, to understand whether the decline is only your own site's or across the whole web. In another place this same check is in optional wording. How long a duration to look at in Trends, how to choose the category or country, and how to match your own clicks with the Trends number: **not found documented** (CD15). The page does not say that the reason is **proved** by Trends; do not decide the reason of any one case from a similar shape.
   - **Query mix (the team's method).** Google's page says only this much: see whether or not the change happened in particular queries, and that people can start searching different queries (CD19). A statement that the set of queries of any **one page** changes between two periods: **not found documented**. So splitting one page's query mix is the team's method: queries that appear in both periods separately, queries that appear in only one period separately. **Do not count a missing row as zero and do not accept it as evidence of a new query either** (anonymized or row limit; `gsc-query-rows-are-incomplete`). **Report rows missing from a period with this template:** "[period] clicks for rows missing from that period: unknown. Keep the remainder unassigned." The missing rows do not tell us whether those queries received any clicks in that period. A remainder left after subtracting the known rows is a remainder of the total and stays unassigned to any query. **Before finishing, check that every sentence in the answer about that count agrees with the status "unknown".**
   - **Position / CTR.** The limit of SE18: the page talks about "impressions the same, clicks fewer", not about "the same position". Do not turn the two cut parts of that finding into one continuous quote.
   - Result: on each branch, evidence for / against / not given. "More than one" and "unknown" are accepted.

3. **Keep the reason for the decline and a promise of recovery separate.** The reason on its own line; "what is expected" on its own line, and that is "no promise". Google's page (in the part on a large decline in position, CD18): there is no guarantee of a noticeable effect in search results from changes made to the site; this sentence does not say that there will be no effect. For the timing of the effect, the existing `pt-p3-EX19`; no number.
   - **Lack of evidence is not evidence of non-use.** If the supplied material is silent on whether a metric is used as a ranking signal, leave both possibilities open. State what the evidence supports and preserve any explicit evidence for or against use. Judge the cause of the decline separately from this.

4. **D3 · Record on a proposal of change** (`decay-no-action-from-age-or-clicks-alone`).
   - **The team's caution (not Google's guidance):** a page's age, date, low clicks or sessions, a tool's flag, low engagement or a general claim of freshness do not **alone** decide update, rewrite, merge or removal. **A confirmed decline alone does not decide a rewrite either:** decline, yearly pattern and cause are three separate records.
   - **Three Google pages are not three independent confirmations.** The publisher of all three is Google and each passage is evidence only of its own point; do not count them as three separate confirmations of the team's caution.
   - **The correction of a direct error does not wait for a decline.** If direct evidence of wrong or outdated information on the page has been given (for example a fee that has changed), then in spite of clicks being stable **propose that correction now**: under the name "correction for readers", without a promise of any search result. A decision to change the date does not come out of the correction automatically; the answer on the date is separate (below, (a)). This is the team's reading; on the helpful content page a sentence about updating old content for readers was **not found documented** (CD12).
   - **Freshness only as far as the query's need (CD1, CD2).** Google's words: freshness systems are designed to show fresher content for those queries "where it would be expected"; two examples (a film just released; a recent earthquake). Do not say "Google likes updated content" as a general statement. The page does not say that these systems apply to every query, and also not that freshness has no effect on the remaining queries.
   - **Silence on age is not a decision (CD3, CD4, CD5).** On the ranking systems guide, a mention of a page's age or date, of updating or removing content, and of a system that lowers old content was **not found documented**. This is the silence of one page; do not turn it into "Google says age has no effect", nor the reverse.
   - **Two separate warnings, both in one and the same list of the helpful content page** (in that list "yes" is a "warning sign" that the way of making content be reconsidered, CD9; no sentence about a penalty or a fall in ranking was found):
     - (a) **Date (CD11):** changing the date of pages so that they seem fresh when the content has not changed substantially. It is in the form of a question, not a command. The limit of "substantial change" is unknown, and whether or not changing the date is fine if the content has really changed: **not found documented**. Do not change the date only to appear fresh. (CD10 and CD13 have this same sentence; one and the same evidence.)
     - (b) **Adding or removing a lot of content (CD8):** "primarily" in the belief that this will make the site seem "fresh" and rankings will improve; the page's own answer "(No, it won't)". On adding or removing for any other reason this point is silent. `search-intent/page-evidence-1.md#SI14` is an old reference to this same page.
     - Do not mix the two with each other.
   - **The date shown on the page and the sitemap's lastmod are separate things.** CD11 says "the date of pages", it does not name lastmod. For lastmod, `tech-sitemap-limits-and-canonical-urls`. Guidance on one is not an argument for the other.
   - **"Radical changes" (CD16, CD17):** Google's recommendation is only for the page that is already performing well, and it is in the part on a small decline in position. The definition of "Radical change" and "performing well": **not found documented**. Do not turn it into a ban on every change, and also do not say that a weak page needs radical change.
   - **Another site's case study or published result:** **before** answering, a lookup of `exp-published-test-is-a-hypothesis`; the calculation recorded as it was given, not a forecast for your own site, not a claim of cause. Do not yourself invent a claim about a detail that was not given in the question (sample, control, an earlier penalty).
   - **A claim of saving crawl or of site quality is not proved by age.** If the proposal is noindex and the reason is saving crawl, a lookup of `tech-noindex-is-not-a-crawl-saving-measure`.
   - **Not decided here; write the topic's name and the required lookup:** overlap or merge of two pages: Cannibalization (its record D1 and comparison D4 now exist: look up `cannib-overlap-record-apart-from-combined-clicks`; merge is still not decided there). The stored text of `decay-no-action-from-age-or-clicks-alone` still says this topic is on hold with no lookup; that wording is out of date and is recorded for separate review; the rule itself is unchanged. noindex: Technical SEO (if the argument is crawl, `tech-noindex-is-not-a-crawl-saving-measure`). The response for a removal already decided by the owner: `tech-removed-page-404-or-equivalent`. Do not write that the question was "sent" or "handed over" to anyone; the agent does not deliver anything.
   - Record **GA4's engagement number** as given, with its full name, source and duration. Do not call it a signal seen by Google. Its definition was not checked in this round (HOLD).
   - **A separate answer for each action:** (i) a direct error or outdated information, with direct evidence: that correction is proposed now. (ii) every remaining proposed action (update, rewrite, merge, removal, noindex, date): **no change is decided by this rule**, whatever the record of the decline is; count only those things that were really not given. (iii) another topic's action: the topic's name and lookup, no decision here.
   - **The team records the SEO decision; the owner's permission is needed for the real edit.**

5. **D4 · Claims of freshness and AI citations (HOLD; record only).**
   - Numbers on AI citations and freshness (for example "fresher" content is cited more; in how many days citations halve) were not checked in Phase 3: **unverified**. Do not make them the reason for any change. If the source was not stated, write "source not stated"; do not attribute it to any publisher yourself and do not make a claim about internal details. This is the subject of AI Search visibility / GEO.
   - A schedule of only changing the date does not come out of this; see step 4 (a).

6. **Report.** With every result: the publisher (Google Search documentation, which page), source and duration, what was not given, and whatever is the "team's reading" or the "team's caution" under that name. A proposal only; no edit, redirect, noindex or change of date.

## What stays unknown

- **The effect of a page's age or date on ranking.** **Not found documented** on the ranking systems guide (CD3); no decision in any direction.
- **A system that lowers old or not-updated content.** **Not found documented** (CD5).
- **"Fresher": by what it is measured.** **Not found documented** (CD1).
- **Changing the date if the content has changed substantially.** **Not found documented** (CD11).
- **Google's guidance to update old content for readers.** **Not found documented** (CD12).
- **The definition of "Radical change" and "performing well".** **Not found documented** (CD16, CD17).
- **In Trends, the duration, the category, and the method of matching with your own clicks.** **Not found documented** (CD15); the `trends-start` page was not opened.
- **The set of queries of one page changing.** **Not found documented** (CD19); the team's method.
- **How long to wait after a refresh.** Only `pt-p3-EX19` (in the context of a large decline, no number).
- **The definition of GA4 engagement time, the core updates page, vendor and agency pages.** Not opened in this round; neither a yes nor a no comes out.
- **Site diversity (CD7).** Recorded for the Cannibalization topic; no rule or step here.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/docs/fundamentals/creating-helpful-content>: CD8–13, SI14
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>: CD14–20, SE18
- <https://developers.google.com/search/docs/ranking/ranking-systems-guide>: CD1–5, CD7

Pages behind the rules named above:

- <https://ahrefs.com/seo/glossary/short-tail-keywords>
- <https://developers.google.com/crawling/docs/crawl-budget>
- <https://developers.google.com/crawling/docs/troubleshooting/http-status-codes>
- <https://developers.google.com/search/blog/2021/07/search-traffic-drops>
- <https://developers.google.com/search/blog/2025/12/weekly-monthly-views-search-console>
- <https://developers.google.com/search/docs/crawling-indexing/block-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes>
- <https://developers.google.com/search/docs/crawling-indexing/sitemaps/build-sitemap>
- <https://developers.google.com/search/docs/crawling-indexing/sitemaps/large-sitemaps>
- <https://developers.google.com/search/docs/crawling-indexing/sitemaps/overview>
- <https://developers.google.com/search/docs/crawling-indexing/troubleshoot-crawling-errors>
- <https://developers.google.com/search/docs/crawling-indexing/website-testing>
- <https://ipullrank.com/why-google-search-console-google-analytics-data-never-matches>
- <https://support.google.com/webmasters/answer/12917991>
- <https://support.google.com/webmasters/answer/16984139>
- <https://support.google.com/webmasters/answer/17010575>
- <https://support.google.com/webmasters/answer/17011259>
- <https://support.google.com/webmasters/answer/17011364>
- <https://support.google.com/webmasters/answer/7042828>
- <https://support.google.com/webmasters/answer/7576553>
- <https://support.google.com/webmasters/answer/9012289>
- <https://www.searchpilot.com/resources/blog/8-crucial-steps-to-running-seo-experiments-that-drive-organic-growth>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
