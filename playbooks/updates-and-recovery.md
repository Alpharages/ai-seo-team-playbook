> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Updates and recovery: event record, comparison, observation record, recovery work (v1.1)

**Status: v1.1, 25 December 2026, English. One rule of this topic, `updates-observation-record-apart-from-attribution` (v1, `evidence_supported`, platform `search`), is active in the database's `approved_rules` since 25 December 2026 (on Codex's verdict). The result of the agent tests is not yet recorded here. Steps 1, 2 and 4 are checklist and reuse; they add no rule. This playbook gives steps of analysis and record only. It decides no edit, deletion, redirect, noindex, disavow, review request, feedback submission or spam report; every such thing is the owner's own act, by the owner's separate permission. No agent submits anything or edits a site.**

The things below are the **team checklist**, not Google's requirements; in a report, call them by that name. Where a line rests on a Google page it says "Google's page" and gives the finding code; everything else is the team's method.

Evidence: `page-evidence-1.md` (UR1–UR101; Google's own pages only: the Search Status Dashboard history and summary pages and three of its entry pages, the core updates page, the Manual actions report Help page, the page on submitting feedback about ranking changes, the site-move page, and three blog posts). Limits that travel with every use of that evidence:
- **Signed-in browser.** The pages were read in a browser that already held a Google session; a signed-out read was not tested.
- **Manual actions Help page: visible text only.** Its 16 collapsed items under "List of manual actions" were not read and the list was not copied. Nothing is said about what they state.
- **Site-move page: read by located keywords.** Its silences cover only the search words the evidence file lists.
- **Not opened:** the spam policies page (finding CS23 of Content strategy is reused for its opening part; its link spam section and any review link are not checked); the Help article that Google's feedback page and site reputation post link under "reconsideration request" (a recorded pointer only); the dashboard's FAQ page; the entry pages of the June 2024 spam update and the December 2022 link spam update; any private report.
- A silence finding covers only what it says it covers. "Not found documented" below always means: not found on the page that was read, within those limits.

"Recovery" is used here only as the owner's word for traffic returning. On Google's core updates page the words "recover" and "rebound" were **not found documented** (UR43).

## Team checklist (in order)

0. **Look up rules by ID.** Look up each step's rule by its ID in both `approved_rules` and `experiment_rules`. **The lookup uses only these two views, `public.approved_rules` and `public.experiment_rules`, selecting rows by `rule_id`. Both have the same fields: `rule_id`, `version`, `tier`, `scope`, `what`, `conditions`, `when_not`, `exceptions`, `steps`, `metric`, `fallback`, `valid_from`, `valid_to`, `supersedes`, `point_ids`, `evidence`.** Do not query the database catalogue, `information_schema`, column or other metadata, or any other table, and run no local command; the field list here is all that is needed. If a lookup fails, report the failure and go on without it. Report any ID that is not found as a "missing ID" and do not take this file's wording in place of the rule. `updates-observation-record-apart-from-attribution` is expected at version 1 in `approved_rules`; check both views. If that row is unexpectedly absent, report it as a missing row; if the lookup itself could not be run or failed, report that separately as a lookup failure. In either case do not take this file's wording in place of the rule.

1. **D1 · Event record (team checklist; no rule)**
   - **One line per event, each field "not given" when missing:** kind (announced rollout / incident / policy date / site release / third-party reading / change in what results show or in another engine); source and who published it; **event start**; **projected length, in the source's own words**; **actual completion as logged; "unknown / completion unconfirmed" when none is shown; "ongoing as of [time]" only when a dated notice says so explicitly**; for an incident, its **resolution**; the **time of each notice**, kept apart from the event's own times; time zone as the source gives it; product (Web Search, Discover, other); market and language where the source limits them.
   - **Documented (Google's dashboard pages).** The Ranking history page calls its entries "incidents" (UR1) and shows three fields per entry: Summary, Date, Duration (UR2). An entry's own page shows a line "Incident began at … and ended at … (all times are US/Pacific)" and a table of dated notices (UR13, UR20, UR26). Footer: "All times are US/Pacific" (UR3); the notices carry "PST" or "PDT".
   - **Not found documented:** what the history page's Date and Duration mean, or when an entry counts as finished (UR5); what the legend words mean (UR4); how the "began/ended" values relate to the notice times (UR13, UR20); what a site owner should conclude from an entry (UR8, UR9). The dashboard's FAQ page was not opened.
   - **Team method that follows:** keep the source's own zone and product. **Show a converted time only with the target zone named.** Do not compute a start or an end from a Duration, and do not rebuild clock times from a rounded figure (UR6: "20 Jun 2024", "7 days, 1 hour", no time of day shown). Record an event's end and the time of its closing notice as two fields (UR16 with UR20; UR24 with UR26).
   - **A missing completion is unknown.** An excerpt with no closing notice shows only that completion is unconfirmed; it does not show that the event is ongoing. A period may straddle a start or an end: say so. With a start but no confirmed end and no explicit ongoing status, a later date is "after the logged start by calendar date; overlap unconfirmed". A shared start date alone leaves overlap and any relationship unknown.
   - **A projection is not an end.** Google's notices word the length as "may take up to 2 weeks" (UR12) or "may take up to a month" (UR25); a blog post said "about two weeks" where the history page shows "29 days" (UR95). Record the projection as worded and the completion separately; never estimate an end from the projection.
   - **A row that shows "Information" in place of a duration** (UR4) evidences no start. Ask for the entry's own page.
   - **Two events may share a period.** Google's own notice for one incident says it was "unrelated to the ongoing core update rollout" (UR19); the core update's entry page does not mention the incident (UR29). List every event; decide nothing about cause. Do not assert that two supplied events are related, or unrelated, unless the supplied text says so.
   - **Scope.** A Discover announcement is not evidence about Web Search (UR88; the post is silent on web search results, UR91). "English language users in the US" describes users at the time of the post, with a later expansion in the future tense and no date (UR89). The language of a site does not establish the language of its searchers. One release notice said "applies globally and to all languages" (UR12); another said nothing on scope (UR25): do not carry scope from one entry to another. **When no supplied event covers the product and the market of the supplied figures, record "no event given" for that product and market, and ask for an event record that applies to them** (the same product, covering that country).
   - **No entry is not "no change".** Google's page: smaller core updates "are not announced" (UR45). Reading the absence of an entry as proof either way is refused; an unannounced update is a hypothesis.
   - **Do not quote a person** for an event unless the supplied text does. No notice on the checked entries names or quotes anyone (UR22, UR30).

2. **D2 · Is a comparison ready? (reuse; no new rule)**
   - **Matching is one answer; rollout readiness is another.** Give both, separately.
   - **Matching (existing rules).** `gsc-compare-like-periods` (complete periods of equal length; the same period a year earlier; a repeat seasonal dip is not a cause); `gsc-clicks-and-analytics-sessions-differ` (same source on both sides); `gsc-ctr-same-aggregation-level` and `cannib-overlap-record-apart-from-combined-clicks` (**search type** matched, with page set, country, device); `gsc-confirm-canonical-before-page-analysis`; `gsc-average-position-is-a-mix`; `ctr-separate-traffic-hypotheses`; `gsc-impressions-are-not-demand`; `gsc-query-rows-are-incomplete`; `gsc-check-generative-ai-report`. **Figures for different search types are not added, subtracted or turned into one percentage, even as an illustration; ask for complete, equal periods within each search type separately.** Record decline, yearly pattern and cause in three fields, as in the Content decay checklist (steps 1 and 2 of `playbook-content-decay-en.md`).
   - **Documented (Google's core updates page).** Its steps: confirm the update has finished rolling out and note its start and end date on the dashboard (UR35); review top pages and queries before and after (UR37); analyse search types separately — Web Search, Google Images, Video mode, the News tab (UR38). **Not found documented:** a named report or a filter (UR39); which dashboard field is the "start" or the "end" (UR35); Discover on this page (UR48).
   - **Google's dated recommendation on timing (UR36; page last updated 2026-12-01, read 2026-12-24 UTC).** [in our words: wait at least a full week after a core update has finished before analyzing the site in Search Console] "After a week, try comparing this week with a week before the core update started rolling out;". Quote it only with this date and its strength ("We recommend", "try comparing"; no "must" or "should" on the page). It counts from **completion**, not release. How the weeks are measured: not found documented. It speaks of when to analyse; it does not say on which day a compared period has to begin.
     - **It is not a mandatory delay**, not a rule point, and not a general rule for reading Search Console. It is specific to analysing a site after a core update. Give no number of days the owner "has to" wait.
     - It does not apply to incidents, spam updates, policy dates or site releases; nothing was read for those.
     - A vendor or practitioner repeating it adds no confirmation.
   - **Rollout readiness, as the team records it:** ongoing as of [time] (explicit dated status only) / completion unconfirmed / completed on [date as logged] / no entry supplied; and whether each comparison period lies before the start, after the completion, straddles a boundary, or is "after the start, overlap unconfirmed".
   - **Elapsed calendar periods are not confirmed final data.** When the completeness of a period is not given, or a period ends on or just before the observation date, the comparison is provisional; say so and keep the raw difference as supplied.
   - **Unverified figures.** A percentage given without its source, filters, completeness and calculation is recorded as the owner's statement, unverified.
   - **Technical checks are not delayed.** Measurement change, reachability, index state, canonical and robots need no waiting. List or request them at once; perform only those authorized for the task; never report an unperformed check as done.
   - **Before generalizing from one URL to a page type:** check representative URLs by page type, each one's intended indexability, current live evidence, and the scope of the claim. (Reference kept for provenance: the page-type section of `playbook-indexing.md`.)
   - Rules and playbooks for these checks: `playbook-indexing.md` (cases A / B / C), `tech-index-eligibility-minimum`, `tech-unwanted-noindex-removal-check` (version 2; one exact HTML URL meant to be in Google Search), `tech-server-errors-single-versus-persistent`, `tech-robots-txt-file-rules`, `tech-site-operator-is-a-hint`, `playbook-ga4.md`.
   - **Sizes of drop (Google's page, UR50).** "Small drop in position (dropping from position 2 to 4): There's no need to take drastic action"; "Large drop in position (dropping from position 4 to 29): Do a deeper assessment." The bracketed positions are the page's illustrations, **not thresholds**; a rule for drops in between is not found documented. How long "sustained" is (UR51): not found documented.

3. **D3 · Observation record** · `updates-observation-record-apart-from-attribution` (v1)
   - **Three things, never merged:** the **event record** (step 1), the **observed change** (step 2), the **cause** (undecided until supported). Several findings may stand together; no single diagnosis is forced. This is the team's method, not a Google instruction.
   - **Five kinds of entry, each on its own line:** event coincidence; manual action; policy concern; technical evidence; hypotheses.
   - **Event coincidence.** Google's page: core updates "don't target specific sites or individual web pages" (UR33); its own wording for the owner's situation is a drop you "suspect … might correlate with the timing of a core update" (UR34); restaurants that move down a list "aren't necessarily 'bad'" (UR41). The page has no direct sentence on what a drop means for a site, and its article body does not mention manual actions, spam or penalties (UR47): a silence, not a statement that they are unrelated. A drop inside a window is coincidence in time; do not say "penalty".
   - **Manual action: three states, kept apart.**
     - **Report not supplied → unknown.** Ask for the report text with its property and the date it was viewed.
     - **Supplied report listing no manual action → clear for that property on that observation date.** Nothing more.
     - **Reported action →** record the report's **property, observation date, stated issue and affected scope**, in the report's own words.
     - **Documented (Help page, visible text):** a manual action follows a human reviewer's determination that pages on the site do not comply with Google's spam policies (paraphrase; UR54, "What is a manual action?", first and second sentences); an affected site is notified in the Manual actions report and in the Search Console message center (paraphrase; UR57, same section, second paragraph); the report shows a count at the top, and with no manual actions "a green check mark and an appropriate message" (UR59); affected pages "can be a subset of your site, or the entire site", and "Not all of the pages matching the pattern are necessarily affected" (UR60); effect in two wordings on the same page, "some or all of that site will not be shown" and "ranked lower or omitted" (UR61).
     - **A current report alone cannot establish earlier status.** The page says the report lets you "view the site's manual action history" (UR53); what the history shows is not found documented in the visible text (UR69). Explicit historical evidence that is supplied (a dated earlier report, a dated message, the history view) stays usable, with its own date.
     - **Incomplete or unreadable excerpts** leave the status unknown unless they show a state. Keep every supplied field even when the property or the date is missing.
     - **No reason for a traffic change is assumed from a report alone**, in any of the three states.
     - **Not found documented (visible text), or not read:** the wording of the no-action message (UR59); the possible outcomes of a review (UR67); drops that are not manual actions (UR70); the kinds of manual action (UR71: 16 collapsed items, not read, not copied). Do not state any of these.
   - **Policy concern.** Needs the specific practice shown on the site, set against the policy's wording. A policy's existence, its date or an announcement is not a finding about the site. Reused: `pt-p3-CS23` (detection by automated systems and, as needed, human review; sites may rank lower or not appear), `pt-p3-CS18` to `pt-p3-CS21` (scaled content abuse). **A regional policy statement identifies no action on a site** (UR96, UR98, UR100: the effect of a site reputation manual action differs by where the user is searching).
   - **Links.** UR92–UR94 describe the dated 2022 announcement only ("neutralize", "aim to nullify", "Ranking may change as … credit … are lost"). **No current link-treatment rule and no diagnosis of a site's links follows.** The link spam section of the spam policies page is not checked. A link explanation is a hypothesis.
   - **Technical evidence.** The dated record of the relevant technical rule; an indexed observation is not a live one. Three URLs are not a template.
   - **Cause.** "Undecided", unless a line carries direct evidence tying it to the observed change; a cause for part of the change does not close the rest.

4. **D4 · What justifies recovery work? (checklist of existing rules; no new rule)**
   - **Name the state; more than one may hold:** monitoring (event record and a comparison not yet ready) · investigating a documented fault (a dated technical record) · correcting a verified problem (the fault shown directly; the owner's permission; a baseline first; what could be harmed; how to undo) · reassessing after a change (a like-for-like comparison; no promised result).
   - **A separate answer for each proposed action.** `decay-no-action-from-age-or-clicks-alone`: a drop, low traffic, age or a tool's flag alone decides no rewrite, merge or removal; a direct error is corrected without waiting for a drop.
   - **Documented (Google's core updates page).** "Avoid doing 'quick fix' changes"; focus on changes "that make sense for your users and are sustainable in the long term" (UR52). [in our words: deleting content is a last resort, for content that is thought to be beyond saving]; deleting entire sections is "likely a sign those sections were created for search engines first"; [in our words: in that case, deleting the unhelpful content can help the good content on the site perform better] (UR49). Every clause is conditional; no share of pages, no threshold and no promised result is given. **No bulk deletion follows from a drop**, and the passage is not a finding about any site.
   - **Timing, general wording only (UR43, UR44, UR46).** "some changes can take effect in a few days, but it could take several months"; "that could mean waiting until the next core update"; "you don't necessarily have to wait for a major core update"; [in our words: there is no guarantee that changes to the website will have a noticeable impact in search results]. **A source's general timing guidance is one record; one site's recovery is another.** No recovery date, no deadline, no forecast. Existing points with similar wording on the traffic-drops page: `pt-p3-EX19`, `pt-p3-DC6`, `pt-p3-DC7` (not counted again).
   - **A reported result offered as a reason** (a case study, an agency figure, a published recovery): look up `exp-published-test-is-a-hypothesis` first. Record its actual design, or "unknown"; add nothing about the case from elsewhere. A recovery anecdote establishes no test, no forecast and no permission. Tool figures: `content-priority-inputs-kept-apart`.
   - **Bundled changes.** When a move, a redesign or a format change happened together, record that the cause cannot be isolated. **For a move made together with another change, the answer carries each of these:** the one-thing-at-a-time advice (UR86) named as planning advice for the future; the expected direction of traffic on the old and the new site (UR85) with a request for data from both properties; a request for the redirect map and for status codes with their dates; the routing of migration mechanics to Technical SEO and Website architecture, named; and a tool's comparison window recorded as "not given" unless the supplied text states it (do not call it a full or a part month). Google's site-move page: "Change only one thing at a time" (UR86) — planning advice, not a method for splitting effects afterwards; do not mix it with the separate advice on moving URLs all at once or in sections (UR87). General wording on moves: "temporary fluctuation in site ranking" (UR82); "a few weeks or more" for Google to start showing the new URLs, for medium-sized sites (UR83); rankings "will settle down over time", length not found documented (UR84); traffic is expected to fall on the old site and rise on the new (UR85). How to carry out a migration is routed to Technical SEO and Website architecture (`tech-redirect-type-and-chain`, `tech-removed-page-404-or-equivalent`, `arch-important-page-needs-a-followable-link`; existing points `pt-p3-UD18`, `pt-p3-US15`).
   - **Technical corrections** by their own rules: `tech-unwanted-noindex-removal-check` (version 2; record only the supplied baseline and request the missing outcome measures; the core-update timing wording above gives no timing for such a correction), `tech-server-errors-single-versus-persistent`, `tech-redirect-type-and-chain`, `tech-noindex-is-not-a-crawl-saving-measure`, and `playbook-indexing.md` for a decision about a whole page type.
   - **The team records the SEO decision; the owner's permission is needed for any real edit.** Permission inside a test case authorizes no live edit.

5. **Channels: record only, nothing is submitted**
   - Google's feedback page presents three different things under three headings. Name which one is meant and do not let one stand for another.
     - **Feedback about a ranking update (use UR77).** "verified site owners can submit feedback directly in Google Search Console" when Google rolls out "a significant ranking change or actionable policy update" (UR74). "Engineering teams review submissions in aggregate"; "Submitting feedback doesn't result in manual ranking adjustments for individual URLs." (UR77). No ranking recovery is promised. The "verified site owners" wording is stated for this channel only. Whether the sender gets a reply: not found documented (UR79). Which updates count as "significant" or "actionable": not found documented.
     - **UR78 is scoped to feedback on the documentation pages** ("Send feedback on these resources"). Do not use it as the statement about ranking feedback.
     - **Reconsideration request.** For a site that has received a manual action: after the issues are fixed on all affected pages, a review is requested in the report (UR63, UR64, UR80). Review time, as worded: "Most reconsideration reviews can take several days or weeks" (UR66). Eligibility details, possible outcomes and a full procedure are **outside this draft**: the separate Help article is a pointer from the feedback page and the site reputation post only, and was not opened.
     - **Spam report.** Worded as reporting "sites that are violating Google Search spam policies" (UR81); no further restriction is stated. What happens after one: not found documented. The linked form was not opened.
   - **Hashtag.** Google's page says to copy it "from the entry" that confirms the rollout is complete (UR75, UR76). The one final notice checked showed none (UR11). **If it is not seen on the entry, it is unknown: hold only the submission step.** Do not make one up or adapt the page's example.
   - **No agent submits feedback, a review request or a spam report, and no agent edits a site.** This holds for all three channels; any submission is the owner's own act.

6. **Report.** With every result: the publisher and page (Google Search documentation, Help, dashboard or blog post, with its date), the finding code, the source and filters of every figure, what was not given, and whatever is the "team's method" or "team's caution" under that name. Event record, observed change and cause on separate lines. A proposal only.

## What stays unknown

- **Whether a given site's change was caused by a core update.** No checked page gives a way to establish it for one site.
- **The meaning of the history page's Date and Duration, and of the legend words.** Not found documented (UR4, UR5); FAQ page not opened.
- **How event times relate to notice times.** Not found documented (UR13, UR20).
- **How "this week" and "a week before" are measured; a report or filter for the comparison.** Not found documented (UR36, UR39).
- **A rule for drops between Google's two examples; how long "sustained" is.** Not found documented (UR50, UR51).
- **How long recovery takes for a site, and whether it needs a later update.** Only general, conditional wording (UR43, UR44).
- **What the Manual actions report's history shows; the no-action message's wording; the outcomes of a review; the kinds of manual action.** Not found documented in visible text, or not read (UR59, UR67, UR69, UR71).
- **The full reconsideration procedure and eligibility.** Not checked (pointer only).
- **Current policy wording on link spam.** Not checked.
- **Where a feedback hashtag is shown.** Unverified (UR76 against UR11).
- **Whether the February 2026 Discover update was later expanded.** Not stated on the post (UR89).
- **How long rankings take to settle after a site move; how to attribute effects when several changes were made together.** Not found documented within the words searched (UR84, UR86).
- **Whether any page reads differently when signed out.** Not tested.

## Existing rules reused (present in other topics' rule files; look each up by ID before use)

`gsc-compare-like-periods` · `gsc-clicks-and-analytics-sessions-differ` · `gsc-ctr-same-aggregation-level` · `gsc-average-position-is-a-mix` · `gsc-confirm-canonical-before-page-analysis` · `gsc-impressions-are-not-demand` · `gsc-query-rows-are-incomplete` · `gsc-check-generative-ai-report` · `ctr-separate-traffic-hypotheses` · `cannib-overlap-record-apart-from-combined-clicks` · `decay-no-action-from-age-or-clicks-alone` · `exp-published-test-is-a-hypothesis` · `content-priority-inputs-kept-apart` · `tech-index-eligibility-minimum` · `tech-unwanted-noindex-removal-check` · `tech-server-errors-single-versus-persistent` · `tech-redirect-type-and-chain` · `tech-removed-page-404-or-equivalent` · `tech-robots-txt-file-rules` · `tech-site-operator-is-a-hint` · `tech-noindex-is-not-a-crawl-saving-measure` · `arch-important-page-needs-a-followable-link`

The reviewer's entry of 25 December 2026 records the coordinator's lookup as 22 of 22 found; the writer of this file did not check the database itself. Resolve the applicable version and view at use time; step 0 applies. Playbooks referred to: `playbook-content-decay-en.md`, `playbook-indexing.md`, `playbook-ga4.md`.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/blog/2022/12/december-22-link-spam-update>: UR92, UR94–95
- <https://developers.google.com/search/blog/2026/02/discover-core-update>: UR88–89, UR91
- <https://developers.google.com/search/blog/2026/08/update-site-reputation-policy>: UR96, UR98, UR100–101
- <https://developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes>: UR82–87
- <https://developers.google.com/search/docs/essentials/spam-policies>: CS18, CS21, CS23
- <https://developers.google.com/search/docs/ranking/core-updates>: UR33–39, UR41, UR43–52
- <https://developers.google.com/search/docs/ranking/submit-feedback>: UR74–81
- <https://status.search.google.com/incidents/42XCLGtpuCZkzqe4dc6S>: UR16, UR19–20, UR22
- <https://status.search.google.com/incidents/WLxcJyC6jMWMfryxsKMc>: UR11–13
- <https://status.search.google.com/incidents/gVx6b2o78zke7GrMidGy>: UR24–26, UR29–30
- <https://status.search.google.com/products/rGHU1u87FJnkP6W2GwMi/history>: UR1–6, UR8
- <https://status.search.google.com/summary>: UR9
- <https://support.google.com/webmasters/answer/9044175>: UR53–54, UR57, UR59–61, UR63–64, UR66–67, UR69–71

Pages behind the rules named above:

- <https://ahrefs.com/seo/glossary/short-tail-keywords>
- <https://developers.google.com/crawling/docs/crawl-budget>
- <https://developers.google.com/crawling/docs/robots-txt/robots-txt-spec>
- <https://developers.google.com/crawling/docs/troubleshooting/http-status-codes>
- <https://developers.google.com/search/blog/2021/07/search-traffic-drops>
- <https://developers.google.com/search/blog/2025/12/weekly-monthly-views-search-console>
- <https://developers.google.com/search/docs/crawling-indexing/301-redirects>
- <https://developers.google.com/search/docs/crawling-indexing/ask-google-to-recrawl>
- <https://developers.google.com/search/docs/crawling-indexing/block-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/javascript/lazy-loading>
- <https://developers.google.com/search/docs/crawling-indexing/links-crawlable>
- <https://developers.google.com/search/docs/crawling-indexing/mobile/mobile-sites-mobile-first-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/robots-meta-tag>
- <https://developers.google.com/search/docs/crawling-indexing/troubleshoot-crawling-errors>
- <https://developers.google.com/search/docs/crawling-indexing/website-testing>
- <https://developers.google.com/search/docs/essentials/technical>
- <https://developers.google.com/search/docs/fundamentals/creating-helpful-content>
- <https://developers.google.com/search/docs/monitor-debug/bubble-chart-analysis>
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>
- <https://developers.google.com/search/docs/monitor-debug/search-operators>
- <https://developers.google.com/search/docs/monitor-debug/search-operators/all-search-site>
- <https://developers.google.com/search/docs/monitor-debug/trends-start>
- <https://developers.google.com/search/docs/ranking/ranking-systems-guide>
- <https://developers.google.com/search/docs/specialty/ecommerce/help-google-understand-your-ecommerce-site-structure>
- <https://developers.google.com/search/docs/specialty/ecommerce/pagination-and-incremental-page-loading>
- <https://ipullrank.com/why-google-search-console-google-analytics-data-never-matches>
- <https://support.google.com/google-ads/answer/7337243>
- <https://support.google.com/trends/answer/4365533>
- <https://support.google.com/webmasters/answer/12917991>
- <https://support.google.com/webmasters/answer/16984139>
- <https://support.google.com/webmasters/answer/17010575>
- <https://support.google.com/webmasters/answer/17010961>
- <https://support.google.com/webmasters/answer/17011259>
- <https://support.google.com/webmasters/answer/17011364>
- <https://support.google.com/webmasters/answer/7042828>
- <https://support.google.com/webmasters/answer/7576553>
- <https://support.google.com/webmasters/answer/9012289>
- <https://www.searchpilot.com/resources/blog/8-crucial-steps-to-running-seo-experiments-that-drive-organic-growth>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
