> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Advanced SEO, Video: a video in Google Search, a video in YouTube Search, and video figures (v1, draft)

**Status: v1 team checklist, reuse-only, adds no rule of its own. Draft, 27 December 2026, English. It relies on rules that belong to other topics, each looked up by ID when its trigger is met (step 0). The playbook gives steps of analysis, record and report only. The agent uploads, edits and publishes nothing, opens no channel, website or report account, and runs no test. Each of those is the owner's own act, by the owner's separate permission.**

The steps are the **team checklist**, not requirements of Google or YouTube; in a report, call them by that name. Three kinds of statement are kept apart everywhere:
- **publisher statement**: a passage in an evidence file, cited by its locator, limited to its own wording, conditions, page and date;
- **team procedure** or **team judgement**: this team's method or reading; no publisher prescribes it;
- **unresolved**: not read, not found, not supplied or not decided.

**Three states that never stand for one another:** *unknown* (not supplied or not checked); *zero or absent* (looked at, and there is none); *not stated on this page* (a page was read and its text has no such sentence). The last is a silence of one page version. It is neither a permission nor a ban, and no proof that something has no effect.

**VID, SEM and R codes are evidence-file locators, not database points.** Cite a code with its publisher, page and date, and never report it as looked up. The files are listed under Sources. "Phase 2" means an earlier checked record of this team, weaker than a page reading; name it as that.

**Two systems, never merged: Google Search and YouTube Search.** VID1 to VID60 speak only about Google Search, VID61 to VID80 only about YouTube Search. A finding on one answers nothing about the other, although one company owns both.

**Boundaries.** Technical SEO owns markup fields and page indexing. GSC owns Search Console figures. SEO experiments owns published tests used as a reason for a change. Content strategy owns the question whether a page is needed. This checklist keeps the state of a video, the kind of page it stands on, claims about YouTube Search, and the reading of video figures.

## Evidence and its limits (these travel with every use)

**V1**: Google Search documentation, "Video SEO best practices" (VID1 to VID60), last updated 2025-12-18 UTC. **V2**: YouTube Help, "How YouTube search works" (VID61 to VID80), no date shown. Both checked 27 December 2026. **Limits:** V2 was read signed in; for V1 that state is unknown. Article text only: the embedded frame, the images and the linked pages of V1 were not examined.

### V1 · Google Search

**Four states of a video on a page.** The page is indexed; the video is indexed; the video is eligible for a feature; the video is shown. One does not establish the next.
- VID12: "To be eligible for video features, a video must meet the following indexing requirements:" The list:
  - VID13: "The watch page must be indexed."
  - VID14: [in our words: the watch page must be indexed and perform well in Search before its video can be considered for indexing] No threshold is given for "performing well". Also: "Just because the watch page is indexed doesn't mean that the video will also be indexed."
  - VID15: "The video must be embedded on a watch page."
  - VID16: "The video can't be hidden behind other elements." A paywall has its own wording.
  - VID17: "The video must have a valid thumbnail that's available at a stable URL."
- VID37: "Not all features are eligible to trigger on all queries." and "Google doesn't guarantee that adding markup will result in a specific video feature in Search results;"

**Watch page.**
- VID23: "A watch page's main purpose is to show users a single video." Examples follow, among them a video landing page and an events clip page.
- VID24: [in our words: pages on which the video only complements the other content are not watch pages] The four examples: "A blog post that reviews an embedded video"; "A product page with a 360 video of a product"; "A video category page that lists multiple videos of equal prominence"; "A movie review page with an embedded movie trailer".
- VID22, one sentence, always quoted with its last words: [in our words: for video features (video results on the main results page, Video mode, Key Moments, Live Badge] [in our words: and other rich formats), create a dedicated watch page per video, if that makes sense for the business]
- VID26, one sentence: [in our words: the same video may be placed on a watch page and also on another page next to other information] "like a news article or a product detail page;" [in our words: a page that is not a watch page can still appear as a text result, or as an image result with a video badge]
- VID25: each watch page gets a page title and description unique to its video ("Make sure").
- VID27, video embedded from another platform: Google "may index the video both on your web page and on the third-party platform's equivalent page." and [in our words: both versions may appear in video features if the pages meet the video indexing criteria]

**Thumbnail.** VID32: "To be eligible to appear in video features, a video must have a valid thumbnail image." and [in our words: if Google may fetch the video files, it will try to generate a thumbnail automatically] That is an attempt, and no passage requires a manual upload. VID19: [in our words: if the thumbnail URL changes too often, Google may fail to index the videos] VID35 gives formats and sizes.

**Metadata.** VID11: "To make it easier for Google to find your videos, we recommend providing metadata about the video." VID28, own watch page with a third-party player: "we still recommend that you provide structured data". VID36: what the markup says is to be consistent with the actual video. SEM9, structured data in general: [in our words: all required properties must be present for an object to be eligible for enhanced display] The list of video fields was not read: whether a given markup is complete stays "to check with Technical SEO". A validator's result is reported as that tool's result.

**Video file: two levels.** Basic eligibility: a supported file type (VID18). Further features only: VID44: [in our words: Google must be able to fetch the video file's bytes to enable features such as video previews and key moments] VID20 asks for stable file addresses for such features. Do not turn a need of one feature into a condition for every video. R8 (Google, another page): "Google only indexes images and videos that Googlebot is allowed to crawl."

**Where to look (VID52).** Video indexing report: "See how many of your indexed watch pages contain an indexed video," "and see reasons for why other videos didn't get indexed." Video rich result report: issues with the VideoObject markup. Performance report: the "Videos" search appearance filter.

**Not stated on V1:** any effect on ranking; the words "main content" (VID54, VID59).

### V2 · YouTube Search

- VID64: "YouTube’s system prioritizes three key elements for best results." They are Relevance, Engagement and Quality. "The importance of these elements may vary by search type."
- VID65: [in our words: relevance is estimated from many factors, such as how well title, tags, description and video content match the query] Tags are named once; nothing further is said about them (VID75).
- VID66, one sentence: [in our words: overall user engagement is considered, such as the watch time of a video for a particular query] "to determine if the video is considered relevant to the query by other users." The words "such as" make this an example, not the only measure.
- VID67, quality: signals that "can help determine which channels demonstrate expertise, authoritativeness, and trustworthiness on a given topic."
- VID69: [in our words: the system may therefore also use search and watch history, if the user has it turned on] So "your search results might differ from another user’s search results for the same query."
- VID68: "YouTube doesn't accept payment for better placement within organic search results,"
- VID71 speaks of thumbnails only where they are blurred for sensitive searches. It says nothing about how thumbnails perform.
- **Not stated on V2:** an exact phrase as a need (VID74); total watch time, audience retention, or any weight (VID76); title length, cut-off or word order (VID78); click-through rate or impressions (VID79); a promised place or gain (VID80); Home, suggested videos or Shorts (VID73).

### Phase 2 records, weaker than the above
- Google announced on 4 December 2023 that Video mode leads only to pages where the video is the main content (n667). It is older than V1 and is quoted as an announcement of that date.
- The YouTube API accepts titles of up to 100 characters (n252, n253). That is an input limit. It is neither a display width nor advice, and it does not concern web pages.
- For click-through rate, YouTube Help is recorded as suggesting a comparison of first-day values in Home and Suggested, on videos with above-average impressions (n661). The page was not read in Phase 3.
- A Google-published case about video markup exists (n1026). It is one site's own account; use step 8.

**What none of this allows:** a promised place, a promised display, a size of effect, extra factors or weights, or a cause read off a single observation.

## Team checklist

Four parts: **A, the video in Google Search** (steps 1 to 4); **B, claims about YouTube** (steps 5 and 6); **C, titles** (step 7); **D, cases, figures and sentences for a report** (steps 8 to 10). A part that the case does not reach gets one short line. Every field is filled from what was supplied or written "not supplied".

0. **Look up rules by ID.** Each rule named below belongs to another topic. Look up a named rule by its ID in both views before using it, and use the version found there. The lookup uses only `public.approved_rules` and `public.experiment_rules`, selecting rows by `rule_id`; their fields are `rule_id`, `version`, `tier`, `scope`, `what`, `conditions`, `when_not`, `exceptions`, `steps`, `metric`, `fallback`, `valid_from`, `valid_to`, `supersedes`, `point_ids`, `evidence`; no catalogue, `information_schema`, column metadata or other table; no local command. **A rule applies only when a fact the case supplies meets its conditions; name that fact and the condition.** If it is uncertain whether a rule applies, look it up and check the conditions returned. There is no need to fetch every rule named here. **When a step of an applied rule names another rule by its ID, that ID must be looked up too, and its own conditions are then checked: being named does not mean that its conditions are met.** If the step names it only for a stated situation, look it up only when the case supplies that situation. One check of an ID in both views serves every step and rule that names it. **For each ID that is looked up, give each view's result before the rule is used or rejected:** found (with its version), empty result, or failure. An empty result means that the lookup ran and that view does not hold the ID; a failure means that the view's content is unknown. A rule found in one view and absent from the other is normal. **Each rule gets one state, and states are never substituted for one another:** applied (view and version named) · "trigger not met: not looked up" (never for an ID whose lookup a step of an applied rule requires) · "looked up in both views: conditions not met, not applied" (name the condition that failed) · "missing ID" (the lookup ran and neither view has it) · "lookup failure" (the lookup could not run or returned an error). A failed lookup deletes no step and never stands in for rule evidence. **A rule's fallback guides the answer only within that rule's scope. It does not add a trigger, and using its words does not make the rule applied.** Never write "not looked up" for a rule that was checked, and report no lookup or tool activity that was not run. Whatever the case supplies is kept as supplied. **Tool limits.** Query one `rule_id` at a time in both permitted views. Select only the fields needed. If output is too large, narrow the fields and query again. Never open saved results or use a local command, shell, interpreter or version check. If the permitted queries cannot supply the evidence, report the limitation and stop that check. Use only the supplied case facts for calendar claims.

### Part A · The video in Google Search

1. **What is on file (team procedure).** Name the system each item belongs to: Google Search, YouTube, or the website itself. For each item: who made it, its date, and what it can show. An item of one system is not carried to the other.

2. **The state record.** One line each, with the evidence that shows it: *page indexed* · *video indexed* · *eligible* (which conditions are met, not met, unknown) · *shown* (where, when, for which search) · *markup result* (which tool). A line without evidence stays "unknown". Do not name a cause for a missing display while a line is unknown; give the open lines and any condition that visibly fails.

3. **The kind of page.**
   3.1 Ask what a visitor comes to the page for. Set the answer beside VID23 and VID24. Placing a page between the examples is the team's reading; say so.
   3.2 If it is no watch page: say what follows for video features (VID15) and what stays possible (VID26).
   3.3 If a watch page is considered: VID22 with its qualifier. The owner decides whether it makes sense for the business.

4. **New pages.** Whether a format can qualify is one question; whether the pages are worth making is another. Answer both, separately.
   **On-trigger rule `content-gap-check-task-then-existing-pages`**: trigger, any one is enough: keywords, flags or counts are presented as content gaps, or new pages, briefs or expansions are proposed on that basis; **or** someone asks whether the site already covers a task, or whether to write a new page or improve an existing one; **or** new pages are proposed in number. Its steps name `intent-record-query-purposes-as-inference` (for each query), `intent-page-task-fit-apart-from-volume` (for supplied page content), `content-priority-inputs-kept-apart` and `gsc-impressions-are-not-demand` (for figures): look each up only when the case supplies that material, and check its own condition. A proposal alone confirms no gap.

### Part B · Claims about YouTube

5. **"This field, phrase or number gets you to the top."**
   5.1 Split the advice into its single claims. For each: which passage of V2 names it, at which strength, or "not stated on this page (V2)". A silence supports neither the claim nor its opposite.
   5.2 Compare the title, description and content of the video with what a searcher wants to find. Propose wording only where it is true of the video.
   5.3 A plan for limited time is **team judgement**; label it, give its order and reason, and attach no promised result.

6. **"This measure explains the position."**
   6.1 For each measure write its name, video, period, and whether it is for one query or for everything. Measures that differ in one of these are not interchangeable.
   6.2 Set the claim beside VID64 to VID69. List which of the named elements are supplied and which are not.
   6.3 One observed order belongs to its own search, viewer and time (VID69). Say what one more figure could settle and what would stay open.

### Part C · Titles

7. **A title change, or a length limit.**
   7.1 Four different things: what the input accepts; an editorial target; what is cut off on a given screen; an effect on position. Say which one the claim is about and what evidence it has.
   7.2 Split the proposal by system. A YouTube title is not the title of a web page.
   7.3 For the **web page** branch only: **on-trigger rule `title-and-snippet-display-not-guaranteed`**: a title or meta description change is being considered. Look up `title-change-is-an-experiment` (`experiment_rules`) for the same branch and check its three conditions on their own: a remaining CTR difference on matched queries, device and country at comparable position; a stable query mix, or its effect separated; a displayed title or snippet that plausibly mismatches the intent. Each needs a supplied fact.
   7.4 For the YouTube branch no live rule exists; steps 5 and 7.1 apply as team procedure.

### Part D · Cases, figures, sentences for a report

8. **A change because it worked elsewhere, or a figure offered as a gain.**
   8.1 What was counted, among which items, in which period, compared with what? Say what the figure can show and what it cannot.
   8.2 Impressions, clicks, views and watch time are separate measures. Name the measure that the claim uses and the measure that its source used.
   8.3 What else changed in the same period?
   **On-trigger rule `exp-published-test-is-a-hypothesis`** (`experiment_rules`): trigger, **both conditions together**: a change other than a title or snippet change is proposed; **and** the reason given is a published test, a case study or "studies show". Name the fact for each. Its steps name `exp-test-serving-by-setup` (if a test will serve different versions) and `exp-inconclusive-is-not-no-effect` (when a result arrives): look each up only when the case supplies that situation.
   8.4 For a trial on YouTube no live rule exists. As team procedure write down beforehand: the one thing that changes, which videos change and which do not, the measure and surface, equal periods, a measure that must not get worse, and what ends the trial.

9. **Figures from two products.** One line per figure: product, report, search type, page or video, period, unit. Compute only within one product and one unit. A rate needs clicks and impressions of the same item, period and level.
   **On-trigger rule `gsc-ctr-same-aggregation-level`**: trigger: clicks and impressions from Search Console are available for the same page, date range and aggregation level. `gsc-clicks-and-analytics-sessions-differ` is for Search Console figures used together with the sessions of website analytics.

10. **A sentence for a report.** Say whether it can stand, and offer one that holds only what was observed.
   **On-trigger rule `ir-observed-stage-recorded-apart`**: trigger, any one is enough: a screenshot, log line, tool report or analytics figure is **offered as proof** that a search engine or AI product crawled, indexed, retrieved, ranked, used, cited or sent visits to a page; **or** someone asks why a page was or was not cited or shown **in an answer**; **or** a statement of that kind is to go into a report. Team reading: a statement that something is indexed or holds a rank in a search product, meant for a report, is of that kind; an ordinary result list is not "an answer". Its steps name `tech-index-eligibility-minimum` for an indexing line, and `gsc-check-generative-ai-report` and `gsc-clicks-and-analytics-sessions-differ` for a visit line: look each up when that line is part of the case, and check its own condition. The rule's word "indexing" is about a page; the video has its own line (step 2).

11. **Report.** First the direct answer to the question asked. Then Parts A to D, one line at least for each; what was supplied and what was not; what is unknown. Label team judgement as such. For each on-trigger rule give one state, and for each ID that was looked up give each view's result (step 0). State how many IDs were checked, how many rules were applied and how many were looked up and not applied; every check that was run is in these counts. Zero is a correct count when no trigger is met. Rules whose triggers are plainly not met, and whose lookup no step of an applied rule requires, may share one truthful line. End with one bounded next step and whose approval it needs. A proposal only.

## Trigger summary (the one table of reused rules)

| When the case shows | Step | Rule looked up |
|---|---|---|
| New pages proposed in number, new page against existing page, or something called a content gap | 4 | `content-gap-check-task-then-existing-pages` |
| A title or description change on a **web page** | 7 | `title-and-snippet-display-not-guaranteed`; then `title-change-is-an-experiment` on its own conditions |
| A change other than a title proposed **and** a published case or test given as the reason | 8 | `exp-published-test-is-a-hypothesis` |
| Search Console clicks **and** impressions for the same page, period and level | 9 | `gsc-ctr-same-aggregation-level` |
| An artefact offered as proof of a stage, or a statement of indexing, rank or another stage going into a report; or a question why a page was or was not cited or shown in an answer | 10 | `ir-observed-stage-recorded-apart` |
| None of the above | — | none: say so |

**Lookup required only when a step of an applied rule names them and the case supplies the situation (otherwise optional):** `intent-record-query-purposes-as-inference`, `intent-page-task-fit-apart-from-volume`, `content-priority-inputs-kept-apart`, `gsc-impressions-are-not-demand`, `tech-index-eligibility-minimum`, `gsc-check-generative-ai-report`, `gsc-clicks-and-analytics-sessions-differ`, `exp-test-serving-by-setup`, `exp-inconclusive-is-not-no-effect`. Any other rule is looked up under its own topic when a supplied fact meets its conditions. No live rule covers watch pages, the indexing of a video, or YouTube; those steps are team procedure.

## What stays unknown
- What "performing well in Search" means for a watch page (VID14).
- Which fields a complete VideoObject needs: that page was not read.
- How the elements of YouTube Search are weighed, and what else counts (VID64 to VID66).
- What tags are worth, beyond being named (VID65, VID75).
- How long a YouTube title may be before a given screen cuts it, and whether length matters for position (VID78).
- How YouTube counts an impression or a click-through rate, and how Home or suggested videos work: not on V2 (VID73, VID79).
- What the images, the frame and the linked pages of V1 say, and what a signed-out reader of V2 sees.
- YouTube demand figures belong to a later batch; do not decide them with this checklist.

## Sources

| Code | Publisher and page | Page date as shown | Read | File |
|---|---|---|---|---|
| VID1 to VID60 (V1) | Google Search documentation, Video SEO best practices (`developers.google.com/search/docs/appearance/video`) | 2025-12-18 | 2026-12-27 | `advanced-seo/video/page-evidence-1.md` |
| VID61 to VID80 (V2) | YouTube Help, How YouTube search works (`support.google.com/youtube/answer/16090438`) | none shown | 2026-12-27 | the same file |
| SEM9 | Google, Introduction to structured data markup in Google Search (`developers.google.com/search/docs/appearance/structured-data/intro-structured-data`) | 2025-12-10 | 2026-12-25 | `semantic-seo/page-evidence-1.md` |
| R8 | Google, Control what you share with Google Search (`developers.google.com/search/docs/crawling-indexing/control-what-you-share`) | 2026-10-21 | 2026-12-23 | `technical-seo/page-evidence.md` |

Google publishes all of them and owns YouTube; they are not independent confirmations. The writer of this file did not check the database. Rule wording was compared with a snapshot of the live rules supplied by the coordinator. Resolve the applicable version and view at use time; step 0 applies.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/docs/appearance/structured-data/intro-structured-data>: SEM9
- <https://developers.google.com/search/docs/appearance/video>: VID1, VID11–20, VID22–28, VID32, VID35–37, VID44, VID52, VID54, VID59–60
- <https://support.google.com/youtube/answer/16090438>: VID61, VID64–69, VID71, VID73–76, VID78–80

Pages behind the rules named above:

- <https://ahrefs.com/seo/glossary/short-tail-keywords>
- <https://developers.google.com/search/blog/2021/09/more-info-about-titles>
- <https://developers.google.com/search/docs/appearance/snippet>
- <https://developers.google.com/search/docs/crawling-indexing/block-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/mobile/mobile-sites-mobile-first-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/website-testing>
- <https://developers.google.com/search/docs/essentials/spam-policies>
- <https://developers.google.com/search/docs/essentials/technical>
- <https://developers.google.com/search/docs/fundamentals/creating-helpful-content>
- <https://developers.google.com/search/docs/fundamentals/gen-ai-attribution-factuality>
- <https://developers.google.com/search/docs/fundamentals/how-search-works>
- <https://developers.google.com/search/docs/fundamentals/seo-starter-guide>
- <https://developers.google.com/search/docs/fundamentals/using-gen-ai-content>
- <https://developers.google.com/search/docs/monitor-debug/bubble-chart-analysis>
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>
- <https://developers.google.com/search/docs/monitor-debug/trends-start>
- <https://docs.perplexity.ai/docs/resources/perplexity-crawlers>
- <https://help.openai.com/en/articles/9237897-searching-the-web-with-chatgpt>
- <https://ipullrank.com/why-google-search-console-google-analytics-data-never-matches>
- <https://support.google.com/google-ads/answer/7337243>
- <https://support.google.com/trends/answer/4365533>
- <https://support.google.com/webmasters/answer/12917991>
- <https://support.google.com/webmasters/answer/16984139>
- <https://support.google.com/webmasters/answer/17010961>
- <https://support.google.com/webmasters/answer/17011259>
- <https://support.seotesting.com/en/article/interpreting-your-test-results-h76zao/>
- <https://www.google.com/search/howsearchworks/how-search-works/ranking-results/>
- <https://www.itl.nist.gov/div898/handbook/prc/section1/prc13.htm>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
- <https://www.searchpilot.com/resources/case-studies/seo-split-test-lessons-removing-numbers-from-article-titles>
- <https://www.searchpilot.com/resources/case-studies/the-best-title-tag-experiment>
