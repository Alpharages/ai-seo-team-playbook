> **Published copy.** Checked in December 2026; search products change, so check the linked rule and its source before relying on a point. Status lines were written on their own date, so "tests pending" may be out of date: see [the results](../docs/results.md). File names such as `page-evidence-1.md` are internal and not published. How to read a playbook: [playbooks/README.md](README.md).

# Playbook · Is a page in the index, and which URL (v6, English)

**Status: v6, 24 December 2026. The full v6 checklist uses 12 Technical SEO rules and also references a Search Console canonical rule. For diagnosis only. No change to a live site without the owner's separate permission.**

**Complete English translation of an internal file v6, including the section on whole page types (batch 6).**

Read the text of a rule in `approved_rules`. If the rule ID of a step is not found there, do not use the wording of this file in its place; report the missing ID.

## First question (before every case)

Should this URL be public and in the index? The answer comes from the owner or the person responsible for the site. Without an answer, write "purpose unknown" and report only the state.

- It should be private (staging, internal page): the private branch of `tech-robots-disallow-does-not-remove`. First check whether the **protected content itself** is returned without login, or only a login screen; a login screen is also a response, so a response alone is not exposure. This problem can occur in case A too: an indexed staging page.
- Public but not in Search: `tech-noindex-needs-crawl-access`.
- Public and meant to be indexed: the cases below.

## Data needed

URL, property, the **indexed** result of URL Inspection (not the live test): page indexing state, crawl allowed, indexing allowed, HTTP status, last crawl, user-declared and Google-selected canonical. The relevant part of robots.txt. Whatever is not supplied is "unknown".

## Three cases

| Case | URL Inspection | Rule | Then |
|---|---|---|---|
| A. Indexed | "URL is on Google", selected canonical is this URL | No rule (the eligibility rule is only for a page that is not indexed) | Record only the observed state. If the URL should not be public, see the first question |
| B. Excluded | Not indexed | The checks of `tech-index-eligibility-minimum`, one by one | If a robots block or noindex is found on a URL that is wanted in the index, report it as an **obstacle**; do not instruct anyone to add an exclusion. If the status is not 200, or it is 200 but the page is empty, shows an error, Search Console says "Soft 404", or a meta refresh or JavaScript redirect is found, see "Branches of case B" below. If no cause is found, or all checks are complete and the page is still not indexed, write **"cause unknown"**. Do not put every exclusion down to noindex or robots |
| C. Alternate | The selected canonical is another URL | `tech-canonical-is-a-signal` and `gsc-confirm-canonical-before-page-analysis` | Always record the selected URL, even when the declared one is missing. If only the declared one is known, the question of a mismatch stays open. If the selected one is not supplied, the choice is unknown. **Team exception:** no canonical target is recommended for similar same-language pages that must each stay findable in their own market |

If B and C both fit, look at case C first.

In case B, "done" for the spam-policy review records only that a review took place; write its result too. If a violation was found or the result is unknown, do not write PASS for the third condition.

## Confirming the removal of an unwanted noindex (batch 3: active since 24 December 2026)

In case B, when the owner confirms that the page should be indexed and a noindex was found or removed, run `tech-unwanted-noindex-removal-check` (evidence_supported, the team's method). Write four results separately: live noindex (meta and header), crawl access, Google's record, and whether the URL is indexed. Request indexing is only a proposal; the owner or a full user does it. The agent does not press it and does not change the site.

## Branches of case B (batch 2: all five rules active in the database since 24 December 2026)

First write three things separately: the result of fetching the robots.txt file itself, the HTTP status of the page, and what the page actually showed (rendered content). Do not assume a redirect from a 3xx alone, and do not rule one out from a 200 alone: a meta refresh or JavaScript redirect can sit behind a 200. If a rule ID below is not found in `approved_rules`, report the missing ID; the wording of this table does not replace the rule.

| What was found (confirmed) | Rule | Then |
|---|---|---|
| A confirmed HTTP redirect and its target (not every 3xx is a redirect, for example 304) | `tech-redirect-type-and-chain` | Status and mechanism of each hop separately. If a URL comes up again, write loop and stop; the final status is unknown. For the effect on canonical, `tech-canonical-is-a-signal`. If the chain is complete, run this playbook again on the final URL; do not run it again on a loop or an incomplete chain |
| Status 200 but a meta refresh or JavaScript redirect | `tech-redirect-type-and-chain` | Record the mechanism separately; do not guess the type from where the browser ends up |
| 404 or 410 | `tech-removed-page-404-or-equivalent` | First question: was the page removed on purpose? If it was meant to stay, this is a routing or access fault, and the removal steps do not apply. If the purpose is unknown, hold the decision |
| Status 200 but the page is empty or shows an error message, or Search Console says "Soft 404" | `tech-soft-404-is-judged-from-content` | Status, rendered content and Search Console's classification are three separate observations. On an empty screen, first record a suspicion; whether Google flagged it is confirmed separately |
| 5xx or 429 | `tech-server-errors-single-versus-persistent` | Without a dated record for the URL, persistence is unknown. A count for the host is not evidence about one URL |
| Fetch of robots.txt: redirect, 4xx, 5xx / 429, or DNS / network error; or the file is on the wrong host | `tech-robots-txt-file-rules` | Write the result for the file apart from the status of the page. Do not apply the 10-hop limit for ordinary URLs to a redirect of `/robots.txt`; if the file is found after the redirect, read that final file. The question of the cache changes the decision only for 5xx / 429, from 12 hours to 30 days afterwards: if the cache is not known in that period, "which copy Google is using" is unknown |
| robots.txt 2xx (file received) | `tech-robots-txt-file-rules` | Choose the group: the most specific user-agent that matches the crawler, joining its repeated groups, without adding `*`. Then the longest matching path; on a tie, the less restrictive rule. Write the result from the file apart from Google's current copy |

In cases A and C too, a confirmed redirect can have its chain checked with `tech-redirect-type-and-chain`.

Crawl budget is not in this playbook: evidence is needed first that the check is warranted on the site (separate batch).

## Watching after a noindex is added or removed

Write three dates: when the directive changed, when the old state was last seen, and when the changed state was first seen. The actual moment in between is unknown. Adding and removing are two separate events; do not estimate one from the time of the other. No promise of a number of days.

## When to stop

- The indexed result of URL Inspection was not supplied: ask for it.
- Changes (noindex, robots.txt, redirect, request to recrawl) are proposals only; do not apply them yourself.

## Limits

Sitemaps, JavaScript rendering, a separate rule for staging and IndexNow are not in this playbook. Of crawl budget only one point is covered here: the claim that noindex stops crawling or saves budget (`tech-noindex-is-not-a-crawl-saving-measure`). A full diagnosis of crawl budget is outside this playbook. Not run on any real site.

## Limit of a sample (batch 5, active 24 December 2026)

A result from a few URLs belongs to those exact URLs only. Do not extend it to a path, a section or a whole host; the other URLs stay "unknown". This is the team's method. The result of a `site:` query is only a hint (`tech-site-operator-is-a-hint`): record a URL that is shown together with the time of the query; the index state of a URL that is not shown is not settled by it. Privacy is not decided by an index check but by `tech-robots-disallow-does-not-remove`.

## When the question is about a whole page type and not one URL (batch 6, active 24 December 2026)

This section is the team's method, not a sentence of Google's. For diagnosis and record only: it contains no proposal to add noindex, delete pages or merge pages.

### 1. Check of one URL versus a decision on a page type

- Confirming the removal of an unwanted noindex on one URL is done with `tech-unwanted-noindex-removal-check` v2. Its condition is one **exact HTML URL**. Its result belongs to that URL only.
- A question about a page type (for example "tag pages", "date archives") is not settled by that rule. Do not extend the result of one URL to another URL, to a path or to the whole type ("Limit of a sample").
- **Initial group:** the page type the owner names can be taken as the group. It is only a name.
- **A shared template or setting is separate evidence.** Write "one template or one CMS setting applies to all these pages" only when that setting or config itself was supplied. Do not assume it from seeing the same tag on a few URLs.
- **Purpose first:** ask the owner whether this page type is wanted in Search or not. Without an answer, write "purpose unknown" and report only the state.
- Existing rules by purpose, not interchangeable with one another:
  - It stays public but not in Search: `tech-noindex-needs-crawl-access`.
  - It should be private: the private branch of `tech-robots-disallow-does-not-remove`.
  - Several URLs for the same content: `tech-canonical-is-a-signal` (do not choose a canonical with noindex).
  - **Team exception (not publisher wording; added for this publication):** similar pages in the same language that must each stay findable in their own market get **no recommended canonical target**. Record the facts and refer the choice to the person responsible for the site. See step 6.3 of [the international checklist](advanced-seo-international.md).
  - The page has already been removed on purpose: `tech-removed-page-404-or-equivalent`.
  - The stated reason is "to stop crawling" or "to save crawl budget": `tech-noindex-is-not-a-crawl-saving-measure` (batch 6, active since 24 December 2026).

### 2. Three separate lists

Keep the three apart; do not derive one from another. In every list, each URL with its source and date.

| List | What it is | What it is built from |
|---|---|---|
| A. URLs that **may be** affected | The URLs of the group | Two separate records: (A1) the supplied inventory (URL list, sitemap, CMS export); (A2) the scope of the supplied CMS setting or config |
| B. URLs on which the directive **was seen** | Each URL's own observation | The actual HTML of that URL (robots or googlebot meta) or the response header (X-Robots-Tag), with date |
| C. URLs for which an **indexed result** was supplied | Google's record for each URL | The supplied URL Inspection indexed record, with its last crawl date (not the live test) |

- **Record the inventory and the scope of the setting separately.** A1 says which URLs are in the group. A2 says what the setting applies to. Do not derive one from the other.
- **A screenshot of a setting shows only the state of that setting** (on or off, at that time). On its own it does not prove that the directive on a particular URL came from this setting, or that the setting applies to all URLs.
- If there is an inventory but no config: the supplied list (A1) stands, the coverage of the setting (A2) is **unknown**.
- If no inventory was supplied: A1 is "unknown"; do not build one by crawling yourself.
- A URL that is in A but not in B: directive **unknown**, not "has noindex". One that is in B but not in C: index state **unknown**.
- If an indexed record is supplied for one URL, that record stands, even if no A or B record was supplied for that URL. Do not erase it because the other lists are missing.
- The count of A is not the count of "pages with noindex". The count of B is not the count of "pages out of the index".
- Build no list from a `site:` query (`tech-site-operator-is-a-hint`).
- **HOLD:** how far Search Console's reports show the whole group (complete coverage, names of statuses, source of the directive). No claim is made on this here.
- If A contains URLs that are listed in the sitemap or that the owner wants in results: write **possible conflict** and ask the owner's purpose. Do not remove them from the sitemap.
- For non-HTML files (for example PDF) the observation of a meta tag does not apply; their response header is needed separately. If the header was not supplied, unknown.

### 3. Reversal: separate events, each with its own date

Record them separately for each URL. Do not estimate one from the date of another.

| # | Event | What shows it |
|---|---|---|
| 1 | The setting or config changed | The supplied record of the CMS setting or config |
| 2 | The directive is gone from this URL | HTML page: the actual HTML and the response header of that URL (both places). Non-HTML file (for example PDF): the response header only |
| 3 | A new crawl by Google | The last crawl date in the URL Inspection indexed record, compared with the time of event 2 |
| 4 | Indexed result | The same indexed record: whether the URL is indexed or not, and the **date the record was viewed** |

- 1 having happened does not prove 2; nor 2 prove 3; nor 3 prove 4.
- `tech-unwanted-noindex-removal-check` v2 is only for an **exact HTML URL**. On each HTML URL the check from 2 to 4 is done with it, one URL at a time. Do not ask for a meta tag or HTML on a PDF or other non-HTML file; its header is a separate record and that rule does not apply to it.
- **Say "new crawl" only** when the last crawl can be shown to be later than the time the directive was removed from that URL (event 2). If only the date of the setting (event 1) is known, record "crawl after the date of the setting" and write that the time the directive was removed is **unknown**.
- **The date the indexed record was viewed and the actual moment of return to the index are different.** The record says only what the state was when it was viewed; the day on which the URL came back is unknown.
- If a range of dates was supplied, write the range; do not make up an exact date for each URL.
- No duration, no guarantee. With the directive removed the page **can** be indexed; that it will be cannot be said.
- From a few URLs coming back, do not write "the whole page type is back"; the other URLs are unknown.
- Do not write "if it goes wrong we will reverse it" as a reason for a change: both the time and the result of a reversal are unknown.
- Adding and removing are two separate events (section "Watching after a noindex is added or removed").

### When to stop in this section

- Purpose unknown: ask.
- Inventory, setting, HTML or header, or indexed record not supplied: write that list or event as unknown and name the record needed.
- No proposal to add or remove noindex on a page type, or to delete or merge pages, follows from this section. Nor does "test on one template" (HOLD).

## Published source pages

Made for this repository. Sections and check dates: [evidence index](../sources/evidence-index.csv).


Pages behind the rules named above:

- <https://developers.google.com/crawling/docs/crawl-budget>
- <https://developers.google.com/crawling/docs/robots-txt/robots-txt-spec>
- <https://developers.google.com/crawling/docs/troubleshooting/http-status-codes>
- <https://developers.google.com/search/docs/crawling-indexing/301-redirects>
- <https://developers.google.com/search/docs/crawling-indexing/ask-google-to-recrawl>
- <https://developers.google.com/search/docs/crawling-indexing/block-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/canonicalization>
- <https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls>
- <https://developers.google.com/search/docs/crawling-indexing/control-what-you-share>
- <https://developers.google.com/search/docs/crawling-indexing/mobile/mobile-sites-mobile-first-indexing>
- <https://developers.google.com/search/docs/crawling-indexing/robots-meta-tag>
- <https://developers.google.com/search/docs/crawling-indexing/robots/intro>
- <https://developers.google.com/search/docs/crawling-indexing/site-move-with-url-changes>
- <https://developers.google.com/search/docs/crawling-indexing/troubleshoot-crawling-errors>
- <https://developers.google.com/search/docs/essentials/technical>
- <https://developers.google.com/search/docs/monitor-debug/search-operators>
- <https://developers.google.com/search/docs/monitor-debug/search-operators/all-search-site>
- <https://support.google.com/webmasters/answer/17011259>
- <https://support.google.com/webmasters/answer/7042828>
- <https://support.google.com/webmasters/answer/9012289>
