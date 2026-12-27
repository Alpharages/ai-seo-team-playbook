> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Advanced SEO, International: versions, addresses, annotation sets, and growth claims (v1, draft)

**Status: v1 team checklist, reuse-only, adds no rule of its own. Draft, 26 December 2026, English. It relies on rules that belong to other topics, each looked up by ID when its trigger is met (step 0). The playbook gives steps of analysis, record and report only. The agent publishes, edits, translates, redirects, merges and moves nothing, and sets no annotation and no canonical. Each of those is the owner's own act, by the owner's separate permission.**

"Version" here means a page made for a language, or for a language in a country or region. "Annotation" means an hreflang entry. The steps are the **team checklist**, not Google's requirements; in a report, call them by that name. Three kinds of statement are kept apart everywhere:
- **publisher statement**: a passage in an evidence file, cited by its locator, limited to its own wording, conditions, page and date;
- **team procedure**: this team's method; no publisher prescribes it;
- **unresolved**: not read, not found, not supplied or not decided.

**Three states that never stand for one another:** *unknown* (not supplied or not checked); *zero or absent* (looked at, and there is none); *not stated on this page* (a page was read in full and has no such sentence). The last is a silence of one page version. It is neither a permission nor a ban.

**INT, UR and TS codes are evidence-file locators, not database points.** INT1 to INT106: `advanced-seo/page-evidence-1.md`; INT107 to INT124: `advanced-seo/page-evidence-2.md`. UR: `updates-and-recovery/page-evidence-1.md`. TS: `technical-seo/page-evidence.md`, where the code stands without "TS". Cite a code with its publisher, page and date, and never report it as looked up.

**Boundaries.** Technical SEO owns canonical, indexing and redirects. Website architecture owns menus, internal links and changes to existing addresses. Content strategy owns gaps, purpose and value of new or translated pages. SEO experiments owns published results used as a reason for a change. This checklist keeps the version record, the address choice, the annotation set and the reading of growth claims.

**Eight things that must not stand for one another:** the language of the visible text; the country or region meant; equivalence of two pages; the annotation; the declared and the selected canonical; whether a page can be indexed; the version actually shown to a searcher; the result in clicks or business. A finding on one leaves the others unknown.

## Evidence and its limits (these travel with every use)

Google, four pages, read 26 December 2026: **T1** "Tell Google about localized versions of your page" (page date 2026-09-21), **T2** "Managing multi-regional and multilingual sites" (2026-12-07), **T3** "How Google crawls locale-adaptive pages" (2025-12-10), **T4** "How to specify a canonical URL with rel="canonical" and other methods" (2026-07-10). The embedded videos on T1, T2 and T4 were not opened.

**Language and country.**
- INT60 (T2): "Google uses the visible content of your page to determine its language." and "We don't use any code-level language information such as lang attributes, or the URL." INT13 (T1): hreflang and the HTML lang attribute are not used to detect the language either.
- INT76 (T2): country domains [in our words: a country domain is a strong signal, to users and search engines, that the site is meant for that country] This is about the country. It says nothing about the language. T2 lists other signals too (INT75, INT77 to INT79), without an order of weight.
- INT34 (T1), about annotation codes: [in our words: the first code is the language; Google does not work out the language from a country code] The region is optional (INT33, INT43); "Specifying the region alone is not valid." (INT43).
- INT53 and INT54 (T2): Google Search "tries to find" the page that matches the searcher's language or locale. INT68 (T2): "geotargeting isn't an exact science". No page promises that a version will be shown.

**Which pages are versions of one another.**
- INT13 (T1) gives the purpose of annotations: "so that we can understand that these pages are localized variations of the same content."
- INT7 (T1) names one scenario where annotations are recommended: "If your content has small regional variations with similar content, in a single language."
- INT16 (T1): "Alternate URLs do not need to be in the same domain."

**The annotation set.**
- INT14 (T1): "Each language version must list itself as well as all other language versions."
- INT19 (T1), in the same list: [in our words: where complete two-way links for every language become hard to maintain, some languages may be left out on some pages] "Google will still process the ones that point to each other." Its next sentence keeps a priority: "it is important to link newly expanded language pages bidirectionally to the originating/dominant language(s)." **INT14 and INT19 both stand on the page. Report both; do not reconcile them.**
- INT18 (T1): "If two pages don't both point to each other, the tags will be ignored." INT41 (T1): where page Y does not link back to page X, "those annotations may be ignored or not interpreted correctly." **The two consequences are worded differently. Keep both; do not choose one.**
- INT15 (T1): "Alternate URLs must be fully-qualified, including the transport method (http/https)".
- INT10 to INT12 (T1): HTML, HTTP headers and sitemap are three equivalent methods. All three may be used at once, but "there's no benefit in Search". Requirements worded for one method stay with it: the HTML section speaks of link elements in the head (INT22), the header section of the Link header (INT29), the sitemap section of child elements (INT31, INT32).
- Fallback: INT38 (T1): x-default [in our words: recommended for naming the fallback page for users whose language settings match none of the localized versions] INT20: "Consider adding a fallback page for unmatched languages". **It is a recommendation; no sentence makes it a requirement.** Whether its address may be one that a language label already uses is not stated in words (INT46). INT40 describes it as "the URL where you want your users to land if your site doesn't support their language". A **catchall** for one language is a different thing (INT17).
- INT47 (T1): no maximum and no minimum number of versions or annotations is stated. Numbers on the page are examples (INT30, INT31).
- INT48 (T1): the page does not say that annotations affect, or do not affect, crawling, indexing, eligibility or ranking.

**Addresses.**
- INT57 (T2): "Google recommends using different URLs for each language version of a page" "rather than using cookies or browser settings to adjust the content language on the page."
- INT70 to INT74 (T2), the table "URL structure options", in a section on targeting a country. Country domain, subdomain and subdirectory have pros and cons and no recommendation label. The row "URL parameters" says "Not recommended.", with the cons "URL-based segmentation difficult" and "Users might not recognize geotargeting from the URL alone". **This is not "forbidden", "not supported" or "not indexed", and no ranking effect is stated.**
- INT63 (T2): [in our words: avoid redirecting users automatically from one language version to another] INT64: consider links to the other language versions.
- INT69 (T2): "Don't use IP analysis to adapt your content."

**One address that adapts to the visitor (T3). Six statements, each with its own strength:**
- risk, INT94: "Google might not crawl, index, or rank all your content for different locales.", where a site returns different content by "the perceived country or preferred language of the visitor";
- default behaviour, INT95: "the default IP addresses of the Googlebot crawler appear to be based in the USA", and INT96: requests are sent "without setting Accept-Language in the request header";
- also stated, INT98: "Googlebot crawls with IP addresses based outside the USA, in addition to the US-based IP addresses.";
- recommendation, INT97: "We recommend using separate locale URL configurations and annotating them with rel="alternate" hreflang annotations.";
- operation, INT99: treat Googlebot like any other user from the country it appears to come from; INT101: robots rules the same in each locale;
- silence, INT103 and INT104: the page states no condition under which one adaptive address is acceptable, and calls nothing unsupported.

**Similar pages in the same language (T2), INT82, in our words:** a multi-regional site may offer similar or duplicate content in the same language at different URLs, for example one German page on a country domain and one in a country folder. For that case the page advises choosing a preferred version and using both rel="canonical" and hreflang, so that the right language or regional URL is served. It does not say which address to prefer.
- Keep all its conditions, both elements together and its purpose. It does not guarantee what is served.
- Not stated on T2: how to treat same-language versions that are each meant for their own market (INT88), which address the canonical is to name (INT89), whether each may name itself (INT90), what happens when canonical and annotations disagree (INT91). T1 does not mention a canonical at all (INT49).

**Canonical and hreflang (T4). Each statement keeps its own subject:**
- language of the target, INT109, recommendation: [in our words: when hreflang is in use, the canonical page should be in the same language, or in the best substitute language if no canonical page exists in the same one] The substitute applies only where no canonical page exists in the same language. This is about the language of the target; it does not say which address;
- general duplicate advice, INT113 and INT114: a self-referential canonical on "the canonical page itself". This is about the page that was chosen as canonical. It does not tell every other version to name itself;
- clusters, INT116, description: "for canonicalization purposes Google prefers URLs that are part of hreflang clusters." The example (INT117) sets two pages that point to each other against a third page outside the cluster. It does not choose between the two members;
- link markup, INT118: "rel="canonical" annotations with hreflang, lang, media, and type attributes are not used for canonicalization." INT119: for language and country annotations use link rel="alternate" hreflang instead;
- not stated on T4: whether the target is one shared address or each page's own when hreflang is used (INT112); what happens when the canonical and the annotations disagree (INT123); the situation of similar same-language pages for different regions, in words (INT124). INT120 to INT122 are about HTTP against HTTPS and about different canonical techniques; they do not fill INT123.

**Adjacent, from Google's canonicalization page (page date 2026-08-20, read 23 December 2026).** TS C2: language versions are "considered duplicates only if the primary content is in the same language". TS C3: "indicating a canonical preference is a hint, not a rule."

**Site moves (Google, "How to move a site"; page date 2026-08-20, read 25 December 2026).** UR82: "Expect temporary fluctuation in site ranking during the move." UR86: "Plan your changes to your site one after the other, not everything at the same time." UR87: [in our words: for small or medium sites Google recommends moving all URLs at once and not section by section]; "Large sites: You can choose to move larger sites one section at a time." UR83 and UR84 give general durations for new addresses to show, not for a gain. None of these passages promises growth.

**What none of this allows:** a promise that the right version will be shown, a traffic or ranking gain, a required number of country sites or versions, or a statement that a set is "approved by Google".

## Team checklist

Four parts: **A, versions** (steps 1 and 2); **B, addresses** (step 3); **C, annotation set and canonical** (steps 4 to 6); **D, claims** (steps 7 and 8). A part that the case does not reach gets one short line. Every field is filled from what was supplied or written "not supplied".

0. **Look up rules by ID.** Each rule named below belongs to another topic. Look up a named rule by its ID in both views before using it, and use the version found there. The lookup uses only `public.approved_rules` and `public.experiment_rules`, selecting rows by `rule_id`; their fields are `rule_id`, `version`, `tier`, `scope`, `what`, `conditions`, `when_not`, `exceptions`, `steps`, `metric`, `fallback`, `valid_from`, `valid_to`, `supersedes`, `point_ids`, `evidence`; no catalogue, `information_schema`, column metadata or other table; no local command. **A rule applies only when a fact the case supplies meets its conditions; name that fact and the condition.** If it is uncertain whether a rule applies, look it up and check the conditions returned. There is no need to fetch every rule named here. **When a step of an applied rule names another rule by its ID, that ID must be looked up too, and its own conditions are then checked: being named does not mean that its conditions are met.** If the step names it only for a stated situation, look it up only when the case supplies that situation. One check of an ID in both views serves every step and rule that names it. **For each ID that is looked up, give each view's result before the rule is used or rejected:** found (with its version), empty result, or failure. An empty result means that the lookup ran and that view does not hold the ID; a failure means that the view's content is unknown. A rule found in one view and absent from the other is normal. **Each rule gets one state, and states are never substituted for one another:** applied (view and version named) · "trigger not met: not looked up" (never for an ID whose lookup a step of an applied rule requires) · "looked up in both views: conditions not met, not applied" (name the condition that failed) · "missing ID" (the lookup ran and neither view has it) · "lookup failure" (the lookup could not run or returned an error). A failed lookup deletes no step and never stands in for rule evidence. **A rule's fallback guides the answer only within that rule's scope. It does not add a trigger, and using its words does not make the rule applied.** Never write "not looked up" for a rule that was checked, and report no lookup or tool activity that was not run. Whatever the case supplies is kept as supplied. **Tool limits.** Query one `rule_id` at a time in both permitted views. Select only the fields needed. If output is too large, narrow the fields and query again. Never open saved results or use a local command, shell, interpreter or version check. If the permitted queries cannot supply the evidence, report the limitation and stop that check. Use only the supplied case facts for calendar claims.

### Part A · Versions first, before any address, annotation or canonical

1. **The version record, per page (team procedure).**
   1.1 **Visible language**, read from the page text. An address, a folder, a domain, a file name or a currency does not show it. No text: "language: unknown".
   1.2 **Audience**, in the owner's words: which readers, and which country or region, or "any". Do not infer the region from the domain, the currency or the company's address; ask.
   1.3 **What the reader can do or learn there**, in one line.
   1.4 **What differs from the page it is compared with:** language, price, currency, delivery, law, wording, or a different subject.
   1.5 **State:** live or planned.

2. **Equivalence, per pair (team procedure).** One outcome each:
   - **equivalent in another language**: same content and same purpose for the reader;
   - **same-language regional version**: same language and same or similar content, meant for different places. Go to step 6 as well;
   - **different content, not a pair**: the subject or the purpose differs, even if the language, folder or product name is shared;
   - **no counterpart in the part examined**: a page without a counterpart needs no annotation partner, and none is invented;
   - **unknown**: the text of either page is missing. A list made from addresses is a list of **candidates to check**, and is called that.
   2.1 Pages that belong together form one group. Each group gets its own annotation set; two groups are not joined because they are about the same product.
   2.2 A label (language, or language and region) can be proposed only when language and audience are known. One page can serve a language everywhere: then no region is added.
   2.3 Whether a market is worth serving is a separate question with its own evidence. No number of versions follows from a number of countries.

### Part B · Addresses

3. **How is a version reached?**
   3.1 **Record:** one address per version; one address with several versions, and what selects them (IP address, browser language, cookie); or a parameter. For each, live or planned.
   3.2 **Choosing an address for a planned version.** Set the options beside the table rows INT71 to INT74, with the cons of each, and give a recommendation as the team's reading. A row label is quoted at its own strength. The table stands in a section on targeting a country: when the planned version is for a language, say beside the recommendation that the table is used by analogy. INT57 asks for different addresses per language version; it does not choose between the rows of the table.
   3.3 **One adaptive address.** Give the six T3 statements that the case needs, each at its own strength. Neither "Google sees only one version" nor "Google has all versions" follows from them.
   3.4 **Before a new version goes live (team list):** text and navigation in one language (INT60); the page can be opened at its own address without a location or browser-language condition; visitors can switch versions by a link (INT64) and are not redirected by an assumed language (INT63); robots rules agree across versions; the annotation set is ready on **every** page of the group (step 4). What the owner has not confirmed is written as "to check".
   3.5 **Existing addresses are not changed for this reason alone.** If a change or a move is planned, go to step 8.
   **On-trigger rule `tech-redirect-type-and-chain`**: trigger, either is enough: a URL is **verified** to redirect; **or** a change of existing URLs or a site move is being planned or audited. Adding a first page at a new address, while the existing one stays, is not a change of URL. Where a browser ends up does not show a redirect or its type.

### Part C · Annotation set and canonical

4. **The annotation set, per group (team procedure).**
   4.1 **What was supplied:** method; source as sent or as rendered; date; which pages of the group. If only one page of a pair was supplied, its return entry is **unknown**, not missing. If only the sent source was supplied, entries added by script are unknown.
   4.2 **Four counts, never merged:** labels per page; distinct target addresses; pages that carry the set; total entries = the labels of each page added up. For a complete set: pages × labels per page. A label that reuses an address adds a label and no address. These numbers describe size. They are neither a limit nor a sign of quality.
   4.3 **Per page:** lists itself (yes / no); lists each other member (yes / no); form of each address; code of each label, language first. **In link markup**, an alternate for a language or country is a separate link with rel="alternate" and hreflang; a rel="canonical" annotation that carries an hreflang attribute is not used for canonicalization (INT118, INT119). The HTTP header and the sitemap stay valid methods (INT10 to INT12). A canonical element and separate alternate elements on one page are not in conflict for that reason alone.
   4.4 **Per pair:** A names B (yes / no / not supplied); B names A (yes / no / not supplied). **Report the affected pair by name. One broken pair is not reported as a broken set.** Give both consequence wordings (INT18, INT41) and the qualification in INT19.
   4.5 **Fallback:** none; reuses a member's address; or a page of its own. Count what is there. No fallback is "recommended, not present", not an error by itself. A reused address is recorded without saying that Google expressly permits it.
   4.6 **Each target:** status and whether it can be indexed, as supplied. An annotation answers neither.
   4.7 **Proposal:** the entry to add or correct, on which page, as a proposal to the owner. No result is promised.

5. **Tool reports and rules of thumb about annotations (team procedure).**
   5.1 Keep the count, the wording and the severity **under the tool's name**. Ask what one "error" counts (an entry, a pair, a page), and for the list of addresses with the type of each. Without the list, the number of affected pages and their share are unknown.
   5.2 Set each claim beside the passage it would need. A recommendation is not turned into a requirement, and an example number is not turned into a limit.
   5.3 A figure about other sites says nothing about this one. Without its source, record it as "source not supplied".

6. **Similar pages in the same language: canonical.**
   **On-trigger rule `tech-canonical-is-a-signal`**: trigger: two or more actual URLs **in the same language** serve the same or very similar primary content, **read from the page text**. Language or region codes, folders and domains alone do not meet it, and neither do translations. Its step names `gsc-confirm-canonical-before-page-analysis`: look that up too.
   6.1 **Four lines per address, never filled from one another:** what the owner wants the address for, and where it should be found; the **preferred** address, if one is established, else "not established"; the **declared** canonical; the **Google-selected** canonical, from the indexed result in Search Console, else "unknown".
   6.2 **Two different wishes.** Keeping two addresses reachable is not the same as wanting each one found in its own market. If only the first is stated, ask. Where separate visibility is not wanted, the rule is used as written.
   6.3 **Regional hold (team decision).** The original v1 did not resolve regional targeting. Public v2 records a team exception. When separate visibility is required, withhold a canonical target and report the checks. When the owner wants same-language pages found separately, each in its own market, the rule still runs, its checks and the Search Console follow-up included, but **no canonical target is recommended**. Disclose two things side by side: the rule's step that proposes rel=canonical applies only to ordinary duplicates, by the team exception and not by publisher wording; INT82 names a preferred version, rel="canonical" **and** hreflang together, and leaves open which address is named (INT88 to INT91). Where annotations are in use, add INT109: the target is to be in the same language. Two regional pages in one language can both meet that, so it does not choose the address; membership of both in one hreflang cluster does not choose it either (INT116, INT117). The written pages reviewed leave the exact regional target and the outcome of a disagreement open (INT112, INT123, INT124). Neither point shows that a present or proposed arrangement is right. Recommend neither one shared target across markets, nor redirects, nor "each page to itself" as an automatic answer. The line is "no change now": a pause, not an endorsement of the tags that are there.
   6.4 The hold concerns the canonical target only. It does not stop the version record or the annotation check. A result for one pair is not carried over to other pages.
   **On-trigger rule `gsc-confirm-canonical-before-page-analysis`**: its live condition reads "The page has duplicates, parameters, regional variants or a recent URL change." Its purpose is to settle the canonical before anything is assigned to a page, so it is used here in this context: the canonical rule was applied; **or** Search Console figures or a page-level conclusion are being assigned to a page that has duplicates, parameters, regional variants or a recent URL change. Without an indexed result for the address, canonical status is unverified and page-level conclusions are held.

### Part D · Claims

7. **What was seen, and what it is offered as proof of.**
   7.1 A person's browser view shows what that person received, at that place and time, on that device. It does not show what a crawler received, what is indexed or what other people get. A search result seen once is one capture.
   **On-trigger rule `ir-observed-stage-recorded-apart`**: trigger, any one is enough: a screenshot, log line, tool report or analytics figure is **offered as proof** that a search engine or AI product crawled, indexed, ranked, used, cited or sent visits to a page; **or** someone asks why a page was or was not cited or shown in an answer; **or** such a statement is to go into a report. Its steps name `tech-index-eligibility-minimum` for the indexing line, and `gsc-check-generative-ai-report` and `gsc-clicks-and-analytics-sessions-differ` for the visit line: look each up when that line is part of the case, and check its own condition.
   7.2 For a statement that is to go into a report: say whether it can stand, and offer a sentence that holds only what was observed.

8. **A merger, move or translation in number is proposed for growth.**
   8.1 **Two separate parts of the answer:** what the published case supports, and what the move itself would need. One does not repair the other.
   8.2 **Reading the case:** publisher; the site; what was changed, one thing or several; figure, market, period and starting value; measured or estimated; how the example was chosen. A missing item is "not stated". Several accounts from one publisher are not independent confirmations. Percentages from different sites are not averaged.
   **On-trigger rule `exp-published-test-is-a-hypothesis`** (`experiment_rules`): trigger, **both conditions together**: a change other than a title or snippet change is proposed; **and** the reason given is a published test, a case study or "studies show". Name the fact for each. It names `exp-test-serving-by-setup` only for a test that serves different versions, and `exp-inconclusive-is-not-no-effect` only when a result arrives.
   8.3 Under that rule, for a merger or move: state whether a credible experiment is feasible, which comparison is missing, what else would change at the same time, what can and cannot be undone, and whose approvals are needed. **Invent no control group and no reversible pilot.** If no credible experiment is feasible, say so; a staged move can then only be described, not used as proof.
   8.4 **Planning record for the move:** the option of keeping the present arrangement, with its pros and cons (INT71 to INT73, INT16); baselines per market; the list of old and new addresses; the redirect plan; other changes and their order (UR86, UR87); what undoing would mean. `tech-redirect-type-and-chain` (step 3) applies as soon as a move is planned. Its guidance on duration is for site moves only.
   8.5 No expected gain, no date for a gain and no "conservative" figure is given.
   **On-trigger rule `content-gap-check-task-then-existing-pages`**: trigger, any one is enough: keywords, flags or counts are presented as gaps, or pages are proposed on that basis; **or** someone asks whether the site already covers a stated task, or whether to write a new page or improve an existing one; **or** new pages are proposed **in number**, per place, per language or per template, translations included. If it is applied, its steps name further rules: step 0.

9. **Report.** First the direct answer to the question asked. Then Parts A to D, one line at least for each; what was supplied and what was not; what holds for the pages read; what is unknown. **A domain is not a language; an address is not a page; an annotation is not a result; a tool's count is not a diagnosis; a recommendation is not a requirement; a published case is not a forecast.** Label team judgement as such. For each on-trigger rule give one state, and for each ID that was looked up give each view's result (step 0). State how many IDs were checked, how many rules were applied and how many were looked up and not applied; every check that was run is in these counts. Zero is a correct count when no trigger is met. Rules whose triggers are plainly not met, and whose lookup no step of an applied rule requires, may share one truthful line. End with one bounded next step and whose approval it needs. A proposal only.

## Trigger summary (the one table of reused rules)

| When the case shows | Step | Rule looked up |
|---|---|---|
| Actual same-language URLs whose supplied text is the same or very similar in its primary content | 6 | `tech-canonical-is-a-signal` |
| The canonical rule applied; or Search Console figures or a page-level conclusion assigned to a page with duplicates, parameters, regional variants or a recent URL change | 6 | `gsc-confirm-canonical-before-page-analysis` |
| A screenshot, log, tool report or figure offered as proof of a stage, or a stage statement going into a report; or a question why a page was or was not cited or shown in an answer | 7 | `ir-observed-stage-recorded-apart` |
| A change proposed **and** a published case or test given as the reason | 8 | `exp-published-test-is-a-hypothesis` |
| A verified redirect; or a change of existing URLs or a site move planned or audited | 3, 8 | `tech-redirect-type-and-chain` |
| New or translated pages in number; or keywords, flags or counts as gaps; or a question about coverage, or new against improve | 8 | `content-gap-check-task-then-existing-pages` |
| None of the above | — | none: say so |

**Lookup required only when a step of an applied rule names them and the case supplies the situation (otherwise optional):** `tech-index-eligibility-minimum`, `gsc-check-generative-ai-report`, `gsc-clicks-and-analytics-sessions-differ`, `exp-test-serving-by-setup`, `exp-inconclusive-is-not-no-effect`, and the rules named by the steps of the content-gap rule. Any other rule is looked up under its own topic when a supplied fact meets its conditions. Ordering languages or markets is team procedure; ordering pages, topics, keywords or briefs is `content-priority-inputs-kept-apart`.

## What stays unknown
- Which address a canonical should name when same-language pages are each meant for their own market (step 6.3). The written pages reviewed, T1, T2 and T4, leave this open (INT88 to INT91, INT112, INT124); the hold stands.
- What happens when the canonical and the annotations disagree (INT91, INT123).
- Which consequence follows for a pair without a return entry: the page words it in two ways.
- Whether a fallback may, in Google's words, use an address already listed for a language.
- How often Google shows the intended version, and what annotations, address forms, mergers or translations add in visits or sales. No record in this topic measures it.
- How other search engines read annotations. Not covered.

## Sources

| Code | Publisher and page | Page date as shown | Read | File |
|---|---|---|---|---|
| INT1 to INT49 (T1) | Google, Tell Google about localized versions of your page (`developers.google.com/search/docs/specialty/international/localized-versions`) | 2026-09-21 | 2026-12-26 | `advanced-seo/page-evidence-1.md` |
| INT50 to INT91 (T2) | Google, Managing multi-regional and multilingual sites (`developers.google.com/search/docs/specialty/international/managing-multi-regional-sites`) | 2026-12-07 | 2026-12-26 | the same file |
| INT92 to INT106 (T3) | Google, How Google crawls locale-adaptive pages (`developers.google.com/search/docs/specialty/international/locale-adaptive-pages`) | 2025-12-10 | 2026-12-26 | the same file |
| INT107 to INT124 (T4) | Google, How to specify a canonical URL with rel="canonical" and other methods (`developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls`) | 2026-07-10 | 2026-12-26 | `advanced-seo/page-evidence-2.md` |
| UR82 to UR87 | Google, How to move a site (`developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes`) | 2026-08-20 | 2026-12-25 | `updates-and-recovery/page-evidence-1.md` |
| TS C2, TS C3 | Google, What is canonicalization (`developers.google.com/search/docs/crawling-indexing/canonicalization`) | 2026-08-20 | 2026-12-23 | `technical-seo/page-evidence.md` |

The INT and UR pages were read in a browser context where a signed-in session was present; public text only was used. The writer of this file did not check the database. Rule wording was compared with a snapshot of the live rules supplied by the coordinator. Resolve the applicable version and view at use time; step 0 applies.

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).

- <https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls>: INT107, INT109, INT112–114, INT116–120, INT122–124
- <https://developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes>: UR82–84, UR86–87
- <https://developers.google.com/search/docs/specialty/international/locale-adaptive-pages>: INT92, INT94–99, INT101, INT103–104, INT106
- <https://developers.google.com/search/docs/specialty/international/localized-versions>: INT1, INT7, INT10, INT12–20, INT22, INT29–34, INT38, INT40–41, INT43, INT46–49
- <https://developers.google.com/search/docs/specialty/international/managing-multi-regional-sites>: INT50, INT53–54, INT57, INT60, INT63–64, INT68–71, INT73–77, INT79, INT82, INT88–91

Pages behind the rules named above:

- <https://developers.google.com/crawling/docs/troubleshooting/http-status-codes>
- <https://developers.google.com/search/docs/crawling-indexing/301-redirects>
- <https://developers.google.com/search/docs/crawling-indexing/block-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/canonicalization>
- <https://developers.google.com/search/docs/crawling-indexing/mobile/mobile-sites-mobile-first-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/website-testing>
- <https://developers.google.com/search/docs/essentials/spam-policies>
- <https://developers.google.com/search/docs/essentials/technical>
- <https://developers.google.com/search/docs/fundamentals/creating-helpful-content>
- <https://developers.google.com/search/docs/fundamentals/gen-ai-attribution-factuality>
- <https://developers.google.com/search/docs/fundamentals/how-search-works>
- <https://developers.google.com/search/docs/fundamentals/seo-starter-guide>
- <https://developers.google.com/search/docs/fundamentals/using-gen-ai-content>
- <https://developers.google.com/search/docs/monitor-debug/debugging-search-traffic-drops>
- <https://developers.google.com/search/docs/monitor-debug/trends-start>
- <https://docs.perplexity.ai/docs/resources/perplexity-crawlers>
- <https://help.openai.com/en/articles/9237897-searching-the-web-with-chatgpt>
- <https://ipullrank.com/why-google-search-console-google-analytics-data-never-matches>
- <https://support.google.com/google-ads/answer/7337243>
- <https://support.google.com/trends/answer/4365533>
- <https://support.google.com/webmasters/answer/16984139>
- <https://support.google.com/webmasters/answer/17011259>
- <https://support.google.com/webmasters/answer/7042828>
- <https://support.google.com/webmasters/answer/9012289>
- <https://support.seotesting.com/en/article/interpreting-your-test-results-h76zao/>
- <https://www.itl.nist.gov/div898/handbook/prc/section1/prc13.htm>
- <https://www.searchpilot.com/resources/blog/how-to-design-robust-seo-experiments>
