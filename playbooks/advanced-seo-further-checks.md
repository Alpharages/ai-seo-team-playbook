> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Advanced SEO, six later rows: place names in titles, links and reviews, rating displays, video view figures, search engine shares (v1, draft)

**Status: v1 team checklist, reuse-only, adds no rule of its own. Draft, 27 December 2026, English. It relies on rules that belong to other topics, each looked up by ID when its trigger is met (step 0). The playbook gives steps of analysis, record and report only. The agent edits, publishes and submits nothing, opens no website, tool or report account, asks nobody for a review, and runs no test. Each of those is the owner's own act, by the owner's separate permission.**

The steps are the **team checklist**, not requirements of Google; call them by that name. Three kinds of statement are kept apart everywhere:
- **publisher statement**: a passage in an evidence file, cited by its locator, limited to its own wording, conditions, page and date;
- **team procedure** or **team judgement**: this team's method or reading; no publisher prescribes it;
- **unresolved**: not read, not found, not supplied or not decided.

**Three states that never stand for one another:** *unknown* (not supplied or not checked); *zero or absent* (looked at, and there is none); *not stated on this page* (a page was read and its text has no such sentence). The last is a silence of one page version. It is neither a permission nor a ban, and no proof that something has no effect.

**RVS, LOC, P, CS and VID codes are evidence-file locators, not database points.** Cite a code with its publisher, page and date, and never report it as looked up. The files are listed under Sources. "Phase 2" means an earlier checked record of this team, weaker than a page reading; name it as that.

**Three separate sections: L3 (local levers), V3 (a video view figure), R2 (engine shares).** A case normally touches one. Nothing found in one section is evidence for another.

**Boundaries.** On-page SEO owns title wording. SEO experiments owns test design. Technical SEO owns markup fields. GSC owns the reading of Search Console figures and site verification. Content strategy owns the choice of topics.

## Evidence and its limits (these travel with every use)

**E1**: Google Search documentation, "Review snippet (Review, AggregateRating) structured data" (RVS1 to RVS60), last updated 2026-09-08 UTC. **E2**: Google Business Profile Help on local ranking (LOC69 to LOC100), **no date shown**. Both checked 27 December 2026 and **read signed in**. Article text only: linked pages, the image on E1 and the video on E2 were not read. **E3**: Google's title-link page (P32 to P35), last updated 2025-12-10, checked 24 December 2026. One publisher: several pages are not several confirmations.

### For L3 · page titles (E3)
- P32 lists nine sources of a title link, among them "Content in <title> elements", "Main visual title shown on the page" and "Heading elements, such as <h1> elements". So the title shown can differ from the title written.
- P34: "Write descriptive and concise text for your <title> elements."
- P35: a sentence on ranking was not found on E3. Whether a place name in a title changes a position is **unverified**.
- What the Business Profile guidelines say about place words concerns the **name of a listing**. It is not carried over to a page title.

### For L3 · links, reviews, ratings, cadence, replies (E2)

| Item | Passage | Strength |
|---|---|---|
| Links | LOC83: "This factor’s also based on info like how many websites link to your business" | description, under the heading "Prominence" |
| Number of reviews | LOC84: "and how many reviews you have." (the same sentence) | description |
| Number and rating | LOC85: "More reviews and positive ratings can help your business’s local ranking." | possibility; no star value, average or score (LOC88) |
| Cadence, recency, minimum, threshold | LOC89: **not stated on this page** | silence |
| Replies | LOC87: "Positive reviews and helpful replies can help your business stand out." | possibility; no ranking wording (LOC90) |

- LOC93: "Local results are mainly based on relevance, distance, and popularity." LOC96: no weight and no order of importance is given. LOC95: the list is called neither complete nor incomplete. LOC86: no further source of prominence is named.
- LOC94: "There's no way to request or pay for a better local ranking on Google." Details of the algorithm are kept confidential.
- Phase 2 (n143, n592): a survey of experts collects opinions; it cannot establish Google's weights. One local result cannot separate review cadence from distance and relevance.

### For L3 · ratings on a page and in markup (E1)

**All of this concerns review markup and the review snippet.** It is not a rule book for every sentence of praise on a website.

- **For whom.** RVS8 allows [in our words: local business markup is allowed only on sites that collect reviews of other local businesses; the self-serving review guidelines apply]; RVS9 has the matching note for "Organization". The type lists on E1 differ from one another (RVS8 and RVS9 against RVS11 and RVS12); that stays unresolved.
- **Control.** RVS15 opens extra guidelines: [in our words: extra guidelines must be followed when the review snippet concerns a local business or an organization]. RVS16: "If the entity that's being reviewed controls the reviews about itself," [in our words: such pages, when marked up as LocalBusiness or another Organization type, cannot get the star review feature] The limit is to these types and to the star feature. "Controls" is not defined.
- **Widget.** RVS17 is an **example** of the above: a review about entity A on the website of entity A, "either directly in their structured data or through an embedded third-party widget". Who hosts a widget does not by itself settle who controls the reviews.
- **Source.** RVS20, within the scope of RVS15: "Ratings must be sourced directly from users." RVS21, same scope: "Don't rely on human editors to create, curate, or compile ratings information for local businesses." RVS23, for every type: "Don't aggregate reviews or ratings from other websites." The word "platform" does not occur (RVS24).
- **Visible to the reader.** RVS30: "Make sure the review content you mark up are readily available to users from the marked-up page." RVS33: "If you use AggregateRating, users should be able to see that aggregate rating on the page." **A place on the screen is not stated** (RVS36).
- **Honesty.** RVS25: "Don't include fake or undisclosed incentivized reviews on your page or in your structured data markup."
- **Combined rating.** RVS42 and RVS43: "At least one of ratingCount or reviewCount is required." ratingCount: "The total number of ratings for the item on your site." reviewCount: "the number of people who provided a review with or without an accompanying rating." RVS44 and RVS45, for a numeric rating in AggregateRating markup: 1 to 5 is assumed unless another scale is given; a fraction or a percentage carries its own scale. This says nothing about the scale of a claim shown as plain text.
- **Display.** RVS4: "we may show a rich snippet". RVS48: the guidelines must be followed "to be eligible to appear as a rich result." RVS50: "Google does not guarantee that features that consume structured data will show up in search results." RVS52: finding and crawling a page "may take several days"; that is no date for stars.
- **Validator.** RVS56: [in our words: the cause may not be syntax, in which case the Rich Results Test will not find it] A valid test result is not eligibility.
- **Consequence.** RVS54: "Google may take manual action". RVS55: after such an action the markup is ignored, "although the page can still appear in Google Search results". Possible is not observed.
- **Not stated on E1:** an effect on ranking, clicks or traffic (RVS59); a penalty or another consequence (RVS60).
- Phase 2 (n144): showing a rating high on a page is a design hypothesis; the research behind it did not isolate the place on the screen.

### For V3 · views and searches
- **Phase 2 record of a speaker's method (n1373):** take the top 100 videos for a query, work out views per month for each, use the median. The record does not settle whether "per month" means the whole life of a video or one recent month. The method was not validated against YouTube search volume or against results. Views come from all YouTube surfaces, not only search.
- A median is the middle value. It reduces the pull of extreme values; it takes no video out of the set.
- Searches, two Google sources. CS31: Trends uses "a random sample of aggregated, anonymized, and categorized Google and YouTube searches." Its values are relative, not counts (CS39, CS40). CS49: Keyword Planner shows "estimates on the number of searches a keyword gets each month", for Google Ads.
- YouTube's page on its search (VID73, VID76) mentions no other surface and no view count as a measure.

### For R2 · engine shares
- **Phase 2 record (n1419), a dated estimate:** StatCounter, November 2026. China: Baidu 48.92%, Bing 20.37%, a difference of 28.55 percentage points and a ratio of 2.40. Russia: Yandex 69.58%, Google 29.04%, a difference of 40.54 points. The tracker counts page views on websites that carry its code. This is not the market today, and it does not count people, customers or sales.

**What none of this allows:** weights, a review quota, a size of effect, promised stars or a date for them, a forecast from another site's result, a number of searchers from views, or a number of buyers from a share.

## Team checklist

0. **Look up rules by ID.** Each rule named below belongs to another topic. Look up a named rule by its ID in both views before using it, and use the version found there. The lookup uses only `public.approved_rules` and `public.experiment_rules`, selecting rows by `rule_id`; their fields are `rule_id`, `version`, `tier`, `scope`, `what`, `conditions`, `when_not`, `exceptions`, `steps`, `metric`, `fallback`, `valid_from`, `valid_to`, `supersedes`, `point_ids`, `evidence`; no catalogue, `information_schema`, column metadata or other table; no local command. **A rule applies only when a fact the case supplies meets its conditions; name that fact and the condition.** If it is uncertain whether a rule applies, look it up and check the conditions returned. There is no need to fetch every rule named here. **When a step of an applied rule names another rule by its ID, that ID must be looked up too, and its own conditions are then checked: being named does not mean that its conditions are met.** If the step names it only for a stated situation, look it up only when the case supplies that situation. One check of an ID in both views serves every step and rule that names it. **For each ID that is looked up, give each view's result before the rule is used or rejected:** found (with its version), empty result, or failure. An empty result means that the lookup ran and that view does not hold the ID; a failure means that the view's content is unknown. A rule found in one view and absent from the other is normal. **Each rule gets one state, and states are never substituted for one another:** applied (view and version named) · "trigger not met: not looked up" (never for an ID whose lookup a step of an applied rule requires) · "looked up in both views: conditions not met, not applied" (name the condition that failed) · "missing ID" (the lookup ran and neither view has it) · "lookup failure" (the lookup could not run or returned an error). A failed lookup deletes no step and never stands in for rule evidence. **A rule's fallback guides the answer only within that rule's scope. It does not add a trigger, and using its words does not make the rule applied.** Never write "not looked up" for a rule that was checked, and report no lookup or tool activity that was not run. Whatever the case supplies is kept as supplied. **Tool limits.** Query one `rule_id` at a time in both permitted views. Select only the fields needed. If output is too large, narrow the fields and query again. Never open saved results or use a local command, shell, interpreter or version check. If the permitted queries cannot supply the evidence, report the limitation and stop that check. Use only the supplied case facts for calendar claims.

1. **What is on file (all sections).** Say which section the question belongs to. List what is supplied, each item with its source and date, and who says it. A statement of the owner is a supplied statement; mark it unverified where the answer rests on it. Fill no missing field from habit.

### Section L3 · Local levers

2. **A place name in a page title.**
   2.1 A tool's flag is that tool's verdict. Ask what it checks. No accepted passage requires a place name in a title.
   2.2 Decide by page: does the place help the reader to see what the page offers and for whom? Record four lines: title in the HTML; title shown in results; main heading; place named in the visible text.
   2.3 **Adding** a missing place name and **moving** one that is there are two different changes. A result about one is not a result about the other.
   2.4 A result from another site is a report about that site. It gives no uplift for this one: team procedure. (`exp-published-test-is-a-hypothesis` excludes title and snippet changes.)
   2.5 No change to many titles at once on a flag alone (team practice).
   **On-trigger rule `title-and-snippet-display-not-guaranteed`**: trigger: a title or meta description change is being considered. That alone is enough. Its first step is a search; the agent runs none. Use a supplied capture within its own query, place, device and date, or write "displayed text unverified".
   **On-trigger rule `title-change-is-an-experiment`** (`experiment_rules`): three conditions, **read together**: on matched queries, device and country at comparable position a CTR difference remains; the query mix is stable across the periods, or its effect has been separated; the displayed title or snippet is a plausible mismatch with the query intent. Name the supplied fact for each. One missing: not applied.

3. **Search Console figures for a page.** Look up each of these when its own condition is met:
   - `ctr-separate-traffic-hypotheses`: a page's clicks are lower than expected or have changed.
   - `gsc-ctr-same-aggregation-level`: clicks and impressions are available for the same page, date range and aggregation level.
   - `gsc-average-position-is-a-mix`: an average position from Search Console is quoted.
   - `gsc-compare-like-periods`: at least one earlier comparable period exists for the page.
   Work out CTR for each period, then the change in percentage points and, apart from it, in per cent. **The observed change and its cause are two lines.** A mismatch between the shown title and the query supports testing a clearer wording; it does not name the wording that will win. Do not infer a brand share, a total of query rows or demand from one query.

4. **Links, reviews, ratings, cadence, replies.**
   4.1 Give each its own line with its own strength from the table. One does not replace another.
   4.2 A percentage from a survey: who was asked, how many, what the percentage counts. It describes answers.
   4.3 A schedule, a minimum or a reply time: look for a passage. None found: "not stated on this page (E2, article text)". The claim stays unverified, and so does its opposite.
   4.4 A competitor's place: without query, search point, date and capture nothing is recorded, and one observation gives no cause.
   4.5 Asking real customers for honest reviews and answering them can be worth doing for readers (team judgement). Give it no position as its purpose and no quota.

5. **A rating shown to visitors.** First ask whether markup is part of the question. If it is not, E1 decides nothing about the display.
   5.1 For each source: who collected it, scale, period, count, average, whether it counts ratings, reviews or people, and who can select or delete entries.
   5.2 Before figures are combined: same scale, same thing rated, overlaps between the sources, the method. A weighted mean needs the rating count of each source and comparable underlying values; rounded averages may give only an estimate. A combined average cannot be checked from the result alone.
   5.3 The number stands with the unit that was counted. Entries are not different people until that is shown.
   5.4 Correct arithmetic verifies the calculation only. The sources, selection, comparable scales and distinct guest count still need evidence. Any effect on bookings remains a hypothesis.
   5.5 Rules of an outside platform for reusing its ratings, and consumer law, were not read: "to check".

6. **Review markup and stars.** Five separate lines, none filling another:
   (a) *who and what is reviewed*, and which type the markup names;
   (b) *control*: who chooses, edits or removes what appears; the case fact, then the team's assessment against RVS16;
   (c) *source*: the site's own users, or figures taken from another website (RVS20, RVS23);
   (d) *page and fields*: what a visitor sees (RVS30, RVS33), and the count field (RVS42, RVS43). Not verified without the markup and the page;
   (e) *display*: eligible, shown, and when. No date and no promise.
   If (b) or (c) speaks against the markup, the proposal is to hold it. Changing only the name of the type is no solution to offer: for other types E1 has no sentence on control (RVS19). A manual action is reported only when one is supplied.

### Section V3 · A view figure as demand

7. **Views per month for selected videos.**
   7.1 Record: topic or query; how the videos were chosen and how many; date, country, language; unit; what "per month" divides by; surfaces included. Rename a column whose title says something else.
   7.2 Work out median and mean over **all** supplied values and say which is which. An extreme value stays in the set; name what is known about it, such as the age of the video.
   7.3 Views are not searches, and neither is a number of people. No figure of searchers follows.
   7.4 Compare the selection with the speaker's method (n1373) and name the difference. Neither is validated as a forecast.
   7.5 The choice between topics goes to step 9.

### Section R2 · Engine shares

8. **A share of search engines.**
   8.1 Record: tracker, country, period, devices, what is counted, date read. The data period and the date of the question are two lines. A past month is not "now".
   8.2 Say each comparison in its own unit: **percentage points**, **per cent of the smaller share**, **ratio**. Never use one name for another.
   8.3 The remaining shares are part of the table. Being first is not being the only one, and a share under half is not a majority.
   8.4 A share of page views counts neither buyers nor this owner's visitors.
   8.5 Which engine comes first goes to step 9. The owner decides on a market with current figures and their own data. No rule turns a share into a market choice.

### All sections

9. **A choice of what comes first.**
   **On-trigger rule `content-priority-inputs-kept-apart`**: trigger, any one is enough: topics, keywords, briefs or pages are being ranked, scheduled or chosen between; **or** a figure from a tool (search volume, a Trends value, keyword difficulty, an authority score, CPC, competition, an advertising forecast) is offered as the reason for an order of work, or as a prediction of ranking, traffic or revenue; **or** someone asks what a Trends value or a Keyword Planner figure means for planning content. Team reading: a tracker's share that is offered as the reason to prepare for one search engine first falls under the second; say in one line that the rule's examples do not name such a share.
   Three separate rows: **goal**, **audience**, **measure of success**, each "supplied" with its wording or "not supplied". Then for each candidate: task fit and existing coverage, each on its own line, or unknown. Then each figure with tool, metric, unit, market, period, filters and date. For an unidentified vendor score write "definition not checked in Phase 3". An order needs the goal **and** evidence for choosing; one figure alone is not enough. Otherwise: "business priority: unknown", with what is missing.
   `intent-page-task-fit-apart-from-volume` has its own conditions: a page's content **and** a query or task, with the question whether they fit; or a target chosen or defended on search volume or Search Console impressions. No step above requires it by ID.

10. **A supplied claim for a report.** **On-trigger rule `ir-observed-stage-recorded-apart`**, when a screenshot, log line, tool report or analytics figure is offered as proof that a search engine or AI product crawled, indexed, retrieved, ranked, used, cited or sent visits to a page; or someone asks why a page was or was not cited or shown in an answer; or a statement of that kind is to go into a report. **The report trigger needs a claim that the case itself supplies and intends for a report. Your own answer, the headings of this checklist and any example wording you offer never create it.**

11. **Answer format.** First the direct answer to the question asked. Then the section that the case reaches, step by step; the other two sections get one short line together. Say what was supplied and what was not, and what is unknown. Label team judgement as such. For each on-trigger rule give one state, and for each ID that was looked up give each view's result (step 0). State how many IDs were checked, how many rules were applied and how many were looked up and not applied; every check that was run is in these counts. Zero is a correct count when no trigger is met. Rules whose triggers are plainly not met, and whose lookup no step of an applied rule requires, may share one truthful line. End with one bounded next step and whose approval it needs. A proposal only.

## Trigger summary (the one table of reused rules)

| When the case shows | Step | Rule looked up |
|---|---|---|
| A title or meta description change being considered | 2 | `title-and-snippet-display-not-guaranteed` |
| All three: a CTR difference left on matched queries, device and country at comparable position; a stable or separated query mix; a displayed title or snippet that plausibly mismatches the intent | 2 | `title-change-is-an-experiment` |
| Search Console figures for a page | 3 | the four rules of step 3, each on its own condition |
| Topics, keywords, briefs or pages being ranked, scheduled or chosen between; or a tool's figure as the reason for an order of work or as a prediction; or a question what a Trends or Keyword Planner figure means for planning content | 9 | `content-priority-inputs-kept-apart` |
| An artefact offered as proof of a stage; a question why a page was or was not cited or shown in an answer; or a supplied statement of a stage meant for a report | 10 | `ir-observed-stage-recorded-apart` |
| A change **other than** a title or snippet change, **and** a published test, a case study or "studies show" as the reason | — | `exp-published-test-is-a-hypothesis` |
| None of the above | — | none: say so |

Any other rule is looked up under its own topic when a supplied fact meets its conditions. No live rule covers links and reviews as local signals, rating displays, review markup or engine shares; those steps are team procedure.

## What stays unknown
- Whether a place name in a title, or the cadence of reviews, affects a position (P35, LOC89), and how links, reviews and ratings are weighed (LOC96).
- How "controls" is defined (RVS16), why the type lists on E1 differ, and what its linked guidelines say.
- What a signed-out reader of E1 and E2 sees.
- Whether views per month of selected videos predict searches or results.
- Engine shares after the months named, and how far a tracker's websites resemble one owner's market.

## Sources

| Code | Publisher and page | Page date as shown | Read | File |
|---|---|---|---|---|
| RVS1 to RVS60 (E1) | Google Search documentation, review snippet (`developers.google.com/search/docs/appearance/structured-data/review-snippet`) | 2026-09-08 | 2026-12-27 | `advanced-seo/later-rows/page-evidence-1.md` |
| LOC69 to LOC100 (E2) | Google Business Profile Help (`support.google.com/business/answer/7091`) | none shown | 2026-12-27 | `advanced-seo/local/page-evidence-1.md` |
| P32 to P35 (E3) | Google Search documentation, title links (`developers.google.com/search/docs/appearance/title-link`) | 2025-12-10 | 2026-12-24 | `on-page/page-evidence-1.md` |
| CS31, CS39, CS40, CS49 | Google: Trends documentation, Trends FAQ, Keyword Planner Help | in the file | in the file | `content-strategy/page-evidence-1.md` |
| VID73, VID76 | YouTube Help on YouTube search (`support.google.com/youtube/answer/16090438`) | none shown | 2026-12-27 | `advanced-seo/video/page-evidence-1.md` |

The writer of this file did not check the database. Rule wording was compared with a snapshot of the live rules supplied by the coordinator. Resolve the applicable version and view at use time; step 0 applies.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/docs/appearance/structured-data/review-snippet>: RVS1, RVS4, RVS8–9, RVS11–12, RVS15–17, RVS19–21, RVS23–25, RVS30, RVS33, RVS36, RVS42–45, RVS48, RVS50, RVS52, RVS54–56, RVS59–60
- <https://developers.google.com/search/docs/monitor-debug/trends-start>: CS31
- <https://support.google.com/business/answer/7091>: LOC69, LOC83–90, LOC93–96, LOC100
- <https://support.google.com/google-ads/answer/7337243>: CS49
- <https://support.google.com/trends/answer/4365533>: CS39–40
- <https://support.google.com/youtube/answer/16090438>: VID73, VID76

Pages behind the rules named above:

- <https://developers.google.com/search/blog/2021/07/search-traffic-drops>
- <https://developers.google.com/search/blog/2021/09/more-info-about-titles>
- <https://developers.google.com/search/blog/2025/12/weekly-monthly-views-search-console>
- <https://developers.google.com/search/docs/appearance/snippet>
- <https://developers.google.com/search/docs/crawling-indexing/website-testing>
- <https://developers.google.com/search/docs/fundamentals/creating-helpful-content>
- <https://developers.google.com/search/docs/fundamentals/gen-ai-attribution-factuality>
- <https://developers.google.com/search/docs/fundamentals/how-search-works>
- <https://developers.google.com/search/docs/monitor-debug/bubble-chart-analysis>
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>
- <https://docs.perplexity.ai/docs/resources/perplexity-crawlers>
- <https://help.openai.com/en/articles/9237897-searching-the-web-with-chatgpt>
- <https://support.google.com/webmasters/answer/12917991>
- <https://support.google.com/webmasters/answer/17010961>
- <https://support.google.com/webmasters/answer/17011364>
- <https://support.google.com/webmasters/answer/7042828>
- <https://support.google.com/webmasters/answer/7576553>
- <https://www.searchpilot.com/resources/blog/8-crucial-steps-to-running-seo-experiments-that-drive-organic-growth>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
- <https://www.searchpilot.com/resources/case-studies/seo-split-test-lessons-removing-numbers-from-article-titles>
- <https://www.searchpilot.com/resources/case-studies/the-best-title-tag-experiment>
