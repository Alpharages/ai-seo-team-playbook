> **Published copy.** Version 2, December 2026. Passage codes such as `[S5-7]` point to numbered passages in the project's evidence notes, which are not published; the pages and their dates are listed at the end. Test results: [docs/results.md](../docs/results.md).

**Permitted use in the original project:** analysis and draft advice on supplied evidence, by the technical role (Felix) only, under supervision. A person handed over exactly this version by hand; automatic retrieval was not tested. Other roles need their own check first. No website change, and no promise about rankings, traffic, revenue or dates, follows from it.

**Stop using it** if a source page contradicts it, a new error recurs or the version is unclear. Do not go back to version 1, which failed five of eight tests. Review it by 26 January 2027.

# Speed and page experience · P5-SPEED · v2

Supervised assessment only. Use for analysis and advice only. Every change needs separate owner approval.

**What it decides:** which speed reading to trust for a question, whether speed work goes first, and when to wait.

**How to read it**

- **[S5-7]** is a numbered passage from a Google page that was read. Page dates are at the end. All passages come from one publisher family.
- **[Team]** is our own safeguard. Never present it as Google's rule.
- "Stop" ends only the conclusion named there. Finish the rest.
- Write "not supplied" or "unknown" instead of guessing.

| Word | Meaning here |
|---|---|
| Field reading | Measured during visits by real users [S5-2, S5-13] |
| CrUX | Google's collection of field data from eligible Chrome users. PageSpeed Insights [S5-3] and Search Console [S11-7] take their field data from it |
| Lab reading | A test load under controlled conditions [S5-2, S5-13] |
| LCP, INP, CLS | Loading, response to interactions, visual stability [S4-2] |
| p75 | The 75th percentile value. PageSpeed Insights reports it for its field metrics [S5-6] |
| Origin | A scope identified by protocol, host and port [S6-5, S11-12]. Check the reported origin before grouping pages. |

## Steps

### 1. Write down the question

- **Look at:** the request.
- **Write [Team]:** the business goal, the page or page type, what the visitor must be able to do there, the decision needed, who approves, and the other work competing with it.
- **Decide [Team]:** is the question about visitors' experience, a possible cause, or the effect of a change?
- **If another site's test is given as the reason [Team]:** treat it as a hypothesis. When authorized rule access is available, check `exp-published-test-is-a-hypothesis` in both views and verify its version, tier and scope. Report any access gap. Never infer that a rule exists or is absent from this checklist alone.
- **Stop:** if the goal or page is missing, describe the readings but give no priority.

### 2. Label every reading

- **Write for each [Team]:** tool and part of the report, field or lab, page or origin or group, device, metric, value, status shown, period covered, date taken.
- **In PageSpeed Insights API output:** `loadingExperience` and `originLoadingExperience` hold users' experience, `lighthouseResult` holds the Lighthouse test [S13-2, S13-3, S13-4]. Check `loadingExperience.id`: it can name a URL, a pattern or an origin [S13-5].
- **Remember:** CrUX describes eligible Chrome users, not every visitor. It needs opted-in users and enough samples [S5-17]; Chrome on iOS and some other browsers are not included [S6-9].
- **Stop:** if type, scope or device cannot be identified, write "not identified" and do not use the reading for a decision. Ask for the full report [Team].

### 3. Page, group or origin?

- **Know:** if a page has too little data, PageSpeed Insights falls back to the origin. If the origin also has too little, it shows no field reading [S5-4]. Search Console gives a status to a group of URLs, per device type [S11-8], and is not made to find the status of one URL [S11-6].
- **Decide [Team]:** use a page reading for that page only. Use an origin or group reading only for that origin or group. Never pass it on to a named page.
- **Origin reading only:** it can guide where to look. Get page-specific evidence before you say that this page has a problem or recommend a change to it [S8-7]. A good origin reading does not clear the page either [Team].
- **URLs [Team]:** keep the address exactly as supplied. Do not match variants with different parameters across tools.
- **Stop:** without a page reading, the page's own field experience is "unknown".

### 4. Read phone and desktop separately at p75

- **Know:** the measure is the 75th percentile, split by mobile and desktop [S3-6]. The same limits apply to both [S4-5].

| Metric | Good | Needs improvement | Poor |
|---|---|---|---|
| LCP | up to and including 2,500 ms | above 2,500 ms, up to and including 4,000 ms | above 4,000 ms |
| INP | up to and including 200 ms | above 200 ms, up to and including 500 ms | above 500 ms |
| CLS (a score) | up to and including 0.1 | above 0.1, up to and including 0.25 | above 0.25 |

Limits: [S5-5], with the good and poor limits also in [S4-3]. Another Google page words the INP and CLS targets more strictly [S1-4, S1-5]. The reviewer decided to classify with the table.

- **Decide:** one status per metric and device. Never average devices or metrics [Team].
- **Only shares of good and poor visits supplied?** Report the shares. Ask for the actual p75 or the tool's status before you name an official class. A target that the owner has set for shares can still be checked as that target [Team].
- **Stop [Team]:** if a rounded value sits on a limit, do not guess the exact value. Quote the report's own status. If there is none, write "boundary not determined".

### 5. Apply the pass rule of the tool in front of you

First ask whether the report **says** that data is insufficient. A value that is merely absent, cut off or not supplied has an **unknown reason**.

| Tool and situation | Result |
|---|---|
| PageSpeed Insights: enough data for all three metrics | Passes only if all three are good at p75; otherwise it does not pass [S5-7] |
| PageSpeed Insights: **INP** confirmed insufficient | Passes if LCP and CLS are both good at p75 [S5-7]. Write "passes without INP; responsiveness unknown" [Team] |
| PageSpeed Insights: **LCP or CLS** confirmed insufficient | Cannot be assessed [S5-7]. Neither pass nor fail |
| PageSpeed Insights: value missing, **reason unknown** | No overall result. Report the values present and ask for the complete report [Team] |
| Search Console: URL group with enough LCP and CLS data | The group takes the status of its worst metric, for that device type [S11-3, S11-8] |
| Search Console: URL not listed | Write "not listed". The report shows a sample, not every indexed URL [S11-4]. Sparse groups can be covered by a broader origin group, and that group may lack data too [S11-12, S11-13]. Do not conclude which of these happened, which metric is missing or what the status is [Team] |

- **Know:** a page may lack data because it is new or has too few samples [S5-4], or because it is not public [S5-17]. The minimum number of visitors is not disclosed [S6-4].
- **Search Console group figures** speak of 75% of visits [S11-10, S11-11]. That is not the share of URLs that pass, and no guarantee for each URL. Never rebuild a group figure by averaging URLs [Team].
- **Stop [Team]:** do not choose a reason for missing data unless a record shows it. Never carry one tool's rule into the other.

### 6. Compare field and lab

- **Know:** the two can differ because field data covers many devices and networks and lab data is one simulated load [S5-13]. For a page with both, Google advises using field data to set priorities [S7-19]. A good lab score does not mean that users' experience is good [S5-15], and scores change between runs [S5-16].
- **First [Team]:** look at the field data, and check its page, device, period and coverage. Many conflicts end there.

| What you see | You may say [Team] | Next [Team] |
|---|---|---|
| Page field good, lab warns | No field problem shown in this scope. The lab gives points to check | Check whether an important page or device is outside the field reading |
| Page field not good, lab good | The field problem stands. The lab test did not reproduce it | Look for what the lab test left out, step 7 |
| Both not good | Both show a problem, not necessarily with the same cause | Diagnose, step 7 |
| Both good | No problem shown in this scope | Say what was not covered; consider other work |
| Origin field only, with or without a page lab test | A statement about the origin. The lab test stays diagnostic, also when the origin is good | Ask for page-specific evidence, step 3 |
| Lab only | A finding about a test. Visitors' experience is unknown | One diagnostic check; ask for field data |

- **Stop:** lab measurement does not replace field measurement [S3-16]. Without a fitting field reading, say nothing about how visitors experience the page.

### 7. Look for the cause, one check at a time

Write three lines [Team]: **observed** · **possible cause**, with one other explanation · **check**, with the result that would speak against it. A tool's suggestion is a possible cause, not a proven one.

**Slow main content (LCP)**

- Identify the element and, if it needs one, its file, before naming a cause [S8-8]. LCP is the largest image or text block in the visible area [S8-1]. The lab element can differ from the one users see [S7-10].
- Separate the parts: time to first byte, resource load delay, resource load duration, element render delay [S8-9]. Together they make up the whole LCP time [S8-10]. The largest part shows where to look next, not why [Team].
- A background image set in CSS can be found late, because the stylesheet must be applied first [S8-13]. Do not advise preloading everything [Team].
- Before blaming the size of the LCP resource, verify its identity and contribution to the timing [Team].

**Lazy loading**

- Do not lazy-load the LCP image [S8-14] or images likely to be visible when the page opens [S9-3, S9-5]. Use it only for images outside the first visible area [S9-6]. What is visible can differ between phone and desktop: check both [Team].
- For images, the `loading` attribute applies to `<img>` elements. It cannot defer CSS background images [S9-7]. Late discovery of a background image is a separate matter.

**Slow response (INP)**

- A test that only loads the page cannot measure INP, because nobody interacts [S3-15]. TBT can point to a problem but does not replace INP [S14-7]. INP can be poor although TBT is very good [S7-16]. Never convert TBT into a field INP value [Team].
- Some lab tools can measure INP with interactions. The result depends on which interactions are performed [S14-7]. Name the interaction tested [Team].

**Moving content (CLS)**

- A lab load sees only shifts in the first visible area during loading [S7-17]. Also check later shifts [Team].

- **Stop:** if the relevant element, resource or interaction is unidentified, leave that explanation unconfirmed. You may propose a diagnostic for a plausible hypothesis. Ask for the one record that would show it [Team].

### 8. Decide the priority

All of this step is [Team], except where a passage is cited.

- **Do now:** a fitting field reading shows a problem, on a page and device that matter for the goal; a check supports a cause that can be changed; the benefit, effort and risk compare well with the named competing work; a safe plan can be proposed. This is a priority recommendation only. List unmet step 9 conditions before implementation.
- **Diagnose first:** the problem or cause is not yet clear, and a check could narrow the uncertainty.
- **Later:** other work serves the goal better on the supplied facts. Name it. Something that blocks the visitor's task normally goes before something slow.
- **Hold:** the deciding fact is missing or contradictory. Name the one record needed.

**No ranking promise.** Google says its ranking systems use Core Web Vitals, and that good results do not guarantee top rankings [S2-3]. It names no single page experience signal [S2-2]. The passages give no weight for speed. Promise no position, traffic or revenue.

**Stop:** without a goal or competing work to compare, state the finding and leave the order to the owner.

### 9. Before any change

All [Team]. Write down and freeze:

- one main metric, page, device, tool and reading type;
- the baseline value with its period and a saved copy;
- the exact change, and any other change planned nearby in time;
- what counts as better, unclear, worse and "cannot tell", agreed before the result is known;
- at least one harm measure tied to the goal, for example completed forms or orders, errors, missing content or broken tracking, and the limit the owner accepts;
- the condition for going back, the exact version to return to, and who does it;
- the owner's approval.

**Stop:** no approval, no harm limit or no way back means no change. The agent releases and reverses nothing.

### 10. After the change

- **Know:** PageSpeed Insights field data covers the previous 28 days [S5-3] and is updated daily [S5-8]. Soon after a change it still contains earlier days.
- **For before/after comparisons [Team]:** the "before" window ends before the change starts. The "after" window begins after the change is complete. They do not overlap. Page or origin, device, metric, tool, reading type and window length are the same.
- **Our calculation, for planning only [Team]:** if the change was complete on day R, the first clean 28-day window ends on day R + 28, counted in whole days and with no later change. **This is not the day on which the reading appears.** The delay for PageSpeed Insights is unknown.
- **Before any verdict [Team]:** read the actual collection dates of both readings. The planned date is not enough.
- **If the CrUX History API is used:** its weekly entries overlap, so they are not independent readings [S12-6]. Ask for one device type: phone, tablet or desktop [S12-3]. In the page's query example, leaving the device type out combines all of them [S12-10]. Check the request and the scope returned before comparing. Do not carry this device split over to other reports [Team].
- **Search Console:** starting validation begins 28 days of monitoring [S11-14] and does not trigger re-indexing [S11-15]. It is not a promised result date and does not prove what caused an improvement [Team].
- **Decide [Team]:** compare with the frozen criteria. Even a clean gain is "better after the change", not "because of the change". Check for other releases, season or a changed mix of visitors.
- **Harm comes first [Team]:** if the agreed harm condition is met, recommend going back at once. Do not wait for the speed reading.
- **Stop for before/after comparisons:** mixed windows, unknown collection dates or mismatched scopes mean "not comparable". Declare neither success nor failure. A repeated lab test with the same set-up can show only a technical difference [Team].

### 11. Report

All [Team]. Separate lines for: goal · readings used and set aside, with reasons · observed experience by device · possible cause · recommendation: do now, diagnose first, later or hold · next check · baseline and follow-up · harm limit and way back · unknowns · approval needed · version of this checklist. Mark which lines rest on a passage and which on a team safeguard.

#### Check before you hand in

All [Team]. Correct the draft itself. Keep within the requested format and length. Name missing facts and finish the parts they do not affect.

1. **Request.** Answer each question or explain what prevents a decision.
2. **Figures.** Label readings as in step 2. For each rate or share, identify the numerator, denominator and population. Flag missing totals, rounding and overlapping groups where relevant. Derive counts only when the figures support them.
3. **Work and owners.** Separate each team's effort from dependencies. Count shared work once per team's actual contribution. If ownership or effort is uncertain, show known commitments and leave only the affected allocation open.
4. **Other changes.** Check whether other changes affect the same period, population or measure. Explain what the comparison can isolate. If effects could be mixed, propose a way to separate them or state what remains unknown. Overlap alone neither invalidates a comparison nor guarantees equal effects.
5. **Diagnosis and change.** Distinguish a proposed check from any intervention. Use step 7 for diagnosis. Say what finding would justify the intervention. Any check that changes the live site requires step 9 safeguards first.
6. **Next step.** Make the result assessable by another person.
   - For a check, specify the record or measure, scope, comparison, timing, evidence for and against the explanation, and when to stop or change course.
   - For follow-up, define comparable observations, the decision criterion, relevant harm limits and the response to a missed target or harm. For a proposed change, include step 9 items or identify outstanding decisions and who must resolve them. Label proposed limits clearly.

## Not settled: what to do instead

| Not settled | Safe action [Team] |
|---|---|
| Which pages count toward an origin figure | Name the origin; do not say which pages contributed |
| How PageSpeed Insights words its fallback to the origin | Check the scope of the reading; if unclear, "not identified" |
| How Search Console pools or weights the visits of a group | Report the group result for its device; calculate nothing from it |
| How far back the CrUX History API goes; its exact update time | Use the dates returned |
| Tablets in PageSpeed Insights and Search Console; test network speeds | Say "unknown"; copy the test conditions the report shows |
| What the lab score is made of, and whether field data plays a part | Use it for diagnosis only |
| How many points a lab score normally varies | Keep every run; do not pick the best one |
| When a change becomes visible in the field data | Give no date |
| Exact start date of the current metric set | Give no date |
| Timing components outside a supplied measurement definition | Leave their inclusion unknown |

## Sources

Read on 27 December 2026 in a signed-in browser. Whether signed-out readers see the same text is unknown. A page date is not proof of when a statement took effect.

| Source | Page | Page date |
|---|---|---|
| S1 | [Understanding Core Web Vitals and Google search results](https://developers.google.com/search/docs/appearance/core-web-vitals) | 2025-12-10 |
| S2 | [Understanding page experience in Google Search results](https://developers.google.com/search/docs/appearance/page-experience) | 2026-09-22 |
| S3 | [Web Vitals](https://web.dev/articles/vitals) | October 31, 2024 |
| S4 | [How the Core Web Vitals metrics thresholds were defined](https://web.dev/articles/defining-core-web-vitals-thresholds) | May 7, 2025 |
| S5 | [About PageSpeed Insights](https://developers.google.com/speed/docs/insights/v5/about) | 2024-10-21 |
| S6 | [CrUX methodology](https://developer.chrome.com/docs/crux/methodology) | 2024-06-20 |
| S7 | [Why lab and field data can be different (and what to do about it)](https://web.dev/articles/lab-and-field-data-differences) | 2022-07-18 |
| S8 | [Optimize Largest Contentful Paint; second half not read in full](https://web.dev/articles/optimize-lcp) | March 31, 2025 |
| S9 | [Browser-level image lazy loading for the web](https://web.dev/articles/browser-level-image-lazy-loading) | 2024-08-13 |
| S11 | [Core Web Vitals report](https://support.google.com/webmasters/answer/9205520) | no date shown |
| S12 | [CrUX History API](https://developer.chrome.com/docs/crux/history-api) | Apr 11, 2025 |
| S13 | [Pagespeedapi: runpagespeed](https://developers.google.com/speed/docs/insights/v5/reference/pagespeedapi/runpagespeed) | 2025-10-27 |
| S14 | [Interaction to Next Paint (INP)](https://web.dev/articles/inp) | September 2, 2025 |

Passage IDs refer to the reviewed evidence snapshot for P5-01. References are for attribution only.
