> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Content strategy: gap check, existing page first, priority inputs, case studies (v1.1)

**Status: v1.1, 25 December 2026 (team checklist correction in steps 2 and 3, English edition; the database rule versions are unchanged; v1 activation date 24 December 2026). Two rules, `content-gap-check-task-then-existing-pages` (v1) and `content-priority-inputs-kept-apart` (v1), both `evidence_supported`, platform `search`, are active in the database's `approved_rules` (on Codex's verdict). The result of the agents' tests is a separate thing. This playbook gives only the steps of analysis and record. It does not decide writing, changing, merging, redirecting or removing any page; every such thing is by the owner's separate permission.**

The things below are the **team checklist**, not Google's requirements; in the report, call them by this name. Evidence: `page-evidence-1.md` (CS1–CS54; seven Google pages: helpful-content, SEO Starter Guide, the "Scaled content abuse" part of the spam policies, generative AI content, Get started with Google Trends, Trends Help FAQ, Keyword Planner Help). No vendor's page was opened. On any Google page that was checked, a definition of "content gap" was **not found documented**; here it means only this much: a job of the audience that none of the given existing pages fulfils.

## Team checklist (in order)

0. **Look up rules by ID.** Look up each step's rule by its ID in both `approved_rules` and `experiment_rules`. Report any ID that is not found as a "missing ID" and do not take this file's wording in place of the rule.

1. **D1 · From the flag to the audience's job** · `content-gap-check-task-then-existing-pages`
   - **A flag only starts the check.** A missing keyword, a competitor's keyword, a low word count, a gap in the cluster, rising impressions: all are candidates. Record: which tool or person, metric, unit, country, date, method. Whatever is not found is "not given"; do not invent the tool's method. **Do not turn a source that is not known, an unnamed study or any flag into a confirmed gap at any step**: it stays a candidate until the given page has been read against the known job.
   - **The audience's job.** For each query, `intent-record-query-purposes-as-inference` ("mixed" and "unknown" accepted). If the user stated the job themselves, then that one, writing "stated by the user". **Record audience and job separately.** If the audience is missing the check does not stop: write "audience: not given", if the job is clear read the pages against it, and hold back only that result which the audience affects (by name). **If the job itself is not known** (not stated, and no basis for any purpose) then fit is unknown: ask for the job; the candidate stays a candidate, and what was given is still recorded.
   - **Length is not a gap.** Helpful-content page (CS1): the question of a preferred word count, the answer "(No, we don't.)". Starter Guide (CS12): length alone is not important for ranking; there is no word count target. So do not decide depth from a target of words, the label "thin" or a competitor's count. Also do not say that length is never important for the reader: the passages do not say that much.
   - **Comparison with others.** The helpful-content page's questions (CS2, CS3, CS4): avoiding only copying or rewriting other sources, and substantial additional value; "beyond the obvious"; substantial value compared with the other pages of the search results. These are self-check questions for the creator, not Google's measurement. What other pages cover or how the comparison is to be done: not found documented. A competitor's coverage is not the definition of "complete".
   - **Search words (CS10, CS11).** Starter Guide: think about which words the user will type; knowledgeable and new people can type different keywords; if every variation cannot be anticipated, no worry, language matching can connect the page to several queries even without the exact words. The words are "might" and "could": no promise.

2. **D2 · The content of the existing pages, then four results** · `content-gap-check-task-then-existing-pages`; `intent-page-task-fit-apart-from-volume`
   - **First write what was given:** which pages, and for each one the full content, only a summary, or only the title/URL. Inventory complete, incomplete (how many out of how many) or unknown.
   - **Fit from the content.** A title, URL, slug or keyword list is not content. `intent-page-task-fit-apart-from-volume`: the job, where the answer is on the page, what is missing.
   - **Four results, each separate:** (a) **complete**: the given page fulfils the job, no gap; (b) **partial**: the page answers one stated part of the job, the missing part by name; (c) **no answer found in the checked part**: the given pages were read, no answer in any, the part by name; (d) **content not given**: the gap neither proved nor rejected. (d) only when the pages' content was not found. If the content was found but the job is not known, write it separately: **"fit unknown: job not given"**; do not mix the two.
   - **The condition for partial.** A passing mention of a nearby subject is not a partial answer. It is partial when the page itself answers some part of the job.
   - **Incomplete inventory.** The result only as far as the checked part; say nothing about the remaining pages. Even if the inventory's count is missing or unknown, **the fit of the page whose text was given stands**. Do not mix (c) and (d) with each other or with "there is a gap on the site".
   - **Looking at the existing page first is the team's method**, not Google's guidance. On the helpful-content page no sentence about updating existing content or about a new versus an old page was found documented (CS6; the silence of that one page only). If partial, improving that page is the **first option to be weighed**; new page versus new section is not decided here.
   - **Variants.** Do not say either "every variant has its own page" or "all variants on one page": CS11 says only that anticipating every variation is not necessary; there is no sentence in it about a separate page. Do not derive the count of pages from the count of keywords.
   - **Identical content and separate jobs on one subject are separate things.** The Starter Guide (CS13–CS15) calls duplicate content "one and the same content on different URLs": try for one URL for one piece of content; for pages with identical information a redirect, otherwise `rel="canonical"`; this is not a violation of spam policy and not a cause of manual action. About two separate pages on one and the same subject the guide is silent (CS16). **Merge, split, redirect, removal and their results: HOLD.** If two URLs are on one query, `cannib-overlap-record-apart-from-combined-clicks`; for canonical, `tech-canonical-is-a-signal`.
   - **Update or remove (CS17; `pt-p3-DC3`, `pt-p3-DC4`, `pt-p3-DC5`).** Starter Guide: look at already published content, update it **if needed**, or delete it **if it is no longer relevant**. There is no interval, age or clicks limit in it. Helpful-content page: adding a lot of new content or removing old content to make the site seem "fresh" is a warning sign ("(No, it won't)"), and so is changing the date without changing the content. **No automatic deletion from age, low clicks, a calendar or a tool flag.** For a declining page, `decay-no-action-from-age-or-clicks-alone`.
   - **AI-assisted or large-number production (a limit, not a separate rule).** Four separate lines: **method**, **purpose of the production**, **value for users**, **human check before publishing**. These lines are written from the proposal's statement and do not wait for the gap check: **they run even when the content or the job is missing**; whatever was not given is "not given".
     - Policy (CS18–CS21): many pages that are made primarily to manipulate search rankings and not to help users; generally a large amount of unoriginal content whose value for users is little or none; "no matter how it's created". The examples each come with their own condition and the list does not claim to be complete.
     - **No count or cutoff** (CS22: not found documented in the part). Amount alone or purpose alone is not the whole test; a small number is not an exemption.
     - Generative AI page (CS24, CS25): "particularly useful" in research and in giving structure to original content; making many pages without adding value **"may be"** a violation of policy ("may violate"). This is a possibility, not a decision about any site.
     - Helpful-content page (CS7, CS9): a lot of content on many subjects in the hope that some of it works, a warning sign; content by automation or AI with the primary purpose of manipulating rankings, a violation of spam policies.
     - **Human check before publishing (CS28)** is a separate condition: fact-check and review by hand of all AI-generated content, for accuracy and trust. This is not an exemption from policy, and its absence is not evidence of a violation (there is no sentence on oversight in the part).
     - **Disclosure (CS8, CS30)** is separate: both pages say "consider", where the reader would reasonably expect it. A sentence that a label is mandatory on a general web page was not found documented. The "must" sentences of the Generative AI page are about ecommerce and Merchant Center; outside this playbook.
     - **A general policy result is not the penalty of any site (CS23).** The sentences on manual action and ranking lower are about all spam policies ("can result", "may"). Do not say "this site violates" or "there will be a penalty". Do not state a general ban on AI either, nor "always fine".
   - **A mention is not the content.** A summary, heading or note saying that a page has a table, list or section shows only that it is mentioned. Decide "complete" or "partial" only from supplied content that itself answers the job. Until that content is supplied, write "apparent coverage, content not seen", and do not turn details that were not supplied into confirmed gaps.

3. **D3 · Priority inputs, each separate** · `content-priority-inputs-kept-apart`
   - **Five inputs, five lines:** goal; audience; measure of success; task fit; existing coverage (the result of step 2). **If the goal was not given, business priority is unknown**; whatever fit or coverage is known stands and is reported. **The goal alone does not give an order either** (below, "Order"). Do not make any formula of leads, revenue, traffic value, volume or difficulty.
   - **With every tool's number:** the tool's name, metric (by the tool's own name), unit, country (and property or network), period, filters, date of reading. Whatever is not found is "not given"; no guessing from a screenshot or a column's name. **A column name that was given has been given**: do not write it as missing; missing is only what was really not found (tool, definition, unit, country, period).
   - **Numbers of different tools, metrics or units**: no comparison, sum, subtraction or average. If the method of two tools' scores was not given, the reason for the difference is **unknown**.
   - **A Trends number: identification first.** There are two separate numbers: the Explore value (search interest, a relative index of 0 to 100) and Trending now's approximate Search volume. Do not call every Trends number relative, and do not call any of them a count. **If the tool or metric is not clear, ask for identification first**; before that say nothing about the number.
   - **Google Trends, Explore (CS31–CS33, CS36, CS39–CS45).** Data: a random, aggregated, anonymized sample of Google and YouTube searches (the Search documentation's words); the Help FAQ calls it a "largely unfiltered sample". The chart shows "search interest". Normalization: each data point divided by the total searches of that place and period, then on 0 to 100. So:
     - The Explore value is **not a count of searches**; a method of converting it into a count was not found documented. Do not derive a count from a chart, card or screenshot.
     - **0 is not zero searches:** low-volume terms show as "0"; how low, not found documented. On low-interest queries the data sometimes shows statistical noise; a lone spike is not evidence of real activity.
     - **100 is not an exact count**, and its meaning is not written on the checked pages. **An equal value of two regions is not equal volume.** Do not put the values of separate charts (separate terms, country, period, category, property) on one scale.
     - Topic and search term are separate: topics are added up across languages and include misspellings, variations and abbreviations. Some searches are filtered (those of very few people, repeated ones, those with special characters, those of Google's own products). The graph's time zone depends on the length of the period (30 days or more: UTC; 7 days or less: your own local; the in-between range not found documented).
     - Trends is "one data point among others" and "not a perfect mirror". Google's own page: the topic should match the business and the users; do not write only because it is trending (CS37, CS38).
   - **Trending now's "approximate Search volume" (CS35)** is a separate number of a separate tool: record it under its own name, with country and time; **do not call it a relative index**, do not mix it with Explore, do not call it a measured count. How it is made: not found documented.
   - **The AdWords search terms report is not Keyword Planner (CS47).** The Trends FAQ's sentence about "monthly and average search volumes, specifically for advertisers" names that report; its page was not opened.
   - **Keyword Planner (CS48–CS54).** The tool is for research of keywords for Search campaigns. **Monthly searches** are "estimates". **Plan forecast** is a separate thing: conversions, clicks or impressions that are "likely" on the basis of spend; refreshed daily, based on the past 7–10 days, **adjusted for seasonality** (do not write 7–10 days without this adjustment). **The 7–10 days are for the forecast, not for monthly searches.** **Every number under its own given name, on its own line:** monthly searches; plan forecast; **competition** (one criterion of the filter); average cost; bid. Do not put every number into monthly searches or forecast; if the name was not given, write "unidentified number" and ask. Do not call the forecast an organic forecast. Campaign performance depends on bid, budget, ad quality and so on.
     - **Unknown (CS50, CS51):** the calculation of the monthly figure, rounding or range, the grouping of similar keywords, the period; what "competition" measures and its levels. This is the silence of that one page only. Write nothing from memory.
     - CPC, average cost or bid is not evidence of the value of an organic visit, of revenue or of intent to buy. The page's "$1" is its own example, not a limit.
   - **Vendor scores (keyword difficulty, authority and so on).** No vendor page was opened in Phase 3: with the value write "definition not checked"; no claim of a band, limit or probability (HOLD). These, CPC or Ads data do not themselves decide organic ranking, revenue or the order of work.
   - **Column labels stay as supplied.** Until the tool and its definition and unit are given, report a column label exactly as written; do not expand it or explain what it measures. Ask for the tool, definition, unit, country and period.
   - **Cannot be estimated is not zero.** When a probability or chance cannot be estimated from what was given, say that it cannot be estimated. Do not use wording that implies it is zero or certain, in the analysis or in any draft for the owner.
   - **Sorting a list is not business priority.** The order in which rows are shown or sorted is a display order. Do not promise or imply an order of work from it while business priority is unknown.
   - **Order.** For an order **two things** are needed: (a) a goal, and (b) evidence for choosing among the candidates: their known task fit or coverage, or numbers that are identified (tool, metric, unit, country, period) and comparable between the candidates. Only volume, trend or score alone is not sufficient evidence, even if comparable. If both are there, the order is the team's decision, with reasons, and which line each reason stands on. If there is no goal: "business priority: unknown (goal not given)". **If there is a goal but no (b): still "business priority: unknown", and the name of what is lacking** (for example the pages' content, the column's tool, country, period). In both cases the known fit and coverage stand, and ask for what is missing. No forecast.

4. **D4 · Reading a growth case study (playbook only; no new rule)**
   - **When a case study is the argument for a change** (a new content program, budget, merge, number of pages): a lookup of `exp-published-test-is-a-hypothesis` before answering. The calculation recorded "according to the statement given, on that site"; not a forecast, target or range for here.
   - **When only a vendor's report is to be read**, record these, and write whatever was not given as "not stated", do not invent it:
     - who published it and who did the work (if it cannot be decided from the input whether the one making the statement did the work themselves or published the study, then both are "not stated"); **if the publisher was not given, independence is unknown** (say neither "one publisher" nor "three independent");
     - whether or not there is a starting number (baseline); the period and the comparison period (if a duration was given, for example "eight months", then that has been given; record the exact start, end and comparison period separately);
     - one measure or several, and whether they are of separate populations (blog, whole site, a few pages);
     - what else changed in the same period;
     - whether the number is measured or an estimate, and the method; **do not invent a meaning of "traffic value" or revenue**;
     - whether or not a definition of the result (lead, pipeline, sale) was given; the best page or the average.
   - Several case studies of one publisher are not independent confirmation (according to the lookup rule). Do not make an average or a formula from case studies.
   - For measurement: `gsc-compare-like-periods`, `gsc-average-position-is-a-mix`, `gsc-clicks-and-analytics-sessions-differ`, `ga4-key-events-and-ads-conversions-separate`.

5. **Report.** With every result: the publisher (which Google page), tool and period, what was not given, and whatever is the "team's method" or the "team's reading" under that name. The agent itself does not publish, merge, redirect or delete anything.

## What stays unknown

- **The definition of a content gap; when a new page and when improving the old one.** Not found documented (CS6: the silence of the helpful-content page only).
- **Two separate pages on one subject or keyword; merging pages; how much similarity is "duplicate".** Not found documented on the Starter Guide (CS16).
- **A separate page for every variation or one page.** Not found documented (CS11).
- **Scaled content abuse's count or limit; what changes with human oversight.** Not found documented (CS22, CS20).
- **What the Trends value measures (on P5), the meaning of 100 and of in-between values, how low "low volume" is, the size of the sample.** Not found documented (CS33, CS34, CS40, CS41, CS42).
- **The calculation, rounding, grouping of Keyword Planner's monthly figure; the definition of "competition"; use other than advertising.** Not found documented on that one page (CS48, CS50, CS51).
- **The definition of vendors' difficulty or authority scores.** No page was opened.
- **Rater guidelines.** Not opened (CS27 only records the reference).

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/docs/essentials/spam-policies>: CS18, CS20–23
- <https://developers.google.com/search/docs/fundamentals/creating-helpful-content>: CS1–4, CS6–9
- <https://developers.google.com/search/docs/fundamentals/seo-starter-guide>: CS10–13, CS15–17
- <https://developers.google.com/search/docs/fundamentals/using-gen-ai-content>: CS24–25, CS27–28, CS30
- <https://developers.google.com/search/docs/monitor-debug/trends-start>: CS31, CS33–38
- <https://support.google.com/google-ads/answer/7337243>: CS48, CS50–51, CS54
- <https://support.google.com/trends/answer/4365533>: CS39–42, CS45, CS47

Pages behind the rules named above:

- <https://developers.google.com/search/blog/2021/07/search-traffic-drops>
- <https://developers.google.com/search/blog/2025/12/weekly-monthly-views-search-console>
- <https://developers.google.com/search/docs/crawling-indexing/301-redirects>
- <https://developers.google.com/search/docs/crawling-indexing/canonicalization>
- <https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls>
- <https://developers.google.com/search/docs/crawling-indexing/website-testing>
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>
- <https://developers.google.com/search/docs/ranking/ranking-systems-guide>
- <https://ipullrank.com/why-google-search-console-google-analytics-data-never-matches>
- <https://support.google.com/analytics/answer/13965727>
- <https://support.google.com/analytics/answer/15612152>
- <https://support.google.com/analytics/answer/9267568>
- <https://support.google.com/webmasters/answer/12917991>
- <https://support.google.com/webmasters/answer/17011364>
- <https://support.google.com/webmasters/answer/7042828>
- <https://support.google.com/webmasters/answer/7576553>
- <https://www.google.com/search/howsearchworks/how-search-works/ranking-results/>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
