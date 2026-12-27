> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · SEO experiments check (v1.1)

**Status: v1.1, 24 December 2026 (correction of the team checklist, step 5; database rule versions are the same; v1 activation date 24 December 2026). All three `exp-` rules are active in the database (on Codex's verdict): two in `approved_rules`, one in `experiment_rules`. The result of the agents' tests is a separate thing. For diagnosis and recommendation only. No test is to be started, stopped or changed without the owner's separate permission.**

In the rules, Google (Search documentation), NIST (one section of the statistics handbook) and vendors (SearchPilot, SEOTesting; each one is evidence only of its own method) are written separately. The **design checklist below is the team checklist**, not any publisher's requirement; in the report, call it by this name. No rule was made for it (reason in `draft-notes.md` section 3). Evidence: `page-evidence-1.md` (SE1–SE28).

## Team checklist (in order)

0. **Look up rules by ID, and check `experiment_rules` separately.** `exp-test-serving-by-setup` (official_rule), `exp-inconclusive-is-not-no-effect` (evidence_supported), `exp-published-test-is-a-hypothesis` (experiment_required). Check `experiment_rules` separately (for example `title-change-is-an-experiment` and `exp-published-test-is-a-hypothesis`); do not conclude from looking at only one list that a rule does not exist. Existing rules that go with these: `title-and-snippet-display-not-guaranteed`, `ctr-separate-traffic-hypotheses`, `gsc-clicks-and-analytics-sessions-differ`, `gsc-compare-like-periods`, `tech-redirect-type-and-chain`, `tech-canonical-is-a-signal`.
1. **First see what has been given.** A test plan, a running test, or a result? If there is only a headline ("+7%", "test fail"), that is a reason to investigate, not a decision. For whichever input is missing, **only that result** stays unknown.
2. **Design checklist (the team's; six things should be written down before the test).**
   1. **Primary metric:** one, decided before the test. Do not change the metric after seeing the result.
   2. **Measure of harm:** which metric getting worse will mean the test is counted as harmful (for example conversions or clicks).
   3. **Comparison (including baseline):** compared against what: the same pages earlier (before/after), or similar pages that stayed unchanged during the same time (control). Write the name of the type. Write the **baseline** here: the first value of the baseline metric, its time (period) and the page group. Keep whatever was not found as "missing". If the split between control and variant is not known, do not claim a control.
   4. **Duration:** how long and how it was decided. There is no number on Google's page (SE7); do not apply any vendor's sample size or duration to everyone. Google's "a few days … several months … a few weeks" (SE20) is in the context of a large drop; do not make it the required duration of an experiment.
   5. **Other changes:** what else changed in that period: seasonality and changing interest (Google calls these "external influences", SE19), the list of causes on Google's traffic drops page (SE17; this is only a **list of things to check**, not evidence of any cause), and the site's own other releases. If there are several changes at the same time, do not give credit to any one of them.
   6. **Rollback condition:** at which result the change will be reverted, written in advance.
   - Write any missing point as "missing"; do not pass or fail the plan. Metric, exposure (crawl and display) and rollback are points of the team checklist, not any publisher's requirement.
3. **Then, where applicable, check crawl and actual display separately.**
   - **Crawl:** were the changed pages crawled again? Do not give any number for how long it takes (there is no number for a test on the checked pages).
   - **Display** (things like title and description that Google itself decides to show): was the variant really shown? Check with `title-and-snippet-display-not-guaranteed`.
   - **If display is not known**, report the metric that was obtained and **keep the cause open**; do not write "the change did it" or "no effect".
   - Google's traffic drops page describes "impressions the same, clicks lower" as a separate case and points towards title and snippet (SE18). For the separate hypotheses of position, query set and CTR, `ctr-separate-traffic-hypotheses`; do not write them again here.
4. **How the test is being served** (`exp-test-serving-by-setup`). First the name of the set-up: A one URL; B separate variant URLs; C redirect. Record deliberately different treatment of the bot and an ordinary user split **separately**. Google's cloaking verdict only when it is proven that Googlebot and humans get **different URL sets**; if only a difference of version or treatment is known and the URLs are not given, write it as a **risk**, do not call it "safe", do not endorse the plan, and ask for the URLs and versions that both receive. A browser that does not accept cookies and deliberately giving the bot a different URL are two different things. Even when the set-up is not known, give the result for what is known; only the missing thing is unknown. The 302 condition only for a redirect test; canonical and noindex only for separate variant URLs. Ending and clean-up in every set-up.
5. **Reading the result** (`exp-inconclusive-is-not-no-effect`). **Write two separate parts:** (a) the report's own record: label, estimate, interval, level and method as they are in the report; (b) the team's reading. If method or level is missing, the reported label and estimate stand, and write "independent statistical confirmation: unknown". Do not decide the test's method, the null or "there was too little data" from the label "inconclusive" alone; on NIST's page, lack of data is one possibility. A decision that the effect is zero, safe or harmful does not follow from this. Overall and subgroup separately, each line only with its own given label (a level for which the report gave no verdict is "not given", not "fail"); credible and confidence interval separately; if the method is not found, the report's label as it is. If the tag and the label in the text differ, record both, verdict HOLD. The vendor's interpretation of the p-value stays with that vendor; do not make from it a probability of any change succeeding or a required 95% condition.
   - **The chance of at least one false positive (team checklist).** When the number of tests, the segments decided in advance, the levels, the method and their dependence on each other are not clear from the report, keep this chance **unknown**. In answer to this report, do not give a made-up probability, range, formula or table. Keep the given labels only at their own level.
6. **Someone else's published test** (`exp-published-test-is-a-hypothesis`; only in `experiment_rules`). A published number is not a forecast; write it as "according to the supplied account, on the site where the test was run" (the publisher and the site tested can be different). Do not open any external link. Two write-ups are one test **only when** both are of that same test; two publishers can also repeat one test. A retest can be a separately identified run; do not decide its independence yourself. If the count of tests is not known, "unknown". If a recommendation conflicts with an approved instruction or a condition of private access, first stop and say so; a published test does not give permission for any wrong or unauthorised work. Title and snippet belong to `title-change-is-an-experiment`. Changes like internal links, structured data, content blocks belong here.
7. **Report.** With every result, the name of the source type (Google / NIST / vendor's own statement / team checklist), what was not given, and the decision is the owner's. Recommendation only.

## Vendors' method wording (reference only, not a requirement)

- SearchPilot says in its post: a change on one page is a "single-case experiment" that cannot account for external factors (SE22); before/after "doesn't consider" external factors (SE23); its own method is a randomised split of pages, control and variant (SE24). This is one vendor's own statement, and that vendor sells this very software.
- SEOTesting describes its tool's p-value as "lower = more confidence, higher = less confidence", without any threshold (SE26, SE27, SE28).
- Google's testing page describes a test as between users and is silent on splitting pages (SE9, SE10). Do not treat any one as confirming or refuting another.

## What stays unknown

- **Any number for test duration.** Not on Google's page (SE7); no threshold for "unnecessarily long" either (SE8).
- **Sample size, control group, significance.** Google's testing page gives no design guidance (SE1, SE10). The checked NIST page only points to the chapter (SE16).
- **Significance level (95%, 0.05).** No number on the checked NIST page (SE15); none in SEOTesting's article either (SE28). NIST's "Chapter 1" was not opened.
- **Definition of credible and confidence interval, default level, definition of "inconclusive".** SearchPilot's two related pages were not opened (SE25).
- **How long to wait after a change.** Google's "a few days … several months … a few weeks" is in the context of a large drop, not for a test (SE20). The SEO Starter Guide was not opened in this round.
- **Whether "one change at a time" is Google's guidance or not.** Not found on the traffic drops page (SE21); the Starter Guide was not opened. Point 5 of the checklist is the team's.
- **What Googlebot sees in a variation applied by JavaScript.** Not written on the testing page (SE3).
- **Results of published case studies** (wins, losses, contradictory pairs). No case study page was opened in this round; the Phase 2 numbers were not checked again.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/docs/crawling-indexing/website-testing>: SE1, SE3, SE7–10
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>: SE17–21
- <https://support.seotesting.com/en/article/interpreting-your-test-results-h76zao>: SE26–28
- <https://www.itl.nist.gov/div898/handbook/prc/section1/prc13.htm>: SE15–16
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>: SE22–25

Pages behind the rules named above:

- <https://developers.google.com/crawling/docs/troubleshooting/http-status-codes>
- <https://developers.google.com/search/blog/2021/07/search-traffic-drops>
- <https://developers.google.com/search/blog/2021/09/more-info-about-titles>
- <https://developers.google.com/search/blog/2025/12/weekly-monthly-views-search-console>
- <https://developers.google.com/search/docs/appearance/snippet>
- <https://developers.google.com/search/docs/crawling-indexing/301-redirects>
- <https://developers.google.com/search/docs/crawling-indexing/canonicalization>
- <https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls>
- <https://developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes>
- <https://ipullrank.com/why-google-search-console-google-analytics-data-never-matches>
- <https://support.seotesting.com/en/article/interpreting-your-test-results-h76zao/>
- <https://www.searchpilot.com/resources/blog/8-crucial-steps-to-running-seo-experiments-that-drive-organic-growth>
- <https://www.searchpilot.com/resources/case-studies/seo-split-test-lessons-removing-numbers-from-article-titles>
- <https://www.searchpilot.com/resources/case-studies/the-best-title-tag-experiment>
