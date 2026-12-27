> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Search intent check (v1, English)

**Status: v1, 24 December 2026 (date of activation). Both `intent-` rules are active in `approved_rules` in the database (on Codex's verdict). The result of the agents' tests is a separate matter. For diagnosis only. No change to a page without the owner's separate permission.**

**English translation of an internal file v1. File names below refer to that folder.**

The items below are the **team's checklist**, not Google's requirements; use that same name in the report. Evidence: `page-evidence-1.md` (SI1–SI18). Only two pages were opened: Google's "How Search Works" ranking-results page (an explanation for the general public, not Search Central documentation; update date not known) and "Creating helpful, reliable, people-first content".

## Team checklist (in order)

0. **Look the rules up by ID.** `intent-record-query-purposes-as-inference` and `intent-page-task-fit-apart-from-volume` (both platform `search`, active). Do not apply a single filter and conclude that a rule does not exist. Look at `experiment_rules` separately. For impressions, the existing `gsc-impressions-are-not-demand`.
1. **First see what was supplied.** If it is only a keyword, a tool's label, volume or impressions, it is a **reason to check**, not a decision. When an input is missing, **only that one result** stays unknown; give the other results.
2. **Record of the intent, D1** (`intent-record-query-purposes-as-inference`).
   - Google's page establishes only that Google tries to understand the purpose of a query. The record below, the treatment of a tool's label, several possible purposes and "unknown" are the **team's reading**.
   - Write: the query as supplied, market, language, date, the possible purposes (more than one is common), and the basis of each purpose: from the wording only / result page supplied / the site's own data supplied.
   - Result: one possible purpose, **mixed**, or **unknown**. All three are acceptable.
   - Write a tool's label separately under the name "tool label". Do not call a tool's four categories Google's mandatory system; do not say "Google does not classify" either. No names of types were found on the page checked (only "local intent"); that is a gap in one page.
   - Do not apply the examples for freshness (current news, sports scores, company earnings, stories of the moment) to every query.
   - Do not estimate conversion, difficulty or ranking from a label. Do not connect the "30% of searches" sentence to any named system, to BERT or to the correctness of a label.
3. **Task fit, D3** (`intent-page-task-fit-apart-from-volume`).
   - **First settle which task the fit is checked against.** If the user stated the task clearly, check against that, even if no query was supplied. Otherwise take the record from step 2: if it is **mixed**, check the fit for each supplied possible purpose separately (each purpose its own result); if it is **unknown**, or a purpose has no basis at all (only a tool's label, with both query and task missing), keep the fit unknown and ask for the actual query or task. Do not choose a purpose yourself and give a verdict on it.
   - Write three things **separately**: (a) the user's task, (b) where the **content** of the supplied page answers it, (c) what is missing. No decision from the title or URL.
   - The team is applying Google's self-assessment questions: does the reader leave having learned enough for the purpose; will they feel the need to search again. The "search again" question is for **content review**; do not turn it into a visitor's measured behaviour, an analytics metric or a ranking signal.
   - Fit: full / partial / other task / unknown.
   - **Three separate lines:** search volume (a tool's estimate), GSC impressions (how often the site was shown), task fit. With each figure its own period; do not apply the period of one to another. Do not make one evidence for another. "Volume alone does not settle fit" is the **team's caution**; do not say "Google says to ignore volume": the page checked does not mention volume.
   - No guarantee of ranking, traffic or conversion.
4. **Claims about behaviour, D4 (caution; not a rule, only `misconceptions.jsonl`).**
   - Keep two points apart. (1) Google's own words (public explainer, SI5): aggregated and anonymized interaction data is used to assess relevance. (2) A separate silence (SI6): the page names no particular interaction or metric, no system and no weight.
   - A GA4 bounce rate, or one person going back to the results, does not prove the reason for a ranking. Do not make the complete denial either ("Google does not look at behaviour at all").
   - Do not make a rule out of one quick return or a particular ranking weight. Do not turn a second-hand statement from 2018 into current evidence. Feedback from raters (SI7, SI15) is a separate subject.
   - What is useful is step 3: whether the page completes the reader's task.
5. **What is not settled here.** One page or several for query variants, two URLs showing for one query, merge / split / redirect: the **Cannibalization** topic (HOLD). No proposal from similar words or the impressions of two URLs alone.
6. **Report.** With every result: the publisher (Google's explainer or Google Search documentation), what was not supplied, and what is the "team's reading", under that same name. Proposals only; no edits.

## What stays unknown

- **Google's own system of intent types.** No names were found on the two pages checked (SI4, SI13). Silence is not a decision, in either direction.
- **Rater guidelines: Needs Met, Page Quality, queries with several meanings.** The documents were not opened; two PDF links are only recorded (SI15), and the pages do not state edition or section. HOLD until the "Search Quality Evaluator Guidelines" link is checked in the next round.
- **Which interactions Google uses and how.** Not stated (SI5, SI6).
- **How Google measures the self-assessment questions.** Not found (SI10, SI11).
- **Intent changing over time.** No sentence was found (SI8); there are only a few examples of freshness.
- **The system behind "over 30% of searches".** The page does not name it (SI3).
- **Ranking systems guide, SEO starter guide, Google Ads API page, Pew.** Not opened (SI17, SI18); neither yes nor no follows from them.

## Published source pages

SI17 and SI18 record pages excluded from this review. They supply no evidence.

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/docs/fundamentals/creating-helpful-content>: SI10–11, SI13, SI15
- <https://developers.google.com/search/docs/ranking/ranking-systems-guide>: SI17
- <https://www.google.com/search/howsearchworks/how-search-works/ranking-results>: SI1, SI3–8
- <https://www.pewresearch.org/short-reads/2025/07/22/google-users-are-less-likely-to-click-on-links-when-an-ai-summary-appears-in-the-results>: SI18

Pages behind the rules named above:

- <https://ahrefs.com/seo/glossary/short-tail-keywords>
- <https://www.google.com/search/howsearchworks/how-search-works/ranking-results/>
